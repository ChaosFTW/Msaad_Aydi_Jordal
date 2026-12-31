<?php
function page_start(string $title): void
{
    echo '<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">'
        . '<meta name="viewport" content="width=device-width, initial-scale=1.0">'
        . '<title>' . e($title) . ' - Jordal</title>'
        . '<link rel="icon" href="assests/logo.png">'
        . '<link rel="stylesheet" href="style.css"><link rel="stylesheet" href="auth.css">'
        . '</head><body>';
}

function page_end(): void
{
    echo '</body></html>';
}
