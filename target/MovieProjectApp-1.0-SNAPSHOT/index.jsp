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
        <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='6' fill='%230a0a0f'/%3E%3Crect x='4' y='10' width='24' height='16' rx='2' fill='%23e8b84b'/%3E%3Crect x='4' y='10' width='24' height='5' rx='2' fill='%23c8943a'/%3E%3Cline x1='10' y1='10' x2='8' y2='6' stroke='%230a0a0f' stroke-width='2' stroke-linecap='round'/%3E%3Cline x1='16' y1='10' x2='16' y2='6' stroke='%230a0a0f' stroke-width='2' stroke-linecap='round'/%3E%3Cline x1='22' y1='10' x2='24' y2='6' stroke='%230a0a0f' stroke-width='2' stroke-linecap='round'/%3E%3C/svg%3E">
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
                padding: 1.5rem 1rem;
            }

            /* Ambient glow */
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

            /* Film grain */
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
                gap: 2rem;
                width: 100%;
                max-width: 580px;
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

            /* Filmstrip decoration */
            .filmstrip {
                display: flex;
                gap: 5px;
                opacity: 0.2;
                animation: fadeUp 0.6s ease both;
            }

            .filmstrip span {
                width: clamp(18px, 4vw, 28px);
                height: clamp(12px, 2.5vw, 18px);
                border: 1px solid var(--gold);
                border-radius: 2px;
            }

            .filmstrip span:nth-child(3),
            .filmstrip span:nth-child(7) {
                opacity: 0.4;
            }

            /* Brand */
            .brand {
                text-align: center;
                animation: fadeUp 0.7s ease 0.1s both;
            }

            .brand-title {
                font-family: 'Bebas Neue', sans-serif;
                font-size: clamp(3rem, 15vw, 6rem);
                letter-spacing: 0.08em;
                line-height: 1;
                background: linear-gradient(160deg, #fff 0%, var(--gold) 60%, #c8943a 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .brand-sub {
                font-size: clamp(0.6rem, 2.5vw, 0.75rem);
                letter-spacing: 0.28em;
                text-transform: uppercase;
                color: var(--muted);
                margin-top: 0.3rem;
            }

            /* Search card */
            .card {
                width: 100%;
                background: var(--surface);
                border: 1px solid var(--border);
                border-radius: 16px;
                padding: clamp(1.25rem, 5vw, 2rem);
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
                font-size: 0.68rem;
                letter-spacing: 0.25em;
                text-transform: uppercase;
                color: var(--muted);
                margin-bottom: 0.85rem;
            }

            .input-row {
                display: flex;
                gap: 0.65rem;
            }

            .search-input {
                flex: 1;
                min-width: 0; /* prevents overflow on small screens */
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 10px;
                padding: 0.85rem 1rem;
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                font-size: clamp(0.875rem, 3.5vw, 1rem);
                font-weight: 400;
                outline: none;
                transition: border-color 0.25s, background 0.25s, box-shadow 0.25s;
                -webkit-appearance: none;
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
                flex-shrink: 0;
                background: var(--gold);
                color: #0a0a0f;
                border: none;
                border-radius: 10px;
                padding: 0.85rem clamp(0.85rem, 3vw, 1.5rem);
                font-family: 'DM Sans', sans-serif;
                font-size: clamp(0.8rem, 3vw, 0.9rem);
                font-weight: 500;
                letter-spacing: 0.04em;
                cursor: pointer;
                display: flex;
                align-items: center;
                gap: 0.4rem;
                transition: background 0.2s, transform 0.15s, box-shadow 0.2s;
                white-space: nowrap;
                -webkit-tap-highlight-color: transparent;
            }

            .search-btn:hover {
                background: #f5ca6a;
                box-shadow: 0 4px 20px rgba(232,184,75,0.3);
            }

            .search-btn:active {
                transform: scale(0.96);
            }

            .search-btn svg {
                width: 15px;
                height: 15px;
            }

            /* Hide button text on very small screens, show only icon */
            .btn-text {
                display: inline;
            }

            @media (max-width: 360px) {
                .btn-text {
                    display: none;
                }
                .search-btn {
                    padding: 0.85rem 1rem;
                }
            }

            /* Suggestion chips */
            .hints {
                display: flex;
                gap: 0.45rem;
                flex-wrap: wrap;
                margin-top: 1rem;
                align-items: center;
            }

            .hint-label {
                font-size: 0.68rem;
                color: var(--muted);
                letter-spacing: 0.1em;
                margin-right: 0.15rem;
            }

            .chip {
                font-size: clamp(0.68rem, 2.5vw, 0.75rem);
                color: var(--muted);
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 999px;
                padding: 0.28rem 0.7rem;
                cursor: pointer;
                transition: color 0.2s, border-color 0.2s, background 0.2s;
                -webkit-tap-highlight-color: transparent;
                user-select: none;
            }

            .chip:hover,
            .chip:active {
                color: var(--gold);
                border-color: rgba(232,184,75,0.4);
                background: var(--gold-dim);
            }

            /* Footer */
            .footer {
                font-size: clamp(0.6rem, 2vw, 0.7rem);
                color: var(--muted);
                letter-spacing: 0.1em;
                text-align: center;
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
                            autocorrect="off"
                            autocapitalize="off"
                            spellcheck="false"
                            required
                            >
                        <button class="search-btn" type="submit">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"/>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"/>
                            </svg>
                            <span class="btn-text">Search</span>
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