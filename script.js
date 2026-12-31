
let items = document.querySelectorAll(".nav-item");

items.forEach(item => {
    item.addEventListener("click", () => {
        document.querySelector(".active").classList.remove("active");
        item.classList.add("active");
    })
});


const postBox = document.getElementById("postBox");
const searchInput = document.getElementById('search');

postBox.addEventListener("input", () => {
    postBox.style.height = "auto";                     
    postBox.style.height = postBox.scrollHeight + "px"; 
});





const postsData = [];

let allPosts = [...postsData]; 

const feed = document.getElementById('feed');


function renderPosts(postsToShow = allPosts) {
    feed.innerHTML = '';

    if (activeGenre !== 'All') {
        postsToShow = postsToShow.filter(post => post.genre === activeGenre);
    }

    if (postsToShow.length === 0) {
        feed.innerHTML = '<div class="no-results">No Jordals found</div>';
        return;
    }

    postsToShow.forEach(post => {
        
        if (!post.hasOwnProperty('shares')) post.shares = 0;
        if (!post.hasOwnProperty('shared')) post.shared = false;
        if (!post.hasOwnProperty('liked')) post.liked = false;

        const postEl = document.createElement('div');
        postEl.className = 'post';
        postEl.jordalPost = post;

        postEl.innerHTML = `
            <div class="post-header">
                <div class="post-header-left">
                    <img class="post-user-img" src="${post.userImg}" alt="${post.userName}">
                    <span class="post-user-name">${highlightText(post.userName, searchInput.value)}</span>
                    ${post.genre ? `<span class="post-genre">${post.genre}</span>` : ''}
                </div>
                <div class="post-header-right">
                    <i class="fa-solid fa-ellipsis"></i>
                </div>
            </div>
            <p class="post-content">${highlightText(post.content, searchInput.value)}</p>
            ${mediaHTML(post.media, post.mediaType)}
            ${pollHTML(post.poll)}

            <!-- Like + Comment + Share avec compteur -->
            <div class="post-actions">
                <button class="action-btn like-btn ${post.liked ? 'post-liked' : ''}">
                    <i class="fas fa-heart"></i>
                    <span class="count">${post.likes}</span>
                </button>

                <button class="action-btn comment-toggle">
                    <i class="fas fa-comment"></i>
                    <span class="count">${post.comments.length}</span>
                </button>

                <button class="action-btn share-btn ${post.shared ? 'shared' : ''}">
                <i class="fa-solid fa-share-from-square"></i>
                    <span class="count">${post.shares}</span>
                </button>
            </div>

            <!-- Section commentaires -->
            <div class="comment-section" style="display: none;">
                <ul class="comment-list">
                    ${post.comments.map(c => 
                        `<li class="comment-item"><strong>${highlightText(c.user, searchInput.value)}:</strong> ${highlightText(c.text, searchInput.value)}</li>`
                    ).join('')}
                </ul>
                <div style="display:flex; gap:8px; margin-top:10px;">
                    <input type="text" class="comment-input" placeholder="Write a comment...">
                    <button class="comment-btn"> <i class="fa-regular fa-paper-plane"></i> </button>
                </div>
            </div>
        `;

        
        const likeBtn = postEl.querySelector('.like-btn');
        const likeCount = likeBtn.querySelector('.count');
        likeBtn.addEventListener('click', () => {
            if (!post.liked) {
                post.likes++; 
                post.liked = true;
                likeBtn.classList.add('post-liked');
                showNotification(`You liked ${post.userName}'s post`);
            } else {
                post.likes--; post.liked = false;
                likeBtn.classList.remove('post-liked');
            }
            likeCount.textContent = post.likes;
        });

        
        const commentToggle = postEl.querySelector('.comment-toggle');
        const commentSection = postEl.querySelector('.comment-section');
        const commentCount = commentToggle.querySelector('.count');
        commentToggle.addEventListener('click', () => {
            commentSection.style.display = commentSection.style.display === 'none' ? 'block' : 'none';
        });

        
        const shareBtn = postEl.querySelector('.share-btn');
        const shareCount = shareBtn.querySelector('.count');
        shareBtn.addEventListener('click', () => {
            post.shares++;
            post.shared = true;
            shareBtn.classList.add('shared');
            shareCount.textContent = post.shares;

            
            navigator.clipboard.writeText(post.content + "\n Shared from Jordal");
            showNotification('Post shared! Text copied to clipboard');
        });

        
        const commentInput = postEl.querySelector('.comment-input');
        const commentBtn = postEl.querySelector('.comment-btn');
        const commentList = postEl.querySelector('.comment-list');

        commentBtn.addEventListener('click', () => {
            if (commentInput.value.trim()) {
                const newComment = { user: "You", text: commentInput.value };
                post.comments.push(newComment);

                const li = document.createElement('li');
                li.className = 'comment-item';
                li.innerHTML = `<strong>You:</strong> ${commentInput.value}`;
                commentList.appendChild(li);

                commentCount.textContent = post.comments.length;
                commentInput.value = '';
                showNotification('Comment added!');
            }
        });

        bindPoll(postEl, post);

        feed.appendChild(postEl);
    });
}




// ---- Image, video and emoji buttons ----
let selectedFile = null;   // { file, type, url }

const filePreview = document.createElement('div');
filePreview.className = 'file-preview';
document.querySelector('.post-upper').after(filePreview);

function mediaHTML(url, type) {
    if (!url) return '';
    return type === 'video'
        ? `<video class="post-media" src="${url}" controls preload="metadata"></video>`
        : `<img class="post-media" src="${url}" alt="post image">`;
}

function clearFile() {
    selectedFile = null;
    filePreview.innerHTML = '';
}

function setFile(file, type) {
    const maxMB = type === 'video' ? 35 : 5;
    if (file.size > maxMB * 1024 * 1024) {
        showNotification(`The ${type} must be smaller than ${maxMB} MB`);
        return;
    }
    selectedFile = { file, type, url: URL.createObjectURL(file) };
    filePreview.innerHTML = mediaHTML(selectedFile.url, type) +
        '<button type="button" class="remove-file" title="Remove"><i class="fas fa-xmark"></i></button>';
    filePreview.querySelector('.remove-file').addEventListener('click', clearFile);
}

[
    ['image', 'image/jpeg,image/png,image/gif,image/webp'],
    ['video', 'video/mp4,video/webm']
].forEach(([type, accept]) => {
    const picker = document.createElement('input');
    picker.type = 'file';
    picker.accept = accept;
    picker.id = type + '-picker';
    picker.hidden = true;
    document.querySelector('.create-p').appendChild(picker);

    document.getElementById(type).closest('a').addEventListener('click', e => {
        e.preventDefault();
        picker.click();
    });
    picker.addEventListener('change', () => {
        if (picker.files[0]) setFile(picker.files[0], type);
        picker.value = '';
    });
});

const emojiPanel = document.createElement('div');
emojiPanel.className = 'emoji-panel';
emojiPanel.hidden = true;
'😀 😂 🤣 😊 😍 😘 😎 🤔 😅 😭 😡 🥳 😴 🙄 😱 🤩 👍 👎 👏 🙏 💪 🙌 ❤️ 💔 🔥 🎉 ✨ ⚽ 🌿 🦆 🐬 🥜'
    .split(' ')
    .forEach(emoji => {
        const button = document.createElement('button');
        button.type = 'button';
        button.textContent = emoji;
        button.addEventListener('click', () => {
            // Insert where the cursor is.
            postBox.setRangeText(emoji, postBox.selectionStart, postBox.selectionEnd, 'end');
            postBox.dispatchEvent(new Event('input'));
            postBox.focus();
        });
        emojiPanel.appendChild(button);
    });
document.querySelector('.post-bar').appendChild(emojiPanel);

document.querySelector('.emoji').addEventListener('click', e => {
    e.preventDefault();
    e.stopPropagation();
    emojiPanel.hidden = !emojiPanel.hidden;
});
emojiPanel.addEventListener('click', e => e.stopPropagation());
document.addEventListener('click', () => { emojiPanel.hidden = true; });


// ---- Poll button ----
const pollEditor = document.createElement('div');
pollEditor.className = 'poll-editor';
pollEditor.hidden = true;
document.querySelector('.post-upper').after(pollEditor);

function addPollInput() {
    const input = document.createElement('input');
    input.type = 'text';
    input.maxLength = 80;
    input.placeholder = `Option ${pollEditor.querySelectorAll('input').length + 1}`;
    pollEditor.querySelector('.poll-inputs').appendChild(input);
    pollEditor.querySelector('.poll-add').hidden = pollEditor.querySelectorAll('input').length >= 4;
}

function closePoll() {
    pollEditor.hidden = true;
    pollEditor.innerHTML = '';
    postBox.placeholder = 'Type here ...';
}

function openPoll() {
    pollEditor.innerHTML = `
        <div class="poll-inputs"></div>
        <button type="button" class="poll-add">+ Add option</button>
        <button type="button" class="poll-cancel">Remove poll</button>`;
    pollEditor.querySelector('.poll-add').addEventListener('click', addPollInput);
    pollEditor.querySelector('.poll-cancel').addEventListener('click', closePoll);
    addPollInput();
    addPollInput();
    pollEditor.hidden = false;
    postBox.placeholder = 'Ask a question ...';
    postBox.focus();
}

document.getElementById('poll').closest('a').addEventListener('click', e => {
    e.preventDefault();
    pollEditor.hidden ? openPoll() : closePoll();
});

function pollChoices() {
    return [...pollEditor.querySelectorAll('input')].map(i => i.value.trim()).filter(Boolean);
}

// Returns what is missing, or an empty string if the post can be sent.
function pollError(content) {
    if (pollEditor.hidden) return '';
    if (!content) return 'Write the question of your poll';
    if (pollChoices().length < 2) return 'A poll needs at least 2 options';
    return '';
}

function escapeHTML(value) {
    const div = document.createElement('div');
    div.textContent = value;
    return div.innerHTML;
}

function pollHTML(poll) {
    if (!poll) return '';
    const total = poll.options.reduce((sum, o) => sum + o.votes, 0);
    const rows = poll.options.map((o, i) => {
        // Results are shown after you vote.
        const percent = poll.voted === null ? 0 : Math.round(o.votes / total * 100);
        return `<button type="button" class="poll-option ${poll.voted === i ? 'chosen' : ''}" data-option="${i}">
            <span class="poll-bar" style="width:${percent}%"></span>
            <span class="poll-label">${o.label}</span>
            <span class="poll-percent">${poll.voted === null ? '' : percent + '%'}</span>
        </button>`;
    }).join('');
    return `<div class="poll">${rows}<small>${total} ${total === 1 ? 'vote' : 'votes'}</small></div>`;
}

function bindPoll(postEl, post) {
    postEl.querySelectorAll('.poll-option').forEach(button => {
        button.addEventListener('click', () => {
            const choice = Number(button.dataset.option);
            if (post.poll.voted === choice) return;
            if (post.poll.voted !== null) post.poll.options[post.poll.voted].votes--;
            post.poll.options[choice].votes++;
            post.poll.voted = choice;
            postEl.querySelector('.poll').outerHTML = pollHTML(post.poll);
            bindPoll(postEl, post);
        });
    });
}


// ---- Genres ----
let activeGenre = 'All';

// The list next to the Send button. It is filled with the genres from the database.
const genreSelect = document.createElement('select');
genreSelect.className = 'genre-select';
genreSelect.add(new Option('Choose a genre', ''));
document.getElementById('submit-btn').before(genreSelect);


document.getElementById('submit-btn').addEventListener('click', () => {
    const content = postBox.value.trim();
    if (pollError(content)) {
        showNotification(pollError(content));
        return;
    }
    if (!content && !selectedFile) return;
    if (!genreSelect.value) {
        showNotification('Choose a genre for your post');
        return;
    }

    const newPost = {
        id: Date.now(),
        userName: "You",
        userImg: "assests/default-avatar.svg",
        content: content,
        genre: genreSelect.value,
        media: selectedFile ? selectedFile.url : null,
        mediaType: selectedFile ? selectedFile.type : null,
        poll: pollEditor.hidden ? null : {
            voted: null,
            options: pollChoices().map(label => ({ label: escapeHTML(label), votes: 0 }))
        },
        likes: 0,
        liked: false,
        shares: 0,
        shared: false,
        comments: []
    };

    allPosts.unshift(newPost);
    clearFile();
    closePoll();
    // Make sure the new post is visible.
    if (activeGenre !== 'All') selectGenre(newPost.genre);
    renderPosts();                    
    postBox.value = '';
    postBox.style.height = 'auto';
    showNotification('Post published successfully!');
    window.scrollTo({ top: 0, behavior: 'smooth' });  
});

function showNotification(msg) {
    const notif = document.createElement('div');
    notif.className = 'notification';
    notif.textContent = msg;
    document.getElementById('notifications').appendChild(notif);
    setTimeout(() => notif.remove(), 50000);
}





function highlightText(text, query) {
    if (!query.trim()) return text;
    const regex = new RegExp(`(${query.trim()})`, 'gi');
    return text.replace(regex, '<span class="highlight">$1</span>');
}


searchInput.addEventListener('input', () => {
    const query = searchInput.value.toLowerCase().trim();

    const filtered = allPosts.filter(post =>
        post.userName.toLowerCase().includes(query) ||
        post.content.toLowerCase().includes(query) ||
        post.comments.some(c =>
            c.user.toLowerCase().includes(query) ||
            c.text.toLowerCase().includes(query)
        )
    );

    renderPosts(filtered);
});





renderPosts();
