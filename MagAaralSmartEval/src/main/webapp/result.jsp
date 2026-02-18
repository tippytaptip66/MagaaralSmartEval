<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Results</title>
    <style>
        
        body {
            margin: 0;
            background: radial-gradient(ellipse at bottom, #1b2735 0%, #090a0f 100%);
            height: 100vh;
            font-family: 'Segoe UI', sans-serif;
            display: flex; align-items: center; justify-content: center;
            color: #fff;
        }
        
        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

       
        .result-card {
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(82, 39, 255, 0.3);
            padding: 50px; border-radius: 20px;
            text-align: center; width: 90%; max-width: 400px;
            box-shadow: 0 0 30px rgba(82, 39, 255, 0.2);
            animation: floatIn 0.8s ease-out;
        }
        @keyframes floatIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

        .score-circle {
            width: 140px; height: 140px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 48px; margin: 0 auto 25px; font-weight: bold;
            box-shadow: 0 0 25px rgba(118, 75, 162, 0.6);
            border: 4px solid rgba(255,255,255,0.1);
        }

        h2 { color: #a965f1; margin-bottom: 10px; text-transform: uppercase; letter-spacing: 2px; }
        p { color: #ccc; margin-bottom: 30px; }

        a {
            text-decoration: none; background: transparent;
            border: 1px solid #fff; color: white;
            padding: 12px 30px; border-radius: 30px;
            transition: all 0.3s; display: inline-block;
        }
        a:hover { background: white; color: #000; box-shadow: 0 0 15px white; }
    </style>
</head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<body>
    
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>

    <div class="result-card">
        <div class="score-circle">
            <%= request.getAttribute("score") %> / <%= request.getAttribute("total") %>
        </div>
        <h2>Mission Complete</h2>
        <p>Performance data has been logged to the mainframe.</p>
        <a href="login.jsp">Return to Base (Logout)</a>
    </div>
</body>
</html>