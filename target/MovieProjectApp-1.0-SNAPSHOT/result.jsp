<%@ page import="com.google.gson.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    String json = (String) request.getAttribute("movieData");
    if (json == null) {
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CineSearch — Error</title>
        <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
        <style>
            *, *::before, *::after {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }
            :root {
                --bg: #0a0a0f;
                --gold: #e8b84b;
                --text: #f0ece3;
                --muted: #6b6878;
            }
            body {
                background: var(--bg);
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                display: flex;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                flex-direction: column;
                gap: 1.5rem;
            }
            .err-title {
                font-family: 'Bebas Neue', sans-serif;
                font-size: 3rem;
                color: var(--gold);
            }
            .back-btn {
                background: var(--gold);
                color: #0a0a0f;
                border: none;
                border-radius: 10px;
                padding: 0.75rem 1.5rem;
                font-family: 'DM Sans', sans-serif;
                font-size: 0.9rem;
                font-weight: 500;
                cursor: pointer;
                text-decoration: none;
                transition: background 0.2s;
            }
            .back-btn:hover {
                background: #f5ca6a;
            }
        </style>
    </head>
    <body>
        <div class="err-title">No Data</div>
        <p style="color:#6b6878;">No movie data was received from the server.</p>
        <a href="index.jsp" class="back-btn">← Search Again</a>
    </body>
</html>
<%
        return;
    }
    JsonObject obj = JsonParser.parseString(json).getAsJsonObject();
    String responseStatus = obj.get("Response").getAsString();
    if (responseStatus.equals("False")) {
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CineSearch — Not Found</title>
        <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
        <style>
            *, *::before, *::after {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }
            :root {
                --bg: #0a0a0f;
                --gold: #e8b84b;
                --text: #f0ece3;
                --muted: #6b6878;
            }
            body {
                background: var(--bg);
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                display: flex;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                flex-direction: column;
                gap: 1.5rem;
            }
            .err-icon {
                font-size: 4rem;
            }
            .err-title {
                font-family: 'Bebas Neue', sans-serif;
                font-size: 3rem;
                color: #e85b5b;
            }
            .err-sub {
                color: var(--muted);
                font-size: 0.95rem;
            }
            .back-btn {
                background: var(--gold);
                color: #0a0a0f;
                border: none;
                border-radius: 10px;
                padding: 0.75rem 1.5rem;
                font-family: 'DM Sans', sans-serif;
                font-size: 0.9rem;
                font-weight: 500;
                cursor: pointer;
                text-decoration: none;
                transition: background 0.2s;
            }
            .back-btn:hover {
                background: #f5ca6a;
            }
        </style>
    </head>
    <body>
        <div class="err-icon">🎬</div>
        <div class="err-title">Movie Not Found</div>
        <p class="err-sub">We couldn't find any results for your search.</p>
        <a href="index.jsp" class="back-btn">← Try Again</a>
    </body>
</html>
<%
        return;
    }
    String title = obj.get("Title").getAsString();
    String year = obj.get("Year").getAsString();
    String rating = obj.get("imdbRating").getAsString();
    String plot = obj.get("Plot").getAsString();
    String poster = obj.get("Poster").getAsString();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><%=title%> — CineSearch</title>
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
                --gold-dim: rgba(232,184,75,0.12);
                --text: #f0ece3;
                --muted: #6b6878;
            }

            body {
                background-color: var(--bg);
                color: var(--text);
                font-family: 'DM Sans', sans-serif;
                font-weight: 300;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                padding: 2rem 1rem;
            }

            body::before {
                content: '';
                position: fixed;
                inset: 0;
                background:
                    radial-gradient(ellipse 80% 60% at 50% 0%, rgba(232,184,75,0.06) 0%, transparent 70%),
                    radial-gradient(ellipse 50% 50% at 80% 80%, rgba(120,80,180,0.06) 0%, transparent 60%);
                pointer-events: none;
                z-index: 0;
            }

            .wrapper {
                position: relative;
                z-index: 1;
                width: 100%;
                max-width: 780px;
                animation: fadeUp 0.7s ease both;
            }

            @keyframes fadeUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to   {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* Top nav */
            .topbar {
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 2rem;
            }

            .brand {
                font-family: 'Bebas Neue', sans-serif;
                font-size: 1.8rem;
                letter-spacing: 0.1em;
                background: linear-gradient(160deg, #fff 0%, var(--gold) 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                text-decoration: none;
            }

            .back-btn {
                display: flex;
                align-items: center;
                gap: 0.4rem;
                background: rgba(255,255,255,0.05);
                border: 1px solid var(--border);
                color: var(--muted);
                border-radius: 8px;
                padding: 0.5rem 1rem;
                font-family: 'DM Sans', sans-serif;
                font-size: 0.8rem;
                letter-spacing: 0.05em;
                text-decoration: none;
                cursor: pointer;
                transition: color 0.2s, border-color 0.2s, background 0.2s;
            }

            .back-btn:hover {
                color: var(--gold);
                border-color: rgba(232,184,75,0.4);
                background: var(--gold-dim);
            }

            /* Main card */
            .card {
                background: var(--surface);
                border: 1px solid var(--border);
                border-radius: 20px;
                overflow: hidden;
                position: relative;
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

            .card-inner {
                display: flex;
                gap: 2.5rem;
                padding: 2.5rem;
                align-items: flex-start;
            }

            /* Poster */
            .poster-wrap {
                flex-shrink: 0;
                width: 200px;
            }

            .poster-wrap img {
                width: 100%;
                border-radius: 12px;
                display: block;
                box-shadow: 0 8px 40px rgba(0,0,0,0.6);
            }

            .poster-placeholder {
                width: 100%;
                aspect-ratio: 2/3;
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 3rem;
            }

            /* Rating badge */
            .rating-badge {
                margin-top: 0.85rem;
                background: var(--gold-dim);
                border: 1px solid rgba(232,184,75,0.3);
                border-radius: 8px;
                padding: 0.5rem 0.75rem;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 0.4rem;
            }

            .rating-badge .star {
                font-size: 1rem;
            }

            .rating-badge .score {
                font-family: 'Bebas Neue', sans-serif;
                font-size: 1.5rem;
                letter-spacing: 0.05em;
                color: var(--gold);
                line-height: 1;
            }

            .rating-badge .max {
                font-size: 0.7rem;
                color: var(--muted);
                align-self: flex-end;
                padding-bottom: 2px;
            }

            /* Details */
            .details {
                flex: 1;
                display: flex;
                flex-direction: column;
                gap: 1.25rem;
            }

            .movie-title {
                font-family: 'Bebas Neue', sans-serif;
                font-size: clamp(2rem, 5vw, 3.2rem);
                letter-spacing: 0.05em;
                line-height: 1;
                color: var(--text);
            }

            .meta {
                display: flex;
                gap: 0.6rem;
                flex-wrap: wrap;
            }

            .meta-chip {
                font-size: 0.72rem;
                letter-spacing: 0.15em;
                text-transform: uppercase;
                color: var(--muted);
                background: rgba(255,255,255,0.04);
                border: 1px solid var(--border);
                border-radius: 999px;
                padding: 0.3rem 0.8rem;
            }

            .divider {
                height: 1px;
                background: var(--border);
            }

            .section-label {
                font-size: 0.65rem;
                letter-spacing: 0.3em;
                text-transform: uppercase;
                color: var(--muted);
                margin-bottom: 0.4rem;
            }

            .plot-text {
                font-size: 0.95rem;
                line-height: 1.75;
                color: rgba(240,236,227,0.8);
            }

            /* Responsive */
            @media (max-width: 560px) {
                .card-inner {
                    flex-direction: column;
                    padding: 1.5rem;
                    gap: 1.5rem;
                }
                .poster-wrap {
                    width: 140px;
                    margin: 0 auto;
                }
            }
        </style>
    </head>
    <body>

        <div class="wrapper">

            <div class="topbar">
                <a href="index.jsp" class="brand">CineSearch</a>
                <a href="index.jsp" class="back-btn">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="19" y1="12" x2="5" y2="12"/>
                    <polyline points="12 19 5 12 12 5"/>
                    </svg>
                    Search Again
                </a>
            </div>

            <div class="card">
                <div class="card-inner">

                    <div class="poster-wrap">
                        <% if (poster != null && !poster.equals("N/A")) {%>
                        <img src="<%=poster%>" alt="<%=title%> Poster">
                        <% } else { %>
                        <div class="poster-placeholder">🎬</div>
                        <% }%>

                        <div class="rating-badge">
                            <span class="star">⭐</span>
                            <span class="score"><%=rating%></span>
                            <span class="max">/ 10</span>
                        </div>
                    </div>

                    <div class="details">
                        <div class="movie-title"><%=title%></div>

                        <div class="meta">
                            <span class="meta-chip"><%=year%></span>
                            <span class="meta-chip">IMDb <%=rating%></span>
                        </div>

                        <div class="divider"></div>

                        <div>
                            <div class="section-label">Plot</div>
                            <p class="plot-text"><%=plot%></p>
                        </div>
                    </div>

                </div>
            </div>

        </div>

    </body>
</html>