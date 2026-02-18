<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Portal</title>
    <style>
       
        body {
            margin: 0;
            overflow: hidden;
            background: linear-gradient(-45deg, #000000, #1b2735, #3a1c71, #090a0f);
            background-size: 400% 400%;
            animation: nebulaFlow 20s ease infinite;
            height: 100vh;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }

        @keyframes nebulaFlow {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        
        .stars {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 0;
            pointer-events: none;
        }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

        
        .giant-meteor {
            position: absolute; 
            font-size: 150px; 
            z-index: 10; 
            top: -200px; 
            right: -200px;
            
            display: none; 
            filter: drop-shadow(0 0 20px orange);
        }

        .animate-meteor {
            display: block;
            animation: crashLand 3.5s ease-in forwards; 
        }

        @keyframes crashLand {
            0% { 
                top: -200px; 
                right: -200px; 
                transform: scale(0.5); 
                opacity: 1;
            }
            80% {
                
                top: 40%; 
                right: 40%;
                transform: scale(1.5); 
                opacity: 1;
            }
            95% {
                
                top: 50%; 
                right: 50%; 
                transform: translate(50%, -50%) scale(0.1); 
                opacity: 1;
            }
            100% { 
                
                top: 50%; 
                right: 50%; 
                transform: translate(50%, -50%) scale(20); 
                opacity: 0; 
            }
        }

        
        .flash {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: white; opacity: 0; pointer-events: none; z-index: 100;
        }
        .flash-anim { animation: flashBang 0.5s ease-out; }
        @keyframes flashBang { 0% { opacity: 1; } 100% { opacity: 0; } }

        
        .shake-anim { animation: shake 0.5s cubic-bezier(.36,.07,.19,.97) both; }
        @keyframes shake {
            10%, 90% { transform: translate3d(-1px, 0, 0); }
            20%, 80% { transform: translate3d(2px, 0, 0); }
            30%, 50%, 70% { transform: translate3d(-4px, 0, 0); }
            40%, 60% { transform: translate3d(4px, 0, 0); }
        }

        
        .login-wrapper {
            position: relative; z-index: 20; display: none; /* Hidden until timer */
        }
        
        
        .animate-reveal { animation: appearFromDust 0.5s ease-out forwards; }
        @keyframes appearFromDust { 
            from { opacity: 0; transform: scale(0.8); } 
            to { opacity: 1; transform: scale(1); } 
        }

        
        .electric-border {
            --electric-border-color: #5227FF;
            --eb-border-width: 2px;
            position: relative;
            padding: 40px;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            width: 300px;
            text-align: center;
        }

        /* SVG Filters */
        .eb-svg { position: absolute; width: 0; height: 0; pointer-events: none; }
        .eb-layers { position: absolute; inset: 0; border-radius: inherit; pointer-events: none; z-index: 2; overflow: hidden; }
        .eb-stroke, .eb-glow-1, .eb-glow-2, .eb-background-glow { position: absolute; inset: 0; border-radius: inherit; pointer-events: none; box-sizing: border-box; }

        .eb-stroke { border: var(--eb-border-width) solid var(--electric-border-color); filter: url(#turbulent-filter); }
        .eb-glow-1 { border: var(--eb-border-width) solid var(--electric-border-color); opacity: 0.5; filter: blur(4px); animation: pulseGlow 0.2s infinite alternate; }
        .eb-glow-2 { border: var(--eb-border-width) solid #ffffff; opacity: 0.5; filter: blur(2px); animation: pulseGlow 0.3s infinite alternate-reverse; }
        @keyframes pulseGlow { from { opacity: 0.3; } to { opacity: 0.8; } }
        .eb-background-glow { z-index: -1; transform: scale(1.08); filter: blur(32px); opacity: 0.3; background: linear-gradient(-30deg, #5227FF, transparent, #5227FF); }
        
        /* Content Styling */
        .eb-content { position: relative; z-index: 5; }
        h2 { margin-bottom: 20px; text-shadow: 0 0 10px #a965f1; margin-top: 0; }
        input { width: 100%; padding: 12px; margin: 10px 0; border: none; border-radius: 5px; background: rgba(255, 255, 255, 0.9); box-sizing: border-box; }
        button { width: 100%; padding: 12px; background: linear-gradient(45deg, #667eea, #764ba2); color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; font-weight: bold; margin-top: 10px; }
        button:hover { transform: scale(1.05); box-shadow: 0 0 15px #764ba2; }
        a { color: #ccc; text-decoration: none; font-size: 0.9em; display: block; margin-top: 15px; }
    </style>
    <script>
        window.onload = function() {
            const meteor = document.getElementById('intro-meteor');
            const loginBox = document.getElementById('login-wrap');
            const flash = document.getElementById('flash-overlay');
            
            const hasSeenIntro = sessionStorage.getItem('hasSeenIntro');
            const hasError = window.location.href.includes("error") || window.location.href.includes("success");

            if (!hasSeenIntro && !hasError) {
               
                meteor.classList.add('animate-meteor');
                
                
                setTimeout(function() {
                    meteor.style.display = 'none';
                    flash.classList.add('flash-anim'); 
                    
                    loginBox.style.display = 'block';
                    loginBox.classList.add('animate-reveal'); 
                    loginBox.classList.add('shake-anim');     
                    
                    sessionStorage.setItem('hasSeenIntro', 'true');
                }, 3300); 
            } else {
                meteor.style.display = 'none';
                loginBox.style.display = 'block';
            }
        };
    </script>
</head>
<body>

    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>
    <div id="intro-meteor" class="giant-meteor">☄️</div>
    <div id="flash-overlay" class="flash"></div>

    <div id="login-wrap" class="login-wrapper">
        
        <div class="electric-border">
            <svg class="eb-svg">
                <defs>
                    <filter id="turbulent-filter" x="-50%" y="-50%" width="200%" height="200%">
                        <feTurbulence type="fractalNoise" baseFrequency="0.02" numOctaves="1" result="noise" seed="1">
                             <animate attributeName="baseFrequency" values="0.02;0.05;0.01;0.04" dur="0.3s" repeatCount="indefinite" />
                        </feTurbulence>
                        <feDisplacementMap in="SourceGraphic" in2="noise" scale="8" />
                    </filter>
                </defs>
            </svg>

            <div class="eb-layers">
                <div class="eb-stroke"></div>
                <div class="eb-glow-1"></div>
                <div class="eb-glow-2"></div>
                <div class="eb-background-glow"></div>
            </div>

            <div class="eb-content">
                <h2> Login </h2>
                <% if(request.getParameter("success") != null) { %>
                    <p style="color:#0f0; font-size:0.9em;"><%= request.getParameter("success") %></p>
                <% } %>
                <% if(request.getParameter("error") != null) { %>
                    <p style="color:#ff4444; font-size:0.9em;"><%= request.getParameter("error") %></p>
                <% } %>

                <form action="LoginServlet" method="POST">
                    <input type="text" name="username" placeholder="Username" required>
                    <input type="password" name="password" placeholder="Password" required>
                    <button type="submit">Launch Exam</button>
                </form>
                <a href="register.jsp">New ? Sign Up</a>
            </div>
        </div>

    </div>

</body>
</html>