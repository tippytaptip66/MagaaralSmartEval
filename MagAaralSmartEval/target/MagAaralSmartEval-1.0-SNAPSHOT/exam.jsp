<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Mission Active</title>
    <style>
        body {
            margin: 0; font-family: 'Segoe UI', sans-serif; color: #fff;
            background: radial-gradient(ellipse at bottom, #1b2735 0%, #090a0f 100%);
            min-height: 100vh;
        }
        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; pointer-events: none; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

        .navbar { background: rgba(255,255,255,0.05); backdrop-filter: blur(5px); padding: 15px 20px; display: flex; justify-content: space-between; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .navbar h3 { margin: 0; color: #a965f1; }
        .navbar .sub-title { color: #ccc; font-size: 0.9em; margin-left: 10px; }
        
        .container { max-width: 800px; margin: 30px auto; padding: 0 20px; }
        .question-card { background: rgba(0,0,0,0.6); backdrop-filter: blur(10px); border: 1px solid rgba(82,39,255,0.3); padding: 25px; margin-bottom: 20px; border-radius: 15px; }
        .question-text { font-size: 18px; font-weight: 600; color: #e0e0e0; margin-bottom: 15px; }
        
        .options label { display: block; padding: 12px; margin: 8px 0; border: 1px solid rgba(255,255,255,0.1); border-radius: 8px; cursor: pointer; background: rgba(255,255,255,0.05); transition: 0.2s; }
        .options label:hover { background-color: rgba(82,39,255,0.2); border-color: #764ba2; }
        input[type="radio"] { margin-right: 10px; accent-color: #a965f1; }
        
        .submit-btn { background: linear-gradient(45deg, #28a745, #218838); color: white; border: none; padding: 15px 30px; font-size: 18px; border-radius: 8px; cursor: pointer; width: 100%; margin-top: 20px; font-weight: bold; }
        .back-link { color: #ccc; text-decoration: none; margin-bottom: 20px; display: inline-block; }
    </style>
</head>
<body>
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>

    <div class="navbar">
        <div>
            <h3>Examp Page</h3>
            <span class="sub-title">Sector: <%= request.getAttribute("subjectName") %></span>
        </div>
        <span>User: <%= session.getAttribute("username") %></span>
    </div>
    <div class="container">
        <a href="StartExam" class="back-link">← Return to Subjects</a>
        
        <form action="SubmitExam" method="POST">
            
            <input type="hidden" name="subject_id" value="<%= request.getAttribute("subjectId") %>">
            
            <% List<String[]> questions = (List<String[]>) request.getAttribute("questions");
               int count = 1;
               if (questions != null && !questions.isEmpty()) { for (String[] q : questions) { %>
                <div class="question-card">
                    <div class="question-text">Query <%= count++ %>: <%= q[1] %></div>
                    <div class="options">
                        <label><input type="radio" name="q_<%= q[0] %>" value="A"> <%= q[2] %></label>
                        <label><input type="radio" name="q_<%= q[0] %>" value="B"> <%= q[3] %></label>
                        <label><input type="radio" name="q_<%= q[0] %>" value="C"> <%= q[4] %></label>
                        <label><input type="radio" name="q_<%= q[0] %>" value="D"> <%= q[5] %></label>
                    </div>
                    <input type="hidden" name="correct_<%= q[0] %>" value="<%= q[6] %>">
                </div>
            <% }} else { %>
                <div class="question-card" style="text-align: center; padding: 50px;">
                    <h2>No Data</h2><p>Sector empty.</p>
                </div>
            <% } %>
            
            <% if (questions != null && !questions.isEmpty()) { %>
                <button type="submit" class="submit-btn">Transmit Answers</button>
            <% } %>
        </form>
    </div>
</body>
</html>