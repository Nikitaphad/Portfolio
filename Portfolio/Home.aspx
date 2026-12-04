
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Portfolio.Home" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title><%= DeveloperName %> | Full Stack .NET Developer</title>
    <meta name="description" content="Portfolio of a full stack .NET developer: ASP.NET, C#, SQL Server, Web APIs and Angular/React." />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@400;600;800&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet" />

    <style>
        /* ============================================================
           TOKENS
           ============================================================ */
        :root {
            --bg:        #070a12;
            --bg-soft:   #0d1320;
            --panel:     #121a2a;
            --panel-2:   #1a2438;
            --border:    #22304a;
            --text:      #eaf0fb;
            --muted:     #8fa3bf;
            --accent:    #7c5cff;
            --accent-2:  #22d3ee;
            --accent-3:  #f472b6;
            --accent-4:  #fbbf24;
            --ok:        #22c55e;
            --err:       #ef4444;
            --grad:      linear-gradient(135deg, var(--accent) 0%, var(--accent-2) 50%, var(--accent-3) 100%);
            --radius:    20px;
            --radius-sm: 12px;
            --shadow:    0 25px 60px -25px rgba(0,0,0,.8);
            --font-sans: "Bricolage Grotesque", system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
            --font-mono: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, monospace;
            --profile-img: url('Images/Nikita_IMG.png');
        }

        *, *::before, *::after { box-sizing: border-box; }
        html { scroll-behavior: smooth; scroll-padding-top: 90px; }

        body {
            margin: 0;
            font-family: var(--font-sans);
            color: var(--text);
            line-height: 1.65;
            overflow-x: hidden;
            -webkit-font-smoothing: antialiased;
            background:
                radial-gradient(1200px 600px at 10% -10%, rgba(124,92,255,.22), transparent 60%),
                radial-gradient(1000px 500px at 110% 10%, rgba(34,211,238,.16), transparent 60%),
                radial-gradient(800px 600px at 50% 120%, rgba(244,114,182,.12), transparent 60%),
                var(--bg);
        }
        body::before {
            content: "";
            position: fixed; inset: 0;
            background-image:
                linear-gradient(rgba(255,255,255,.035) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,.035) 1px, transparent 1px);
            background-size: 60px 60px;
            mask-image: radial-gradient(ellipse at center, black 30%, transparent 80%);
            -webkit-mask-image: radial-gradient(ellipse at center, black 30%, transparent 80%);
            pointer-events: none;
            z-index: -1;
        }

        /* ============================================================
           PRELOADER
           ============================================================ */
        #preloader {
            position: fixed; inset: 0;
            background: var(--bg);
            display: grid; place-items: center;
            z-index: 9999;
            transition: opacity .5s ease, visibility .5s ease;
        }
        #preloader.hidden { opacity: 0; visibility: hidden; }
        .preloader-inner {
            font-family: var(--font-mono);
            color: var(--accent-2);
            font-size: 1rem;
            display: flex; align-items: center; gap: .6rem;
        }
        .preloader-inner::before {
            content: "";
            width: 14px; height: 14px;
            border-radius: 50%;
            border: 2px solid var(--accent);
            border-top-color: transparent;
            animation: spin 0.8s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        /* ============================================================
           CUSTOM CURSOR
           ============================================================ */
        .cursor-dot,
        .cursor-ring {
            position: fixed;
            top: 0; left: 0;
            border-radius: 50%;
            pointer-events: none;
            z-index: 9998;
            transform: translate(-50%, -50%);
            transition: opacity .2s ease, transform .15s ease;
        }
        .cursor-dot {
            width: 6px; height: 6px;
            background: var(--accent-2);
            box-shadow: 0 0 10px var(--accent-2);
        }
        .cursor-ring {
            width: 36px; height: 36px;
            border: 1.5px solid rgba(124,92,255,.6);
            transition: transform .12s ease-out, width .2s ease, height .2s ease, background .2s ease, border-color .2s ease;
        }
        .cursor-ring.hover {
            width: 60px; height: 60px;
            background: rgba(124,92,255,.1);
            border-color: var(--accent-2);
        }
        @media (hover: none), (pointer: coarse) {
            .cursor-dot, .cursor-ring { display: none; }
        }

        /* ============================================================
           PROGRESS + CURSOR GLOW
           ============================================================ */
        .progress {
            position: fixed; top: 0; left: 0;
            height: 3px; width: 0%;
            background: var(--grad);
            z-index: 100;
            box-shadow: 0 0 20px rgba(124,92,255,.8);
            transition: width .1s linear;
        }
        .cursor-glow {
            position: fixed;
            width: 400px; height: 400px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(124,92,255,.16), transparent 70%);
            transform: translate(-50%, -50%);
            pointer-events: none;
            z-index: 1;
            filter: blur(20px);
        }
        @media (hover: none) { .cursor-glow { display: none; } }

        h1, h2, h3 { line-height: 1.15; margin: 0 0 .5em; font-weight: 800; letter-spacing: -.025em; }
        h1 { font-size: clamp(2.2rem, 5.5vw, 4rem); }
        h2 { font-size: clamp(1.7rem, 3.8vw, 2.6rem); }
        p  { margin: 0 0 1em; }
        a  { color: inherit; text-decoration: none; }
        ul { margin: 0; padding: 0; list-style: none; }
        img { max-width: 100%; display: block; }

        .grad {
            background: linear-gradient(90deg, var(--accent), var(--accent-2), var(--accent-3), var(--accent));
            background-size: 300% 100%;
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            animation: aurora 6s linear infinite;
        }
        @keyframes aurora {
            0%   { background-position: 0% 50%; }
            100% { background-position: 300% 50%; }
        }

        /* ============================================================
           BUTTONS
           ============================================================ */
        .btn {
            position: relative;
            display: inline-flex; align-items: center; gap: .5rem;
            padding: .9rem 1.5rem; border-radius: 999px;
            font-weight: 700; font-size: .95rem;
            border: 1px solid transparent;
            cursor: pointer; overflow: hidden;
            transition: transform .18s ease, box-shadow .3s ease, color .25s ease, border-color .25s ease;
            background: var(--grad); background-size: 200% 200%;
            color: #0a0e1a;
            box-shadow: 0 12px 35px -12px rgba(124,92,255,.85);
            animation: btnShine 5s ease infinite;
        }
        @keyframes btnShine {
            0%, 100% { background-position: 0% 50%; }
            50%      { background-position: 100% 50%; }
        }
        .btn::after {
            content: ""; position: absolute; inset: 0;
            background: linear-gradient(120deg, transparent 30%, rgba(255,255,255,.45) 50%, transparent 70%);
            transform: translateX(-100%);
            transition: transform .7s ease;
            pointer-events: none;
        }
        .btn:hover::after { transform: translateX(100%); }
        .btn:hover  { transform: translateY(-3px); box-shadow: 0 20px 45px -12px rgba(124,92,255,1); }
        .btn:active { transform: translateY(0) scale(.97); }
        .btn:focus-visible { outline: 2px solid var(--accent-2); outline-offset: 3px; }
        .btn-ghost { background: transparent; color: var(--text); border-color: var(--border); box-shadow: none; animation: none; }
        .btn-ghost:hover { border-color: var(--accent-2); color: var(--accent-2); box-shadow: 0 0 30px -8px rgba(34,211,238,.6); }
        .btn-small { padding: .6rem 1.15rem; font-size: .85rem; }
        .btn-wa {
            background: linear-gradient(135deg, #25D366 0%, #128C7E 100%);
            color: #fff;
            box-shadow: 0 12px 35px -12px rgba(37,211,102,.8);
            animation: none;
        }
        .btn-wa:hover { box-shadow: 0 20px 45px -12px rgba(37,211,102,1); }
        .btn-wa svg { width: 20px; height: 20px; }

        /* ============================================================
           NAV — collapses to hamburger on mobile
           ============================================================ */
        .nav {
            position: sticky; top: 0; z-index: 60;
            display: flex; align-items: center; justify-content: space-between;
            padding: 1rem clamp(1rem, 4vw, 3rem);
            backdrop-filter: blur(18px) saturate(180%);
            -webkit-backdrop-filter: blur(18px) saturate(180%);
            background: rgba(7,10,18,.65);
            border-bottom: 1px solid var(--border);
            transition: padding .3s ease, background .3s ease, box-shadow .3s ease;
        }
        .nav.shrink {
            padding: .65rem clamp(1rem, 4vw, 3rem);
            background: rgba(7,10,18,.85);
            box-shadow: 0 10px 30px -20px rgba(0,0,0,.8);
        }
        .logo {
            font-family: var(--font-mono);
            font-weight: 600; font-size: 1.2rem;
            color: var(--accent-2);
            padding: .35rem .7rem; border-radius: var(--radius-sm);
            border: 1px solid var(--border);
            background: rgba(34,211,238,.06);
            transition: transform .3s ease, border-color .3s ease, color .3s ease;
        }
        .logo:hover { transform: rotate(-4deg) scale(1.05); border-color: var(--accent-2); color: var(--accent); }

        .nav-links { display: flex; align-items: center; gap: clamp(.75rem, 2vw, 1.75rem); }
        .nav-links > a:not(.btn) {
            position: relative; color: var(--muted); font-size: .95rem; font-weight: 600;
            transition: color .2s ease;
        }
        .nav-links > a:not(.btn)::after {
            content: ""; position: absolute; left: 0; bottom: -6px;
            width: 100%; height: 2px; background: var(--grad); border-radius: 2px;
            transform: scaleX(0); transform-origin: left;
            transition: transform .3s ease;
        }
        .nav-links > a:not(.btn):hover { color: var(--text); }
        .nav-links > a:not(.btn):hover::after { transform: scaleX(1); }

        .hamburger {
            display: none;
            width: 40px; height: 40px;
            background: transparent;
            border: 1px solid var(--border);
            border-radius: 10px;
            cursor: pointer;
            padding: 8px;
            flex-direction: column;
            justify-content: space-around;
        }
        .hamburger span {
            display: block;
            height: 2px;
            background: var(--text);
            border-radius: 2px;
            transition: transform .3s ease, opacity .3s ease;
        }
        .hamburger.open span:nth-child(1) { transform: translateY(7px) rotate(45deg); }
        .hamburger.open span:nth-child(2) { opacity: 0; }
        .hamburger.open span:nth-child(3) { transform: translateY(-7px) rotate(-45deg); }

        @media (max-width: 720px) {
            .hamburger { display: flex; }
            .nav-links {
                position: absolute;
                top: 100%; left: 0; right: 0;
                flex-direction: column;
                background: rgba(7,10,18,.97);
                backdrop-filter: blur(20px);
                border-bottom: 1px solid var(--border);
                padding: 1.5rem 2rem;
                gap: 1.25rem;
                transform: translateY(-12px);
                opacity: 0;
                visibility: hidden;
                transition: opacity .3s ease, transform .3s ease, visibility .3s ease;
            }
            .nav-links.open {
                opacity: 1; visibility: visible;
                transform: translateY(0);
            }
        }

        /* ============================================================
           HERO
           ============================================================ */
        .hero {
            position: relative;
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: clamp(2rem, 5vw, 5rem);
            align-items: center;
            padding: clamp(3rem, 8vw, 7rem) clamp(1rem, 5vw, 4rem);
            min-height: calc(100vh - 78px);
            overflow: hidden;
            z-index: 2;
        }
        @media (max-width: 900px) {
            .hero { grid-template-columns: 1fr; min-height: auto; padding-top: 2rem; text-align: center; }
            .hero h1, .hero .lead { margin-left: auto; margin-right: auto; }
            .cta { justify-content: center; }
        }

        .hello {
            display: inline-flex; align-items: center; gap: .5rem;
            font-family: var(--font-mono); font-size: .85rem;
            color: var(--accent-2);
            background: rgba(34,211,238,.08);
            border: 1px solid rgba(34,211,238,.3);
            padding: .4rem .9rem; border-radius: 999px;
            margin-bottom: 1.25rem; letter-spacing: .02em;
            box-shadow: 0 0 20px -5px rgba(34,211,238,.5);
        }
        .hello .dotpulse {
            width: 8px; height: 8px; border-radius: 50%;
            background: var(--accent-2);
            box-shadow: 0 0 0 0 rgba(34,211,238,.7);
            animation: dotPulse 1.8s ease-out infinite;
        }
        @keyframes dotPulse {
            0%   { box-shadow: 0 0 0 0 rgba(34,211,238,.7); }
            100% { box-shadow: 0 0 0 10px rgba(34,211,238,0); }
        }
        .hero h1 { max-width: 15ch; }
        .lead { font-size: 1.08rem; color: var(--muted); max-width: 48ch; }
        .cta { display: flex; flex-wrap: wrap; gap: .9rem; margin-top: 1.9rem; }

        /* quick-action toolbar */
        .quick-actions {
            display: flex;
            flex-wrap: wrap;
            gap: .55rem;
            margin-top: 1.5rem;
        }
        .qa {
            display: inline-flex; align-items: center; gap: .4rem;
            padding: .45rem .85rem;
            border-radius: 999px;
            border: 1px solid var(--border);
            background: rgba(18,26,42,.6);
            color: var(--muted);
            font-size: .82rem;
            font-family: var(--font-mono);
            cursor: pointer;
            transition: border-color .2s ease, color .2s ease, transform .2s ease;
        }
        .qa:hover { border-color: var(--accent-2); color: var(--accent-2); transform: translateY(-2px); }
        .qa svg { width: 14px; height: 14px; }

        .blob {
            position: absolute; border-radius: 50%;
            filter: blur(90px); opacity: .55; z-index: -1;
            animation: float 18s ease-in-out infinite;
        }
        .blob.b1 { width: 460px; height: 460px; background: var(--accent);   top: -100px; left: -140px; }
        .blob.b2 { width: 400px; height: 400px; background: var(--accent-2); bottom: -120px; right: -100px; animation-delay: -6s; }
        .blob.b3 { width: 320px; height: 320px; background: var(--accent-3); top: 40%; right: 25%; animation-delay: -12s; opacity: .4; }
        @keyframes float {
            0%, 100% { transform: translate(0,0) scale(1); }
            33%      { transform: translate(35px,-30px) scale(1.1); }
            66%      { transform: translate(-30px,25px) scale(.92); }
        }

        .hero-visual { position: relative; display: grid; place-items: center; gap: 1.25rem; }
        .photo-wrap {
            perspective: 1000px;
            display: grid; place-items: center;
        }
        .photo-card {
            position: relative;
            width: clamp(240px, 32vw, 340px);
            aspect-ratio: 1 / 1.15;
            border-radius: 28px;
            padding: 8px;
            background: var(--grad);
            background-size: 300% 300%;
            animation: aurora 8s linear infinite;
            box-shadow:
                0 30px 70px -20px rgba(124,92,255,.7),
                0 0 0 1px rgba(255,255,255,.08) inset;
            transition: transform .15s cubic-bezier(.22,1,.36,1);
            will-change: transform;
        }
        .photo-card img {
            width: 100%; height: 100%;
            object-fit: cover; border-radius: 22px;
            display: block; background: var(--panel);
        }
        .photo-badge {
            position: absolute; bottom: -18px; right: -18px;
            background: var(--panel); border: 1px solid var(--border);
            padding: .55rem .9rem; border-radius: 12px;
            font-family: var(--font-mono); font-size: .75rem;
            color: var(--ok);
            box-shadow: var(--shadow);
            animation: bob 4s ease-in-out infinite;
            display: inline-flex; align-items: center; gap: .4rem;
        }
        .photo-badge::before {
            content: ""; width: 8px; height: 8px; border-radius: 50%;
            background: var(--ok);
            box-shadow: 0 0 10px var(--ok);
        }
        @keyframes bob {
            0%, 100% { transform: translateY(0); }
            50%      { transform: translateY(-6px); }
        }

        .window {
            background: linear-gradient(180deg, rgba(18,26,42,.94), rgba(26,36,56,.94));
            border: 1px solid var(--border); border-radius: var(--radius);
            box-shadow: var(--shadow); overflow: hidden;
            font-family: var(--font-mono); font-size: .85rem;
            transition: transform .4s ease, box-shadow .4s ease;
            backdrop-filter: blur(10px);
            width: 100%;
        }
        .window:hover { transform: translateY(-6px); box-shadow: 0 35px 80px -25px rgba(124,92,255,.7); }
        .window-bar {
            display: flex; align-items: center; gap: .45rem;
            padding: .7rem 1rem;
            background: rgba(0,0,0,.35);
            border-bottom: 1px solid var(--border);
        }
        .window-bar i { width: 11px; height: 11px; border-radius: 50%; background: #444; display: inline-block; }
        .window-bar i:nth-child(1) { background: #ff5f57; }
        .window-bar i:nth-child(2) { background: #febc2e; }
        .window-bar i:nth-child(3) { background: #28c840; }
        .window-bar span { margin-left: auto; color: var(--muted); font-size: .78rem; }
        #code {
            margin: 0; padding: 1.2rem 1.25rem;
            color: #c7d2fe; white-space: pre-wrap;
            min-height: 180px; line-height: 1.6;
        }
        #code::after { content: "▋"; color: var(--accent-2); animation: blink 1s steps(1) infinite; }
        @keyframes blink { 50% { opacity: 0; } }
        .output {
            padding: .9rem 1.25rem 1.15rem;
            border-top: 1px solid var(--border);
            background: rgba(0,0,0,.35);
            color: var(--muted); font-size: .82rem; min-height: 3.2rem;
        }
        .output .prompt { color: var(--ok); }
        #outText { color: var(--accent-2); margin-left: .5rem; }

        .stats {
            display: grid; grid-template-columns: repeat(3, 1fr);
            gap: 1rem; margin-top: 2rem;
        }
        .stat {
            text-align: center; padding: 1rem .75rem;
            background: rgba(18,26,42,.55);
            border: 1px solid var(--border); border-radius: var(--radius-sm);
            backdrop-filter: blur(8px);
            transition: border-color .3s ease, transform .3s ease;
        }
        .stat:hover { border-color: var(--accent); transform: translateY(-3px); }
        .stat b {
            display: block; font-size: 1.6rem;
            background: var(--grad);
            -webkit-background-clip: text; background-clip: text; color: transparent;
        }
        .stat small { color: var(--muted); font-family: var(--font-mono); font-size: .72rem; }

        /* ============================================================
           SECTIONS
           ============================================================ */
        .section {
            padding: clamp(3rem, 7vw, 6rem) clamp(1rem, 5vw, 4rem);
            max-width: 1200px; margin: 0 auto;
            position: relative; z-index: 2;
        }
        .section h2 { display: inline-block; margin-bottom: 2.5rem; position: relative; }
        .section h2::after {
            content: ""; position: absolute; left: 0; bottom: -12px;
            width: 80px; height: 4px; border-radius: 4px;
            background: var(--grad);
            box-shadow: 0 0 20px rgba(124,92,255,.7);
        }
        .section .subtitle { color: var(--muted); margin-bottom: 2rem; max-width: 60ch; }

        /* beam divider */
        .beam {
            position: relative;
            max-width: 1200px;
            margin: 0 auto;
            height: 1px;
            background: linear-gradient(90deg, transparent, var(--border) 20%, var(--border) 80%, transparent);
            overflow: hidden;
        }
        .beam::after {
            content: "";
            position: absolute;
            top: 0; left: -30%;
            width: 30%; height: 100%;
            background: var(--grad);
            animation: beamMove 6s linear infinite;
        }
        @keyframes beamMove {
            0%   { left: -30%; }
            100% { left: 100%; }
        }

        /* SKILLS */
        .skills { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1.25rem 1.75rem; }
        .skill {
            position: relative;
            background: rgba(18,26,42,.75);
            border: 1px solid var(--border); border-radius: var(--radius-sm);
            padding: 1.1rem 1.25rem;
            transition: border-color .3s ease, transform .3s ease, box-shadow .3s ease;
            backdrop-filter: blur(10px);
        }
        .skill:hover { border-color: var(--accent); transform: translateY(-3px); box-shadow: 0 15px 40px -20px rgba(124,92,255,.6); }
        .skill-head { display: flex; justify-content: space-between; align-items: baseline; gap: 1rem; margin-bottom: .8rem; }
        .skill-head strong { font-size: .98rem; }
        .skill-head small  { color: var(--muted); font-family: var(--font-mono); font-size: .72rem; }
        .skill-level {
            font-family: var(--font-mono);
            font-size: .75rem;
            color: var(--accent-2);
            margin-left: .5rem;
        }
        .bar {
            position: relative; height: 9px; border-radius: 999px;
            background: rgba(255,255,255,.06); overflow: hidden;
        }
        .bar span {
            display: block; height: 100%; width: 0; border-radius: 999px;
            background: var(--grad); background-size: 200% 100%;
            animation: barShine 3s linear infinite;
            box-shadow: 0 0 15px rgba(34,211,238,.7);
            transition: width 1.2s cubic-bezier(.22,1,.36,1);
        }
        @keyframes barShine {
            0%, 100% { background-position: 0% 50%; }
            50%      { background-position: 100% 50%; }
        }

        /* PROJECTS */
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 1.75rem; }
        .card {
            position: relative;
            background: linear-gradient(180deg, rgba(18,26,42,.9), rgba(13,19,32,.9));
            border: 1px solid var(--border); border-radius: var(--radius);
            padding: 1.7rem 1.6rem 1.6rem;
            overflow: hidden;
            transition: transform .3s ease, border-color .3s ease, box-shadow .3s ease;
            backdrop-filter: blur(12px);
            will-change: transform;
        }
        .card::before {
            content: ""; position: absolute; inset: 0;
            background: radial-gradient(circle at top right, rgba(124,92,255,.22), transparent 60%);
            opacity: 0; transition: opacity .3s ease; pointer-events: none;
        }
        .card::after {
            content: "";
            position: absolute;
            top: 0; left: -40%;
            width: 40%; height: 2px;
            background: var(--grad);
            transition: left .6s ease;
        }
        .card:hover::after { left: 100%; }
        .card:hover { border-color: var(--accent); box-shadow: 0 30px 70px -25px rgba(124,92,255,.7); }
        .card:hover::before { opacity: 1; }
        .card h3 { font-size: 1.18rem; margin-bottom: .55rem; }
        .card p  { color: var(--muted); font-size: .93rem; }
        .tags { display: flex; flex-wrap: wrap; gap: .45rem; margin: 1rem 0 1.2rem; }
        .tags li {
            font-family: var(--font-mono); font-size: .72rem;
            padding: .28rem .65rem; border-radius: 999px;
            background: rgba(124,92,255,.15);
            border: 1px solid rgba(124,92,255,.35);
            color: #d6ccff;
        }
        .featured {
            position: absolute;
            top: 1rem; right: 1rem;
            font-family: var(--font-mono);
            font-size: .68rem;
            letter-spacing: .08em;
            text-transform: uppercase;
            color: var(--accent-4);
            background: rgba(251,191,36,.12);
            border: 1px solid rgba(251,191,36,.4);
            padding: .25rem .55rem;
            border-radius: 999px;
        }
        .link {
            display: inline-flex; align-items: center; gap: .4rem;
            font-weight: 700; font-size: .9rem; color: var(--accent-2);
            transition: gap .25s ease, color .25s ease;
        }
        .link:hover { gap: .7rem; color: var(--accent-3); }

        /* TIMELINE */
        .timeline { position: relative; padding-left: 2rem; }
        .timeline::before {
            content: ""; position: absolute; left: 9px; top: 8px; bottom: 8px;
            width: 2px;
            background: linear-gradient(var(--accent), var(--accent-2), var(--accent-3), transparent);
            opacity: .6; border-radius: 2px;
        }
        .job { position: relative; padding: 0 0 2.25rem 1.4rem; }
        .job:last-child { padding-bottom: 0; }
        .dot {
            position: absolute; left: -1.95rem; top: .35rem;
            width: 18px; height: 18px; border-radius: 50%;
            background: var(--bg); border: 3px solid var(--accent-2);
            box-shadow: 0 0 0 0 rgba(34,211,238,.55);
            animation: pulse 2.4s ease-out infinite;
        }
        @keyframes pulse {
            0%   { box-shadow: 0 0 0 0 rgba(34,211,238,.55); }
            70%  { box-shadow: 0 0 0 14px rgba(34,211,238,0); }
            100% { box-shadow: 0 0 0 0 rgba(34,211,238,0); }
        }
        .job h3 { font-size: 1.1rem; margin-bottom: .2rem; }
        .job h3 span { color: var(--muted); font-weight: 400; }
        .job small { color: var(--accent-2); font-family: var(--font-mono); font-size: .78rem; }
        .job ul { margin-top: .7rem; display: grid; gap: .4rem; }
        .job ul li { position: relative; padding-left: 1.2rem; color: var(--muted); font-size: .93rem; }
        .job ul li::before { content: "▸"; position: absolute; left: 0; color: var(--accent); }
        .job:hover { transform: translateX(4px); transition: transform .3s ease; }

        /* CONTACT */
        .contact {
            background: linear-gradient(180deg, rgba(124,92,255,0), rgba(124,92,255,.1));
            border-radius: var(--radius);
            backdrop-filter: blur(6px);
        }
        .contact-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 2.5rem;
            align-items: start;
        }
        @media (max-width: 900px) { .contact-grid { grid-template-columns: 1fr; } }

        .form { display: grid; gap: 1rem; }
        .field { display: grid; gap: .35rem; }
        .field label {
            font-size: .8rem;
            color: var(--muted);
            font-family: var(--font-mono);
            text-transform: uppercase;
            letter-spacing: .06em;
        }
        .form input,
        .form textarea {
            width: 100%; padding: .95rem 1.1rem;
            border-radius: var(--radius-sm);
            border: 1px solid var(--border);
            background: rgba(18,26,42,.85);
            color: var(--text);
            font: inherit; font-size: .95rem;
            transition: border-color .2s ease, box-shadow .2s ease, background .2s ease;
            resize: vertical;
        }
        .form input::placeholder,
        .form textarea::placeholder { color: #64748b; }
        .form input:focus,
        .form textarea:focus {
            outline: none; border-color: var(--accent); background: var(--panel-2);
            box-shadow: 0 0 0 4px rgba(124,92,255,.2);
        }
        .form input.invalid,
        .form textarea.invalid {
            border-color: var(--err);
            box-shadow: 0 0 0 4px rgba(239,68,68,.15);
        }
        .err-msg {
            font-size: .78rem;
            color: var(--err);
            font-family: var(--font-mono);
            min-height: 1em;
        }
        .char-count {
            font-size: .75rem;
            color: var(--muted);
            font-family: var(--font-mono);
            text-align: right;
        }
        .char-count.near-limit { color: var(--accent-4); }

        .form .btn { justify-self: start; margin-top: .4rem; }
        .status { font-size: .9rem; min-height: 1.4em; padding-top: .25rem; }
        .status.ok  { color: var(--ok); }
        .status.err { color: var(--err); }

        /* info panel */
        .info-card {
            background: rgba(18,26,42,.7);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            padding: 1.6rem;
            backdrop-filter: blur(10px);
        }
        .info-card h3 { margin-top: 0; font-size: 1.05rem; }
        .info-card ul { display: grid; gap: .8rem; }
        .info-card li {
            display: flex; gap: .75rem; align-items: flex-start;
            color: var(--muted); font-size: .9rem;
        }
        .info-card li strong { color: var(--text); }
        .info-icon {
            flex-shrink: 0;
            width: 28px; height: 28px;
            border-radius: 8px;
            display: grid; place-items: center;
            background: rgba(124,92,255,.15);
            border: 1px solid rgba(124,92,255,.3);
            color: var(--accent-2);
            font-size: .9rem;
        }
        .copy-row {
            display: flex; align-items: center; gap: .5rem;
            margin-top: 1rem; padding-top: 1rem;
            border-top: 1px solid var(--border);
            font-family: var(--font-mono);
            font-size: .85rem;
        }
        .copy-row button {
            background: rgba(124,92,255,.15);
            border: 1px solid rgba(124,92,255,.3);
            color: var(--accent-2);
            padding: .3rem .65rem;
            border-radius: 8px;
            font-family: inherit;
            font-size: .75rem;
            cursor: pointer;
            transition: background .2s ease, transform .2s ease;
        }
        .copy-row button:hover { background: rgba(124,92,255,.25); transform: translateY(-1px); }

        /* FOOTER */
        .footer {
            display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center;
            gap: 1rem; padding: 2rem clamp(1rem, 5vw, 4rem);
            border-top: 1px solid var(--border);
            color: var(--muted); font-size: .88rem;
            background: rgba(7,10,18,.7);
            backdrop-filter: blur(10px);
            position: relative;
        }
        .socials { display: flex; align-items: center; gap: 1.5rem; flex-wrap: wrap; }
        .socials a { color: var(--muted); transition: color .2s ease, transform .2s ease; }
        .socials a:hover { color: var(--accent-2); transform: translateY(-2px); }
        .clock {
            font-family: var(--font-mono);
            font-size: .8rem;
            color: var(--accent-2);
            opacity: .85;
        }
        .to-top {
            position: fixed;
            bottom: 24px; left: 24px;
            width: 44px; height: 44px;
            border-radius: 50%;
            border: 1px solid var(--border);
            background: rgba(18,26,42,.85);
            backdrop-filter: blur(8px);
            color: var(--accent-2);
            display: grid; place-items: center;
            cursor: pointer;
            z-index: 90;
            transition: transform .2s ease, border-color .2s ease, opacity .2s ease;
            opacity: 0; pointer-events: none;
        }
        .to-top.show { opacity: 1; pointer-events: auto; }
        .to-top:hover { border-color: var(--accent-2); transform: translateY(-3px); }

        .wa-float {
            position: fixed;
            bottom: 24px; right: 24px;
            width: 56px; height: 56px;
            border-radius: 50%;
            background: #25D366;
            color: #fff;
            display: grid; place-items: center;
            box-shadow: 0 10px 30px -8px rgba(37,211,102,.8);
            z-index: 90;
            animation: waBob 3s ease-in-out infinite;
            transition: transform .2s ease;
        }
        .wa-float:hover { transform: scale(1.1); }
        @keyframes waBob {
            0%, 100% { transform: translateY(0); }
            50%      { transform: translateY(-6px); }
        }

        /* REVEAL */
        .reveal { opacity: 0; transform: translateY(30px); transition: opacity .8s ease, transform .8s cubic-bezier(.22,1,.36,1); }
        .reveal.is-visible { opacity: 1; transform: translateY(0); }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                animation-duration: .001ms !important;
                animation-iteration-count: 1 !important;
                transition-duration: .001ms !important;
                scroll-behavior: auto !important;
            }
            .reveal { opacity: 1; transform: none; }
            .cursor-glow, .cursor-dot, .cursor-ring { display: none; }
        }
    </style>
</head>
<body>

    <!-- PRELOADER -->
    <div id="preloader">
        <div class="preloader-inner">Compiling portfolio...</div>
    </div>

    <!-- CURSOR -->
    <div class="cursor-dot" id="cursorDot"></div>
    <div class="cursor-ring" id="cursorRing"></div>
    <div class="cursor-glow" id="cursorGlow"></div>

    <!-- PROGRESS -->
    <div class="progress" id="progress"></div>

    <form id="form1" runat="server">

        <!-- NAV -->
        <header class="nav" id="nav">
            <a href="#top" class="logo">&lt;<%= Initials %> /&gt;</a>
            <button type="button" class="hamburger" id="hamburger" aria-label="Toggle menu" aria-expanded="false">
                <span></span><span></span><span></span>
            </button>
            <nav class="nav-links" id="navLinks">
                <a href="#skills">Skills</a>
                <a href="#projects">Projects</a>
                <a href="#experience">Experience</a>
                <a href="#contact" class="btn btn-small">Hire me</a>
            </nav>
        </header>

        <!-- HERO -->
        <section id="top" class="hero">
            <div class="blob b1"></div>
            <div class="blob b2"></div>
            <div class="blob b3"></div>

            <div class="hero-text reveal">
                <p class="hello"><span class="dotpulse"></span> Available for work · <%= YearsOfExperience %>+ years</p>
                <h1>I build fast, clean web apps with <span class="grad">ASP.NET</span> and C#.</h1>
                <p class="lead">From SQL Server and Web APIs to responsive front ends, I take features from idea to production.</p>

                <div class="cta">
                    <a href="#projects" class="btn magnet">See my work</a>
                    <a href="#contact" class="btn btn-ghost magnet">Get in touch</a>
                </div>

               <div class="quick-actions">
    <!-- EMAIL: opens the user's mail app addressed to you -->
    <a href="mailto:your-email@example.com?subject=Project%20inquiry%20from%20your%20portfolio&body=Hi%20Nikita%2C%0A%0AI%20found%20your%20portfolio%20and%20would%20like%20to%20talk%20about%20a%20project.%0A%0AThanks!"
       class="qa">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16v16H4z"/><path d="M22 6l-10 7L2 6"/></svg>
        Email me
    </a>

    <!-- WHATSAPP: still works, but number is hidden in the URL (not shown on the page) -->
    <a href="https://wa.me/919607697644?text=Hi!%20I%20found%20your%20portfolio." target="_blank" rel="noopener" class="qa">
        <svg viewBox="0 0 24 24" fill="currentColor"><path d="M20.5 3.5A11 11 0 0 0 3.2 17.1L2 22l5-1.3A11 11 0 0 0 20.5 3.5z"/></svg>
        WhatsApp
    </a>

    <!-- CV: opens the PDF in a new tab (also downloadable) -->
    <a href="Content/Nikita_Phad_.NET_Developer.pdf" class="qa" target="_blank" rel="noopener" download>
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><path d="M7 10l5 5 5-5"/><path d="M12 15V3"/></svg>
        Download CV
    </a>
</div>

                <div class="stats">
                    <div class="stat"><b data-count="2">0</b><small>Years exp</small></div>
                    <div class="stat"><b data-count="3">0</b><small>Projects</small></div>
                    <div class="stat"><b data-count="10">0</b><small>Skills</small></div>
                </div>
            </div>

            <div class="hero-visual reveal">
                <div class="photo-wrap" id="photoWrap">
                    <div class="photo-card" id="photoCard">
                        <img src="Images/Nikita_IMG.png" alt="<%= DeveloperName %>" onerror="this.style.display='none';this.parentElement.style.background='var(--panel)';" />
                        <span class="photo-badge">Available</span>
                    </div>
                </div>

                <div class="window" id="codeWindow" data-name="<%= DeveloperName %>">
                    <div class="window-bar">
                        <i></i><i></i><i></i>
                        <span>Program.cs</span>
                    </div>
                    <pre id="code" aria-label="C# code introducing the developer"></pre>
                    <div class="output" id="output" aria-live="polite">
                        <span class="prompt">&gt; dotnet run</span>
                        <span id="outText"></span>
                    </div>
                </div>
            </div>
        </section>

        <div class="beam"></div>

        <!-- SKILLS -->
        <section id="skills" class="section reveal">
            <h2 data-scramble>Skills</h2>
            <p class="subtitle">Tools and technologies I use daily to ship production-grade .NET applications.</p>
            <div class="skills">
                <asp:Repeater ID="rptSkills" runat="server" EnableViewState="false">
                    <ItemTemplate>
                        <div class="skill">
                            <div class="skill-head">
                                <strong>
                                    <%# Eval("Name") %>
                                    <span class="skill-level" data-target="<%# Eval("Level") %>">0%</span>
                                </strong>
                                <small><%# Eval("Group") %></small>
                            </div>
                            <div class="bar" data-level="<%# Eval("Level") %>"><span></span></div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <div class="beam"></div>

        <!-- PROJECTS -->
        <section id="projects" class="section reveal">
            <h2 data-scramble>Projects</h2>
            <p class="subtitle">A selection of things I've built — from internal tools to public APIs.</p>
            <div class="grid">
                <asp:Repeater ID="rptProjects" runat="server" EnableViewState="false">
                    <ItemTemplate>
                        <article class="card tilt">
                            <span class="featured">Featured</span>
                            <h3><%# Eval("Title") %></h3>
                            <p><%# Eval("Description") %></p>
                            <ul class="tags">
                                <%# RenderTags((string)Eval("Stack")) %>
                            </ul>
                            <a class="link" href='<%# Eval("Url") %>' target="_blank" rel="noopener">View on GitHub →</a>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <div class="beam"></div>

        <!-- EXPERIENCE -->
        <section id="experience" class="section reveal">
            <h2 data-scramble>Experience</h2>
            <p class="subtitle">Where I've worked and what I shipped.</p>
            <div class="timeline">
                <asp:Repeater ID="rptExperience" runat="server" EnableViewState="false">
                    <ItemTemplate>
                        <div class="job">
                            <div class="dot"></div>
                            <h3><%# Eval("Role") %> <span>at <%# Eval("Company") %></span></h3>
                            <small><%# Eval("Period") %></small>
                            <ul>
                                <%# RenderPoints((string[])Eval("Points")) %>
                            </ul>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <div class="beam"></div>

        <!-- CONTACT -->
        <section id="contact" class="section contact reveal">
            <h2 data-scramble>Let's work together</h2>
            <p class="subtitle">Have a project or role in mind? Fill in the form — it opens WhatsApp with your message pre-filled. One tap to send.</p>

            <div class="contact-grid">
                <div class="form">
                    <div class="field">
                        <label for="txtName">Your name *</label>
                        <asp:TextBox ID="txtName" runat="server" placeholder="Jane Doe" MaxLength="80" ClientIDMode="Static" />
                        <div class="err-msg" id="errName"></div>
                    </div>

                    <div class="field">
                        <label for="txtEmail">Email (optional)</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="jane@example.com" MaxLength="120" ClientIDMode="Static" />
                        <div class="err-msg" id="errEmail"></div>
                    </div>

                    <div class="field">
                        <label for="txtMessage">Message *</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" placeholder="What are you building?" MaxLength="2000" ClientIDMode="Static" />
                        <div class="char-count" id="charCount">0 / 2000</div>
                        <div class="err-msg" id="errMessage"></div>
                    </div>

                    <button type="button" id="btnWhatsApp" class="btn btn-wa magnet">
                        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                            <path d="M20.5 3.5A11 11 0 0 0 3.2 17.1L2 22l5-1.3A11 11 0 0 0 20.5 3.5zM12 20a8 8 0 0 1-4-1.1l-.3-.2-3 .8.8-2.9-.2-.3A8 8 0 1 1 12 20zm4.6-5.9c-.3-.1-1.5-.7-1.7-.8-.2-.1-.4-.1-.6.1l-.8 1c-.1.2-.3.2-.5.1a6.6 6.6 0 0 1-3.2-2.8c-.2-.4 0-.5.2-.7l.4-.5c.1-.2.1-.3 0-.5l-.8-1.8c-.2-.4-.4-.4-.6-.4h-.5c-.2 0-.4 0-.6.3-.2.2-.8.8-.8 1.9 0 1.1.8 2.2.9 2.4.1.2 1.6 2.4 3.9 3.4 2.3 1 2.3.7 2.7.6.4 0 1.3-.5 1.5-1.1.2-.6.2-1 .1-1.1z"/>
                        </svg>
                        Send on WhatsApp
                    </button>
                    <asp:Label ID="lblStatus" runat="server" CssClass="status" EnableViewState="false" />
                </div>

                <aside class="info-card">
                    <h3>What happens next?</h3>
                    <ul>
                        <li>
                            <span class="info-icon">1</span>
                            <div><strong>Click the button.</strong> WhatsApp opens in a new tab with your message already written.</div>
                        </li>
                        <li>
                            <span class="info-icon">2</span>
                            <div><strong>Press Send in WhatsApp.</strong> That's it — I receive your message instantly.</div>
                        </li>
                        <li>
                            <span class="info-icon">3</span>
                            <div><strong>I reply within a day.</strong> Usually much faster during business hours (IST).</div>
                        </li>
                    </ul>
                    <div class="copy-row">
    <span style="color: var(--muted);">Prefer email?</span>
    <a href="mailto:your-email@example.com?subject=Project%20inquiry%20from%20your%20portfolio"
       style="color: var(--accent-2); font-weight: 600;">
        Send an email instead →
    </a>
</div>
                </aside>
            </div>
        </section>

        <footer class="footer">
            <span>&copy; <%= DateTime.Now.Year %> <%= DeveloperName %></span>
            <span class="socials">
                <span class="clock" id="clock"></span>
                <a href="https://github.com/your-username" target="_blank" rel="noopener">GitHub</a>
                <a href="https://linkedin.com/in/your-username" target="_blank" rel="noopener">LinkedIn</a>
            </span>
        </footer>
    </form>

    <button type="button" class="to-top" id="toTop" aria-label="Back to top">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 19V5M5 12l7-7 7 7"/></svg>
    </button>

    <a href="https://wa.me/919607697644?text=Hi!%20I%20saw%20your%20portfolio."
       target="_blank" rel="noopener" class="wa-float" aria-label="Chat on WhatsApp">
        <svg viewBox="0 0 24 24" fill="currentColor" width="26" height="26">
            <path d="M20.5 3.5A11 11 0 0 0 3.2 17.1L2 22l5-1.3A11 11 0 0 0 20.5 3.5zM12 20a8 8 0 0 1-4-1.1l-.3-.2-3 .8.8-2.9-.2-.3A8 8 0 1 1 12 20z"/>
        </svg>
    </a>

    <script>
        (function () {
            'use strict';

            var WHATSAPP_NUMBER = '919607697644';
            var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
            var canHover = window.matchMedia('(hover: hover)').matches;

            /* ---------- 0. Preloader ---------- */
            window.addEventListener('load', function () {
                setTimeout(function () {
                    var p = document.getElementById('preloader');
                    if (p) p.classList.add('hidden');
                }, 400);
            });
            // fallback in case load never fires
            setTimeout(function () {
                var p = document.getElementById('preloader');
                if (p) p.classList.add('hidden');
            }, 2000);

            /* ---------- 1. Scroll progress ---------- */
            var progress = document.getElementById('progress');
            function updateProgress() {
                var h = document.documentElement;
                var pct = (h.scrollTop / (h.scrollHeight - h.clientHeight)) * 100;
                if (progress) progress.style.width = pct + '%';
            }
            window.addEventListener('scroll', updateProgress, { passive: true });
            updateProgress();

            /* ---------- 2. Nav shrink + back-to-top ---------- */
            var nav = document.getElementById('nav');
            var toTop = document.getElementById('toTop');
            window.addEventListener('scroll', function () {
                if (window.scrollY > 60) nav && nav.classList.add('shrink');
                else nav && nav.classList.remove('shrink');

                if (window.scrollY > 500) toTop && toTop.classList.add('show');
                else toTop && toTop.classList.remove('show');
            }, { passive: true });

            if (toTop) toTop.addEventListener('click', function () {
                window.scrollTo({ top: 0, behavior: 'smooth' });
            });

            /* ---------- 3. Mobile menu ---------- */
            var hamburger = document.getElementById('hamburger');
            var navLinks = document.getElementById('navLinks');
            if (hamburger && navLinks) {
                hamburger.addEventListener('click', function () {
                    var open = navLinks.classList.toggle('open');
                    hamburger.classList.toggle('open', open);
                    hamburger.setAttribute('aria-expanded', open ? 'true' : 'false');
                });
                navLinks.querySelectorAll('a').forEach(function (a) {
                    a.addEventListener('click', function () {
                        navLinks.classList.remove('open');
                        hamburger.classList.remove('open');
                        hamburger.setAttribute('aria-expanded', 'false');
                    });
                });
            }

            /* ---------- 4. Custom cursor ---------- */
            var dot = document.getElementById('cursorDot');
            var ring = document.getElementById('cursorRing');
            var glow = document.getElementById('cursorGlow');

            if (canHover && !reduceMotion && dot && ring && glow) {
                var mx = 0, my = 0, rx = 0, ry = 0, gx = 0, gy = 0;
                document.addEventListener('mousemove', function (e) {
                    mx = e.clientX; my = e.clientY;
                    dot.style.left = mx + 'px';
                    dot.style.top = my + 'px';
                });
                (function animateCursor() {
                    rx += (mx - rx) * 0.2;
                    ry += (my - ry) * 0.2;
                    ring.style.left = rx + 'px';
                    ring.style.top = ry + 'px';

                    gx += (mx - gx) * 0.1;
                    gy += (my - gy) * 0.1;
                    glow.style.left = gx + 'px';
                    glow.style.top = gy + 'px';
                    requestAnimationFrame(animateCursor);
                })();
                document.querySelectorAll('a, button, .card, input, textarea').forEach(function (el) {
                    el.addEventListener('mouseenter', function () { ring.classList.add('hover'); });
                    el.addEventListener('mouseleave', function () { ring.classList.remove('hover'); });
                });
            } else if (ring) {
                ring.style.display = 'none';
                if (dot) dot.style.display = 'none';
            }

            /* ---------- 5. Typing hero code ---------- */
            var codeEl = document.getElementById('code');
            var outEl = document.getElementById('outText');
            var winEl = document.getElementById('codeWindow');
            var name = (winEl && winEl.dataset.name) ? winEl.dataset.name : 'Developer';

            var codeLines = [
                'using System;',
                '',
                'namespace Portfolio',
                '{',
                '    class Program',
                '    {',
                '        static void Main()',
                '        {',
                '            var dev = "' + name.replace(/"/g, '\\"') + '";',
                '            Console.WriteLine($"Hi, I\'m {dev}");',
                '            Console.WriteLine("Full Stack .NET Developer");',
                '        }',
                '    }',
                '}'
            ].join('\n');

            function typeText(el, text, speed, done) {
                var i = 0;
                el.textContent = '';
                (function step() {
                    if (i <= text.length) {
                        el.textContent = text.slice(0, i);
                        i++;
                        setTimeout(step, speed);
                    } else if (done) { done(); }
                })();
            }

            if (codeEl && outEl) {
                if (reduceMotion) {
                    codeEl.textContent = codeLines;
                    outEl.textContent = 'Hi, I\'m ' + name + ' — Full Stack .NET Developer';
                } else {
                    typeText(codeEl, codeLines, 14, function () {
                        setTimeout(function () {
                            typeText(outEl, 'Hi, I\'m ' + name + ' — Full Stack .NET Developer', 28);
                        }, 250);
                    });
                }
            }

            /* ---------- 6. Stat counters ---------- */
            var counters = document.querySelectorAll('.stat b[data-count]');
            function animateCount(el) {
                var target = parseInt(el.getAttribute('data-count'), 10) || 0;
                var duration = 1400;
                var start = performance.now();
                (function tick(now) {
                    var t = Math.min((now - start) / duration, 1);
                    el.textContent = Math.floor(t * target);
                    if (t < 1) requestAnimationFrame(tick);
                    else el.textContent = target;
                })(performance.now());
            }

            /* ---------- 7. Skill bars + % counters ---------- */
            function fillBars() {
                var bars = document.querySelectorAll('.bar[data-level]');
                for (var i = 0; i < bars.length; i++) {
                    var bar = bars[i];
                    var span = bar.querySelector('span');
                    if (!span) continue;
                    var level = parseInt(bar.getAttribute('data-level'), 10) || 0;
                    span.style.width = Math.max(0, Math.min(100, level)) + '%';

                    var label = bar.parentElement.querySelector('.skill-level');
                    if (label && !label.dataset.done) {
                        label.dataset.done = '1';
                        var target = parseInt(label.dataset.target || level, 10);
                        var start = performance.now();
                        (function tick(now) {
                            var t = Math.min((now - start) / 1200, 1);
                            label.textContent = Math.floor(t * target) + '%';
                            if (t < 1) requestAnimationFrame(tick);
                            else label.textContent = target + '%';
                        })(performance.now());
                    }
                }
            }

            /* ---------- 8. Reveal ---------- */
            var revealEls = document.querySelectorAll('.reveal');
            if ('IntersectionObserver' in window) {
                var io = new IntersectionObserver(function (entries) {
                    entries.forEach(function (entry) {
                        if (!entry.isIntersecting) return;
                        entry.target.classList.add('is-visible');
                        if (entry.target.classList.contains('hero-text')) counters.forEach(animateCount);
                        if (entry.target.id === 'skills') fillBars();
                        io.unobserve(entry.target);
                    });
                }, { threshold: 0.15 });
                revealEls.forEach(function (el) { io.observe(el); });
                var skills = document.getElementById('skills');
                if (skills && skills.getBoundingClientRect().top < window.innerHeight) fillBars();
            } else {
                revealEls.forEach(function (el) { el.classList.add('is-visible'); });
                counters.forEach(animateCount);
                fillBars();
            }

            /* ---------- 9. Card tilt + photo parallax ---------- */
            if (!reduceMotion && canHover) {
                document.querySelectorAll('.card.tilt').forEach(function (card) {
                    card.addEventListener('mousemove', function (e) {
                        var r = card.getBoundingClientRect();
                        var px = (e.clientX - r.left) / r.width - 0.5;
                        var py = (e.clientY - r.top) / r.height - 0.5;
                        card.style.transform =
                            'perspective(1000px) rotateY(' + (px * 10) + 'deg) rotateX(' + (-py * 10) + 'deg) translateY(-4px)';
                    });
                    card.addEventListener('mouseleave', function () { card.style.transform = ''; });
                });

                var wrap = document.getElementById('photoWrap');
                var card = document.getElementById('photoCard');
                if (wrap && card) {
                    wrap.addEventListener('mousemove', function (e) {
                        var r = wrap.getBoundingClientRect();
                        var px = (e.clientX - r.left) / r.width - 0.5;
                        var py = (e.clientY - r.top) / r.height - 0.5;
                        card.style.transform = 'perspective(1000px) rotateY(' + (px * 12) + 'deg) rotateX(' + (-py * 12) + 'deg)';
                    });
                    wrap.addEventListener('mouseleave', function () {
                        card.style.transform = '';
                    });
                }
            }

            /* ---------- 10. Magnetic buttons ---------- */
            if (!reduceMotion && canHover) {
                document.querySelectorAll('.magnet').forEach(function (btn) {
                    btn.addEventListener('mousemove', function (e) {
                        var r = btn.getBoundingClientRect();
                        var x = e.clientX - r.left - r.width / 2;
                        var y = e.clientY - r.top - r.height / 2;
                        btn.style.transform = 'translate(' + (x * 0.25) + 'px,' + (y * 0.25) + 'px)';
                    });
                    btn.addEventListener('mouseleave', function () { btn.style.transform = ''; });
                });
            }

            /* ---------- 11. Nav active link ---------- */
            var navA = Array.prototype.slice.call(
                document.querySelectorAll('.nav-links a[href^="#"]:not(.btn)')
            );
            if (navA.length && 'IntersectionObserver' in window) {
                var secs = navA.map(function (a) {
                    return document.querySelector(a.getAttribute('href'));
                }).filter(Boolean);
                var spy = new IntersectionObserver(function (entries) {
                    entries.forEach(function (entry) {
                        if (!entry.isIntersecting) return;
                        navA.forEach(function (a) {
                            a.style.color = (a.getAttribute('href') === '#' + entry.target.id) ? 'var(--text)' : '';
                        });
                    });
                }, { rootMargin: '-45% 0px -50% 0px' });
                secs.forEach(function (s) { spy.observe(s); });
            }

            /* ---------- 12. Text scramble ---------- */
            var scrambleChars = '!<>-_\\/[]{}—=+*^?#________';
            function scramble(el) {
                var finalText = el.textContent;
                var frame = 0, totalFrames = 20;
                var interval = setInterval(function () {
                    var out = '';
                    for (var i = 0; i < finalText.length; i++) {
                        if (i < finalText.length * (frame / totalFrames)) out += finalText[i];
                        else if (finalText[i] === ' ') out += ' ';
                        else out += scrambleChars[Math.floor(Math.random() * scrambleChars.length)];
                    }
                    el.textContent = out;
                    frame++;
                    if (frame > totalFrames) {
                        el.textContent = finalText;
                        clearInterval(interval);
                    }
                }, 40);
            }
            if (!reduceMotion && 'IntersectionObserver' in window) {
                var sio = new IntersectionObserver(function (entries) {
                    entries.forEach(function (e) {
                        if (e.isIntersecting) { scramble(e.target); sio.unobserve(e.target); }
                    });
                }, { threshold: 0.5 });
                document.querySelectorAll('[data-scramble]').forEach(function (el) { sio.observe(el); });
            }

            /* ---------- 13. Character counter ---------- */
            var msg = document.getElementById('txtMessage');
            var counter = document.getElementById('charCount');
            if (msg && counter) {
                msg.addEventListener('input', function () {
                    var len = msg.value.length;
                    counter.textContent = len + ' / 2000';
                    counter.classList.toggle('near-limit', len > 1800);
                });
            }

            /* ---------- 14. Form validation ---------- */
            function validate() {
                var ok = true;
                var nameEl = document.getElementById('txtName');
                var emailEl = document.getElementById('txtEmail');
                var msgEl = document.getElementById('txtMessage');

                var name = nameEl ? nameEl.value.trim() : '';
                var email = emailEl ? emailEl.value.trim() : '';
                var message = msgEl ? msgEl.value.trim() : '';

                var errName = document.getElementById('errName');
                var errEmail = document.getElementById('errEmail');
                var errMessage = document.getElementById('errMessage');

                nameEl.classList.remove('invalid');
                emailEl.classList.remove('invalid');
                msgEl.classList.remove('invalid');
                if (errName) errName.textContent = '';
                if (errEmail) errEmail.textContent = '';
                if (errMessage) errMessage.textContent = '';

                if (name.length < 2) {
                    nameEl.classList.add('invalid');
                    if (errName) errName.textContent = 'Please enter your name.';
                    ok = false;
                }
                if (email && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) {
                    emailEl.classList.add('invalid');
                    if (errEmail) errEmail.textContent = 'That email looks invalid.';
                    ok = false;
                }
                if (message.length < 5) {
                    msgEl.classList.add('invalid');
                    if (errMessage) errMessage.textContent = 'Please write a short message (min 5 chars).';
                    ok = false;
                }
                return ok;
            }

            /* ---------- 15. WhatsApp send ---------- */
            var btnWa = document.getElementById('btnWhatsApp');
            if (btnWa) {
                btnWa.addEventListener('click', function () {
                    if (!validate()) return;

                    var name = document.getElementById('txtName').value.trim();
                    var email = document.getElementById('txtEmail').value.trim();
                    var message = document.getElementById('txtMessage').value.trim();

                    var text =
                        'Hi! I found your portfolio.\n\n' +
                        'Name: ' + name + '\n' +
                        (email ? 'Email: ' + email + '\n' : '') +
                        '\n' + message;

                    var url = 'https://wa.me/' + WHATSAPP_NUMBER + '?text=' + encodeURIComponent(text);
                    window.open(url, '_blank', 'noopener');
                });
            }

            /* ---------- 16. Copy phone ---------- */
            //var copyBtn = document.getElementById('btnCopyPhone');
            //if (copyBtn) {
            //    copyBtn.addEventListener('click', function () {
            //        var phone = '+919607697644';
            //        if (navigator.clipboard && navigator.clipboard.writeText) {
            //            navigator.clipboard.writeText(phone).then(function () {
            //                var old = copyBtn.textContent;
            //                copyBtn.textContent = 'Copied!';
            //                setTimeout(function () { copyBtn.textContent = old; }, 1500);
            //            });
            //        } else {
            //            var tmp = document.createElement('textarea');
            //            tmp.value = phone;
            //            document.body.appendChild(tmp);
            //            tmp.select();
            //            try { document.execCommand('copy'); } catch (e) { }
            //            document.body.removeChild(tmp);
            //            copyBtn.textContent = 'Copied!';
            //            setTimeout(function () { copyBtn.textContent = 'Copy'; }, 1500);
            //        }
            //    });
            //}

            /* ---------- 17. Live clock ---------- */
            var clock = document.getElementById('clock');
            if (clock) {
                function tick() {
                    var now = new Date();
                    var h = String(now.getHours()).padStart(2, '0');
                    var m = String(now.getMinutes()).padStart(2, '0');
                    clock.textContent = 'Local time ' + h + ':' + m;
                }
                tick();
                setInterval(tick, 30000);
            }
        })();
    </script>
</body>
</html>