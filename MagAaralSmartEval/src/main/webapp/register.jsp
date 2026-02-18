<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
       
        body {
            margin: 0; overflow: hidden; height: 100vh;
            background: linear-gradient(-45deg, #000000, #1b2735, #3a1c71, #090a0f);
            background-size: 400% 400%;
            animation: nebulaFlow 20s ease infinite;
            font-family: 'Segoe UI', sans-serif;
            display: flex; justify-content: center; align-items: center; color: white;
        }
        @keyframes nebulaFlow { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }

        
        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 0; pointer-events: none; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

        
        .electric-border {
            position: relative; z-index: 10; padding: 40px; background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(10px); border-radius: 15px; width: 300px; text-align: center;
            border: 2px solid #5227FF;
            box-shadow: 0 0 20px rgba(82, 39, 255, 0.4);
        }
        
        h2 { margin-bottom: 20px; text-shadow: 0 0 10px #a965f1; margin-top: 0; }
        input { width: 100%; padding: 12px; margin: 10px 0; border: none; border-radius: 5px; background: rgba(255, 255, 255, 0.9); box-sizing: border-box; }
        button { width: 100%; padding: 12px; background: linear-gradient(45deg, #667eea, #764ba2); color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; font-weight: bold; margin-top: 10px; }
        a { color: #ccc; text-decoration: none; font-size: 0.9em; display: block; margin-top: 15px; }
    </style>
</head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<body>
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>

    <div class="electric-border">
        <h2>Join the Fleet</h2>
        
        <% if(request.getParameter("error") != null) { %>
            <p style="color:#ff4444; font-size:0.9em;"><%= request.getParameter("error") %></p>
        <% } %>

        <form action="RegisterServlet" method="POST">
            <input type="text" name="username" placeholder="Choose Username" required>
            <input type="password" name="password" placeholder="Create Password" required>
            
            <hr style="border: 0; border-top: 1px solid #333; margin: 15px 0;">
            <p style="font-size: 0.8em; color: #aaa; margin: 0;">Are you a Teacher?</p>
            <input type="password" name="admin_code" placeholder="Enter Secret Code (Optional)">
            
            <button type="submit">Sign Up</button>
        </form>
        
        
        <a href="login.jsp" onclick="sessionStorage.setItem('hasSeenIntro', 'true');">Already have an ID? Login</a>
    </div>
</body>
</html>