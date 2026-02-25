<%@ page import="com.google.gson.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
String json = (String)request.getAttribute("movieData");
if(json == null){
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineSearch — Error</title>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        :root { --bg: #0a0a0f; --gold: #e8b84b; --text: #f0ece3; --muted: #6b6878; }
        body {
            background: var(--bg); color: var(--text);
            font-family: 'DM Sans', sans-serif;
            display: flex; align-items: center; justify-content: center;
            min-height: 100vh; flex-direction: column; gap: 1.5rem;
            padding: 1.5rem;
        }
        .err-icon { font-size: 3.5rem; }
        .err-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2rem, 8vw, 3rem); color: var(--gold); text-align: center; }
        .err-sub { color: var(--muted); font-size: 0.9rem; text-align: center; }
        .back-btn {
            background: var(--gold); color: #0a0a0f; border: none; border-radius: 10px;
            padding: 0.85rem 1.75rem; font-family: 'DM Sans', sans-serif;
            font-size: 0.9rem; font-weight: 500; cursor: pointer; text-decoration: none;
            transition: background 0.2s;
        }
        .back-btn:hover { background: #f5ca6a; }
    </style>
</head>
<body>
    <div class="err-icon">📭</div>
    <div class="err-title">No Data</div>
    <p class="err-sub">No movie data was received from the server.</p>
    <a href="index.jsp" class="back-btn">← Search Again</a>
</body>
</html>
<%
    return;
}
JsonObject obj = JsonParser.parseString(json).getAsJsonObject();
String responseStatus = obj.get("Response").getAsString();
if(responseStatus.equals("False")){
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineSearch — Not Found</title>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        :root { --bg: #0a0a0f; --gold: #e8b84b; --text: #f0ece3; --muted: #6b6878; }
        body {
            background: var(--bg); color: var(--text);
            font-family: 'DM Sans', sans-serif;
            display: flex; align-items: center; justify-content: center;
            min-height: 100vh; flex-direction: column; gap: 1.5rem;
            padding: 1.5rem;
        }
        .err-icon { font-size: 3.5rem; }
        .err-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2rem, 8vw, 3rem); color: #e85b5b; text-align: center; }
        .err-sub { color: var(--muted); font-size: 0.9rem; text-align: center; }
        .back-btn {
            background: var(--gold); color: #0a0a0f; border: none; border-radius: 10px;
            padding: 0.85rem 1.75rem; font-family: 'DM Sans', sans-serif;
            font-size: 0.9rem; font-weight: 500; cursor: pointer; text-decoration: none;
            transition: background 0.2s;
        }
        .back-btn:hover { background: #f5ca6a; }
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
String title  = obj.get("Title").getAsString();
String year   = obj.get("Year").getAsString();
String rating = obj.get("imdbRating").getAsString();
String plot   = obj.get("Plot").getAsString();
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
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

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
            padding: 1.25rem 1rem 3rem;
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
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── Topbar ── */
        .topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0.25rem 0;
        }

        .brand {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 1.6rem;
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
            gap: 0.35rem;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            color: var(--muted);
            border-radius: 8px;
            padding: 0.5rem 0.9rem;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.78rem;
            letter-spacing: 0.04em;
            text-decoration: none;
            transition: color 0.2s, border-color 0.2s, background 0.2s;
            white-space: nowrap;
        }

        .back-btn:hover {
            color: var(--gold);
            border-color: rgba(232,184,75,0.4);
            background: var(--gold-dim);
        }

        /* ── Card ── */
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
            top: 0; left: 0; right: 0;
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--gold), transparent);
            z-index: 1;
        }

        /* ── MOBILE-FIRST: stacked layout ── */
        .card-inner {
            display: flex;
            flex-direction: column;
            padding: 1.5rem;
            gap: 1.5rem;
        }

        /* Poster row — horizontal strip on mobile */
        .poster-row {
            display: flex;
            gap: 1.25rem;
            align-items: flex-start;
        }

        .poster-wrap {
            flex-shrink: 0;
            width: 110px;
        }

        .poster-wrap img {
            width: 100%;
            border-radius: 10px;
            display: block;
            box-shadow: 0 6px 30px rgba(0,0,0,0.6);
        }

        .poster-placeholder {
            width: 100%;
            aspect-ratio: 2/3;
            background: rgba(255,255,255,0.04);
            border: 1px solid var(--border);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
        }

        /* Title + meta beside poster on mobile */
        .poster-meta {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 0.6rem;
            padding-top: 0.25rem;
        }

        .movie-title {
            font-family: 'Bebas Neue', sans-serif;
            font-size: clamp(1.6rem, 6vw, 3.2rem);
            letter-spacing: 0.04em;
            line-height: 1.05;
            color: var(--text);
        }

        .meta {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .meta-chip {
            font-size: 0.68rem;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--muted);
            background: rgba(255,255,255,0.04);
            border: 1px solid var(--border);
            border-radius: 999px;
            padding: 0.28rem 0.7rem;
        }

        .rating-badge {
            margin-top: 0.25rem;
            background: var(--gold-dim);
            border: 1px solid rgba(232,184,75,0.3);
            border-radius: 8px;
            padding: 0.45rem 0.7rem;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
            align-self: flex-start;
        }

        .rating-badge .star { font-size: 0.9rem; }

        .rating-badge .score {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 1.3rem;
            letter-spacing: 0.05em;
            color: var(--gold);
            line-height: 1;
        }

        .rating-badge .max {
            font-size: 0.65rem;
            color: var(--muted);
            align-self: flex-end;
            padding-bottom: 1px;
        }

        /* Plot section */
        .divider {
            height: 1px;
            background: var(--border);
        }

        .section-label {
            font-size: 0.62rem;
            letter-spacing: 0.28em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 0.5rem;
        }

        .plot-text {
            font-size: 0.92rem;
            line-height: 1.8;
            color: rgba(240,236,227,0.75);
        }

        /* ── TABLET / DESKTOP: side-by-side layout ── */
        @media (min-width: 560px) {
            body {
                padding: 2rem 1.5rem 3rem;
            }

            .card-inner {
                flex-direction: row;
                padding: 2.5rem;
                gap: 2.5rem;
                align-items: flex-start;
            }

            /* Poster becomes a standalone left column */
            .poster-row {
                flex-direction: column;
                gap: 0.85rem;
                width: 180px;
                flex-shrink: 0;
            }

            .poster-wrap {
                width: 100%;
            }

            .poster-wrap img {
                border-radius: 12px;
            }

            .rating-badge {
                width: 100%;
                justify-content: center;
                margin-top: 0;
                padding: 0.55rem 0.75rem;
            }

            .rating-badge .score {
                font-size: 1.6rem;
            }

            /* Right column: title + meta + plot */
            .poster-meta {
                display: none; /* hidden — title moves to details column */
            }

            .details-col {
                display: flex !important;
                flex: 1;
                flex-direction: column;
                gap: 1.25rem;
            }

            .movie-title {
                font-size: clamp(2rem, 4vw, 3rem);
            }
        }

        /* Details column — hidden on mobile (title is in poster-meta), shown on desktop */
        .details-col {
            display: none;
        }

        /* On mobile, show plot directly */
        .plot-section-mobile {
            display: block;
        }

        @media (min-width: 560px) {
            .plot-section-mobile {
                display: none;
            }
        }
    </style>
</head>
<body>

<div class="wrapper">

    <!-- Topbar -->
    <div class="topbar">
        <a href="index.jsp" class="brand">CineSearch</a>
        <a href="index.jsp" class="back-btn">
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none"
                 stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <line x1="19" y1="12" x2="5" y2="12"/>
                <polyline points="12 19 5 12 12 5"/>
            </svg>
            Search Again
        </a>
    </div>

    <!-- Card -->
    <div class="card">
        <div class="card-inner">

            <!-- LEFT: Poster + rating (also holds title/meta on mobile) -->
            <div class="poster-row">
                <div class="poster-wrap">
                    <% if(poster != null && !poster.equals("N/A")){ %>
                        <img src="<%=poster%>" alt="<%=title%> Poster">
                    <% } else { %>
                        <div class="poster-placeholder">🎬</div>
                    <% } %>
                </div>

                <!-- Title + meta shown beside poster on mobile only -->
                <div class="poster-meta">
                    <div class="movie-title"><%=title%></div>
                    <div class="meta">
                        <span class="meta-chip"><%=year%></span>
                        <span class="meta-chip">IMDb <%=rating%></span>
                    </div>
                    <div class="rating-badge">
                        <span class="star">⭐</span>
                        <span class="score"><%=rating%></span>
                        <span class="max">/ 10</span>
                    </div>
                </div>

                <!-- Rating badge shown below poster on desktop only -->
                <div class="rating-badge" style="display:none;" id="desktop-rating">
                    <span class="star">⭐</span>
                    <span class="score"><%=rating%></span>
                    <span class="max">/ 10</span>
                </div>
            </div>

            <!-- Plot shown below on mobile -->
            <div class="plot-section-mobile">
                <div class="divider"></div>
                <br>
                <div class="section-label">Plot</div>
                <p class="plot-text"><%=plot%></p>
            </div>

            <!-- RIGHT COLUMN: shown on desktop only -->
            <div class="details-col">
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

<script>
    // Show desktop rating badge below poster on tablet+
    function applyLayout() {
        const desktopRating = document.getElementById('desktop-rating');
        if (window.innerWidth >= 560) {
            desktopRating.style.display = 'inline-flex';
        } else {
            desktopRating.style.display = 'none';
        }
    }
    applyLayout();
    window.addEventListener('resize', applyLayout);
</script>

</body>
</html>