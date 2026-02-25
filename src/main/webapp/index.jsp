<%--
    Document   : index.jsp
    Created on : Feb 25, 2026, 9:18:59 PM
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CineSearch — Movie Search App</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
        <style>
            *, *::before, *::after {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            :root {
                --bg: #0a0a0f;
                --surface: #13131a;
                --border: rgba(255,255,255,0.07);
                --gold: #e8b84b;
                --gold-dim: rgba(232, 184, 75, 0.15);
                --text: #f0ece3;
                --muted: #6b6878;
            }

            html, body {
                height: 100%;
            }

            body {
                background-color: var(--bg);
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                font-weight: 300;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                overflow: hidden;
            }

            body::before {
                content: '';
                position: fixed;
                inset: 0;
                background:
                    radial-gradient(ellipse 80% 60% at 50% 0%, rgba(232,184,75,0.06) 0%, transparent 70%),
                    radial-gradient(ellipse 50% 50% at 20% 80%, rgba(120, 80, 180, 0.07) 0%, transparent 60%);
                pointer-events: none;
                z-index: 0;
            }

            body::after {
                content: '';
                position: fixed;
                inset: 0;
                background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
                opacity: 0.35;
                pointer-events: none;
                z-index: 0;
            }

            .wrapper {
                position: relative;
                z-index: 1;
                display: flex;
                flex-direction: column;
                align-items: center;
                gap: 2.5rem;
                width: 100%;
                max-width: 640px;
                padding: 2rem;
                animation: fadeUp 0.8s ease both;
            }

            @keyframes fadeUp {
                from {
                    opacity: 0;
                    transform: translateY(24px);
                }
                to   {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .filmstrip {
                display: flex;
                gap: 6px;
                opacity: 0.25;
                animation: fadeUp 0.6s ease both;
            }

            .filmstrip span {
                width: 28px;
                height: 18px;
                border: 1px solid var(--gold);
                border-radius: 2px;
            }

            .filmstrip span:nth-child(3),
            .filmstrip span:nth-child(7) {
                opacity: 0.4;
            }

            .brand {
                text-align: center;
                animation: fadeUp 0.7s ease 0.1s both;
            }

            .brand-title {
                font-family: 'Bebas Neue', sans-serif;
                font-size: clamp(3.5rem, 10vw, 6rem);
                letter-spacing: 0.08em;
                line-height: 1;
                color: var(--text);
                background: linear-gradient(160deg, #fff 0%, var(--gold) 60%, #c8943a 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .brand-sub {
                font-size: 0.75rem;
                letter-spacing: 0.3em;
                text-transform: uppercase;
                color: var(--muted);
                margin-top: 0.25rem;
            }

            .card {
                width: 100%;
                background: var(--surface);
                border: 1px solid var(--border);
                border-radius: 16px;
                padding: 2rem 2rem 2.25rem;
                position: relative;
                overflow: hidden;
                animation: fadeUp 0.7s ease 0.2s both;
            }

            .card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 2px;
                background: linear-gradient(90deg, transparent, var(--gold), transparent);
            }

            .card-label {
                font-size: 0.7rem;
                letter-spacing: 0.25em;
                text-transform: uppercase;
                color: var(--muted);
                margin-bottom: 1rem;
            }

            .input-row {
                display: flex;
                gap: 0.75rem;
            }

            .search-input {
                flex: 1;
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 10px;
                padding: 0.85rem 1.1rem;
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                font-size: 1rem;
                font-weight: 400;
                outline: none;
                transition: border-color 0.25s, background 0.25s, box-shadow 0.25s;
            }

            .search-input::placeholder {
                color: var(--muted);
            }

            .search-input:focus {
                border-color: rgba(232,184,75,0.5);
                background: rgba(232,184,75,0.04);
                box-shadow: 0 0 0 3px rgba(232,184,75,0.08);
            }

            .search-btn {
                background: var(--gold);
                color: #0a0a0f;
                border: none;
                border-radius: 10px;
                padding: 0.85rem 1.5rem;
                font-family: 'DM Sans', sans-serif;
                font-size: 0.9rem;
                font-weight: 500;
                letter-spacing: 0.05em;
                cursor: pointer;
                display: flex;
                align-items: center;
                gap: 0.5rem;
                transition: background 0.2s, transform 0.15s, box-shadow 0.2s;
                white-space: nowrap;
            }

            .search-btn:hover {
                background: #f5ca6a;
                box-shadow: 0 4px 20px rgba(232,184,75,0.3);
            }

            .search-btn:active {
                transform: scale(0.97);
            }

            .search-btn svg {
                width: 16px;
                height: 16px;
            }

            .hints {
                display: flex;
                gap: 0.5rem;
                flex-wrap: wrap;
                margin-top: 1rem;
            }

            .hint-label {
                font-size: 0.7rem;
                color: var(--muted);
                letter-spacing: 0.1em;
                display: flex;
                align-items: center;
                margin-right: 0.25rem;
            }

            .chip {
                font-size: 0.75rem;
                color: var(--muted);
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 999px;
                padding: 0.25rem 0.75rem;
                cursor: pointer;
                transition: color 0.2s, border-color 0.2s, background 0.2s;
            }

            .chip:hover {
                color: var(--gold);
                border-color: rgba(232,184,75,0.4);
                background: var(--gold-dim);
            }

            .footer {
                font-size: 0.7rem;
                color: var(--muted);
                letter-spacing: 0.1em;
                animation: fadeUp 0.7s ease 0.35s both;
            }
        </style>
    </head>
    <body>

        <div class="wrapper">

            <div class="filmstrip" aria-hidden="true">
                <span></span><span></span><span></span><span></span>
                <span></span><span></span><span></span><span></span><span></span>
            </div>

            <div class="brand">
                <div class="brand-title">CineSearch</div>
                <div class="brand-sub">Discover any film in seconds</div>
            </div>

            <div class="card">
                <div class="card-label">Movie title</div>
                <form action="MovieServlet" method="get">
                    <div class="input-row">
                        <input
                            class="search-input"
                            type="text"
                            name="movie"
                            placeholder="e.g. Inception, The Godfather…"
                            autocomplete="off"
                            required
                            >
                        <button class="search-btn" type="submit">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                            </svg>
                            Search
                        </button>
                    </div>

                    <div class="hints">
                        <span class="hint-label">Try:</span>
                        <span class="chip" onclick="fillSearch('Interstellar')">Interstellar</span>
                        <span class="chip" onclick="fillSearch('Parasite')">Parasite</span>
                        <span class="chip" onclick="fillSearch('Dune')">Dune</span>
                        <span class="chip" onclick="fillSearch('The Dark Knight')">The Dark Knight</span>
                    </div>
                </form>
            </div>

            <div class="footer">© 2026 CineSearch &nbsp;·&nbsp; Powered by MovieServlet</div>

        </div>

        <script>
            function fillSearch(title) {
                document.querySelector('.search-input').value = title;
                document.querySelector('.search-input').focus();
            }
        </script>

    </body>
</html>