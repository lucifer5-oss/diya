
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Love </title>

<style>
    body {
        margin: 0;
        overflow: hidden;
        background: black;
        font-family: Arial, sans-serif;
    }

    /* Scrolling text container */
    .scroll-container {
        position: absolute;
        width: 100%;
        height: 200%;
        display: flex;
        flex-wrap: wrap;
        animation: scrollUp 25s linear infinite;
    }

    .text {
        color: white;
        font-size: 20px;
        margin: 5px 10px;
        text-shadow:
            0 0 5px red,
            0 0 10px red,
            0 0 20px red,
            0 0 40px red;
        white-space: nowrap;
    }

    @keyframes scrollUp {
        from {
            transform: translateY(0);
        }
        to {
            transform: translateY(-50%);
        }
    }

    /* Heart styles */
    .heart {
        position: absolute;
        color: red;
        font-size: 20px;
        animation: floatHeart 5s linear forwards;
        opacity: 0.8;
    }

    @keyframes floatHeart {
        0% {
            transform: translateY(100vh) scale(0.5);
            opacity: 0;
        }
        30% {
            opacity: 1;
        }
        100% {
            transform: translateY(-10vh) scale(1.8);
            opacity: 0;
        }
    }
</style>
</head>

<body>

<!-- Background Music -->
<audio autoplay loop>
    <source src="music.mp3" type="audio/mp3">
</audio>

<!-- Scrolling Text -->
<div class="scroll-container" id="container"></div>

<script>
    const container = document.getElementById("container");

    // Fill screen with text
    for (let i = 0; i < 800; i++) {
        const span = document.createElement("span");
        span.className = "text";
        span.innerText = "I love you Diya";
        container.appendChild(span);
    }

    // Create floating hearts
    function createHeart() {
        const heart = document.createElement("div");
        heart.className = "heart";
        heart.innerHTML = "❤️";

        heart.style.left = Math.random() * 100 + "vw";
        heart.style.fontSize = (15 + Math.random() * 25) + "px";

        document.body.appendChild(heart);

        setTimeout(() => {
            heart.remove();
        }, 5000);
    }

    // Generate hearts randomly
    setInterval(createHeart, 600);
</script>

</body>
</html>
