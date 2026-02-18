<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Join Mission</title>
    <style>
        body {
            margin: 0; font-family: 'Segoe UI', sans-serif; color: #fff;
            background: linear-gradient(-45deg, #000000, #1b2735, #3a1c71, #090a0f);
            background-size: 400% 400%;
            animation: nebulaFlow 20s ease infinite;
            height: 100vh; display: flex; align-items: center; justify-content: center;
        }
        @keyframes nebulaFlow { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }

        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 0; pointer-events: none; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

        /* --- JOIN CARD --- */
        .join-card {
            position: relative; z-index: 10;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(82, 39, 255, 0.5);
            padding: 50px; border-radius: 20px;
            text-align: center; width: 400px;
            box-shadow: 0 0 40px rgba(82, 39, 255, 0.3);
        }

        h1 { margin: 0 0 10px; font-size: 2.5em; color: #a965f1; text-shadow: 0 0 15px rgba(169, 101, 241, 0.6); }
        p { color: #ccc; margin-bottom: 30px; }

        input {
            width: 100%; padding: 15px; font-size: 1.5em; text-align: center;
            border: 2px solid rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.1);
            color: white; border-radius: 10px;
            letter-spacing: 3px; font-weight: bold;
            box-sizing: border-box; text-transform: uppercase;
            transition: 0.3s;
        }
        input:focus { border-color: #5227FF; outline: none; background: rgba(255, 255, 255, 0.15); }
        input::placeholder { letter-spacing: 1px; font-size: 0.8em; color: #aaa; text-transform: none; }

        button {
            width: 100%; padding: 15px; margin-top: 20px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            border: none; border-radius: 10px;
            color: white; font-size: 1.2em; font-weight: bold;
            cursor: pointer; transition: 0.3s;
            box-shadow: 0 5px 15px rgba(118, 75, 162, 0.4);
        }
        button:hover { transform: translateY(-3px); box-shadow: 0 8px 20px rgba(118, 75, 162, 0.6); }

        .logout { position: absolute; top: 20px; right: 20px; color: #ff6b6b; text-decoration: none; border: 1px solid #ff6b6b; padding: 8px 20px; border-radius: 30px; z-index: 20; }
        .logout:hover { background: #ff6b6b; color: white; }
    </style>
</head>
<body>
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>
    
    <a href="login.jsp" class="logout">Abort Mission</a>

    <div class="join-card">
        <h1>Mission Access</h1>
        <p>Enter the 6-digit code provided by your Commander.</p>

        <% if(request.getParameter("error") != null) { %>
            <div style="background: rgba(220, 53, 69, 0.2); color: #ff6b6b; padding: 10px; border-radius: 5px; margin-bottom: 20px;">
                <%= request.getParameter("error") %>
            </div>
        <% } %>

        <form action="StartExam" method="GET">
            <input type="text" name="mission_code" placeholder="Enter Code" required maxlength="10">
            <button type="submit">Join Mission</button>
        </form>
    </div>
</body>
</html>