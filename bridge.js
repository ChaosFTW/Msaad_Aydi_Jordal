// Connects script.js to the database. script.js itself is not modified.
(() => {
    const { csrf, user, posts, suggestions } = window.JORDAL;
    const feedEl = document.getElementById('feed');

    async function send(data) {
        try {
            // Files are sent as a form, everything else as JSON.
            const isForm = data instanceof FormData;
            const headers = { 'X-CSRF-Token': csrf };
            if (!isForm) headers['Content-Type'] = 'application/json';
            const res = await fetch('api.php', {
                method: 'POST',
                headers,
                body: isForm ? data : JSON.stringify(data)
            });
            const json = await res.json();
            if (!res.ok) throw new Error(json.error);
            return json;
        } catch (err) {
            showNotification('Not saved: ' + (err.message || 'server error'));
            return null;
        }
    }

    function showCounts({ followers, following }) {
        const stats = document.querySelectorAll('.stats-num');
        stats[0].textContent = followers;
        stats[1].textContent = following;
    }

    // Remember which post each card on screen belongs to.
    const originalRender = window.renderPosts;
    window.renderPosts = function (list = allPosts) {
        originalRender(list);
        feedEl.querySelectorAll('.post').forEach(el => addPostMenu(el, el.jordalPost));
    };

    function makeButton(label, onClick) {
        const button = document.createElement('button');
        button.type = 'button';
        button.textContent = label;
        button.addEventListener('click', onClick);
        return button;
    }

    // Follow or unfollow someone, then refresh the counters, posts and suggestions.
    async function setFollow(userId, follow) {
        const counts = await send({ action: 'follow', userId, follow });
        if (!counts) return;
        allPosts.forEach(p => { if (p.authorId === userId) p.following = follow; });
        showCounts(counts);
        showNotification(follow ? 'followed successfully !' : 'unfollowed');
        renderSuggestions(userId, follow);
        searchInput.dispatchEvent(new Event('input'));
    }

    // The 3 dots on other people's posts.
    function addPostMenu(card, post) {
        const corner = card.querySelector('.post-header-right');
        if (post.authorId === user.id) {
            corner.remove();
            return;
        }
        const menu = document.createElement('div');
        menu.className = 'post-menu';
        menu.hidden = true;
        menu.append(
            makeButton(post.following ? 'Unfollow' : 'Follow', () => setFollow(post.authorId, !post.following)),
            makeButton('Block', async () => {
                if (!confirm('Block ' + card.querySelector('.post-user-name').textContent + '? You will not see each other anymore.')) return;
                if (await send({ action: 'block', userId: post.authorId })) location.reload();
            })
        );
        corner.append(menu);
        corner.querySelector('i').addEventListener('click', event => {
            event.stopPropagation();
            const open = menu.hidden;
            document.querySelectorAll('.post-menu').forEach(m => { m.hidden = true; });
            menu.hidden = !open;
        });
    }
    document.addEventListener('click', () => {
        document.querySelectorAll('.post-menu').forEach(m => { m.hidden = true; });
    });

    // Replace the hardcoded posts with the ones from the database.
    allPosts = posts;
    renderPosts();

    // A brand new post has no database id until the server answers.
    const postId = async post => {
        if (post.saving) await post.saving;
        return post.id;
    };

    // Likes, shares and comments. "true" = run before script.js handles the click.
    feedEl.addEventListener('click', event => {
        const card = event.target.closest('.post');
        const button = event.target.closest('.like-btn, .share-btn, .comment-btn, .poll-option');
        if (!card || !button) return;

        const post = card.jordalPost;
        const input = card.querySelector('.comment-input');
        const comment = input.value.trim();

        // Wait until script.js has updated the post.
        setTimeout(async () => {
            const id = await postId(post);
            if (button.classList.contains('poll-option')) {
                send({ action: 'vote', postId: id, option: post.poll.voted });
            } else if (button.classList.contains('like-btn')) {
                send({ action: 'like', postId: id, liked: post.liked });
            } else if (button.classList.contains('share-btn')) {
                send({ action: 'share', postId: id });
            } else if (comment) {
                const added = post.comments[post.comments.length - 1];
                const saved = await send({ action: 'comment', postId: id, content: comment });
                if (saved) added.text = saved.content;
            }
        });
    }, true);

    // New posts.
    document.getElementById('submit-btn').addEventListener('click', () => {
        const content = postBox.value.trim();
        const attached = selectedFile;   // defined in script.js
        const genre = genreSelect.value;
        if (pollError(content) || (!content && !attached) || !genre) return;
        const choices = pollEditor.hidden ? [] : pollChoices();

        setTimeout(() => {
            const post = allPosts[0];
            post.userImg = user.avatar;
            post.authorId = user.id;
            renderPosts();
            const form = new FormData();
            form.append('action', 'post');
            form.append('content', content);
            form.append('genre', genre);
            if (attached) form.append('file', attached.file);
            choices.forEach(choice => form.append('options[]', choice));
            post.saving = send(form).then(saved => {
                if (!saved) {
                    allPosts = allPosts.filter(p => p !== post);
                    postBox.value = content;
                    if (attached) setFile(attached.file, attached.type);
                    if (choices.length) {
                        openPoll();
                        while (pollEditor.querySelectorAll('input').length < choices.length) addPollInput();
                        pollEditor.querySelectorAll('input').forEach((input, i) => { input.value = choices[i] || ''; });
                    }
                } else {
                    post.id = saved.id;
                    post.content = saved.content;
                    post.media = saved.media;
                    post.mediaType = saved.mediaType;
                    saved.options.forEach((label, i) => { post.poll.options[i].label = label; });
                }
                renderPosts();
            });
        });
    }, true);

    // Suggestions: random users from the database.
    function renderSuggestions(changedId, followed) {
        const box = document.querySelector('.suggests');
        box.innerHTML = '';
        suggestions.forEach(person => {
            if (person.id === changedId) person.followed = followed;
            const row = document.createElement('div');
            row.className = 'suggest';
            const info = document.createElement('div');
            info.className = 'suggest-user';
            const img = document.createElement('img');
            img.src = person.avatar;
            img.alt = '';
            const name = document.createElement('span');
            name.textContent = person.name;
            name.title = '@' + person.username;
            info.append(img, name);
            row.append(info, makeButton(person.followed ? 'Unfollow' : 'Follow', () => setFollow(person.id, !person.followed)));
            box.append(row);
        });
        if (!suggestions.length) {
            box.innerHTML = '<p class="suggest-empty">No suggestions yet.</p>';
        }
    }
    renderSuggestions();

    // ---- Genres: left column, plus a row above the feed on small screens ----
    const genres = window.JORDAL.genres;
    const mobileGenres = document.createElement('div');
    mobileGenres.className = 'pills-container mobile-genres';
    feedEl.before(mobileGenres);

    window.selectGenre = name => {
        activeGenre = name;
        document.querySelectorAll('.pill').forEach(pill => {
            pill.classList.toggle('active-genre', pill.textContent === name);
        });
        searchInput.dispatchEvent(new Event('input'));   // keeps the search applied
    };

    function renderGenres() {
        document.querySelectorAll('.pills-container').forEach(box => {
            box.innerHTML = '';
            ['All', ...genres, '+'].forEach(name => {
                const pill = document.createElement('div');
                pill.className = 'pill' + (name === activeGenre ? ' active-genre' : '');
                pill.textContent = name;
                pill.addEventListener('click', () => name === '+' ? addGenre() : selectGenre(name));
                box.appendChild(pill);
            });
        });
        const chosen = genreSelect.value;
        genreSelect.length = 1;
        genres.forEach(name => genreSelect.add(new Option(name)));
        genreSelect.value = chosen;
    }

    async function addGenre() {
        const name = (prompt('Name of the new genre:') || '').trim();
        if (!name) return;
        const saved = await send({ action: 'genre', name });
        if (!saved) return;
        if (!genres.includes(saved.name)) genres.push(saved.name);
        renderGenres();
        genreSelect.value = saved.name;
        selectGenre(saved.name);
    }
    renderGenres();

    // Unread counter on the bell.
    if (window.JORDAL.unread) {
        const badge = document.createElement('span');
        badge.className = 'badge';
        badge.textContent = window.JORDAL.unread > 99 ? '99+' : window.JORDAL.unread;
        document.querySelector('.nav-item[href="notifications.php"]').appendChild(badge);
    }
    // Coming back with the browser's back button: reload to refresh the counter.
    window.addEventListener('pageshow', event => { if (event.persisted) location.reload(); });

    // The menu icon in the header opens the account page (visible on all screen sizes).
    document.querySelector('.menu').href = 'account.php';

    // Show the logged-in user in the left profile box.
    showCounts(user);
    document.querySelector('.nick-name').textContent = user.displayName;
    document.querySelector('.user-name').textContent = '@' + user.username;
    document.querySelector('.profile-disc').textContent = user.bio;
    document.querySelector('.img-profile').src = user.avatar;
    document.getElementById('img-user').src = user.avatar;
    document.querySelector('.profile-btn').addEventListener('click', () => {
        location.href = 'account.php';
    });
})();
