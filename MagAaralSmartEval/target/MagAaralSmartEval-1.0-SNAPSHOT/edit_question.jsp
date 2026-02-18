<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Challenge Data</title>
    <style>
       
        body {
            margin: 0;
            background: radial-gradient(ellipse at bottom, #1b2735 0%, #090a0f 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
            display: flex; justify-content: center; padding-top: 50px;
            color: #fff;
        }
        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

     
        .card {
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(82, 39, 255, 0.3);
            padding: 40px; border-radius: 15px;
            width: 90%; max-width: 600px; box-sizing: border-box;
            box-shadow: 0 0 30px rgba(0, 0, 0, 0.5);
        }

        h2 { margin-top: 0; color: #a965f1; border-bottom: 2px solid #5227FF; padding-bottom: 10px; display: inline-block; }

     
        label { display: block; margin-top: 15px; font-size: 0.9em; color: #aaa; }
        
        input, select {
            width: 100%; padding: 12px; margin: 5px 0 15px;
            border: 1px solid rgba(255,255,255,0.2);
            background: rgba(255, 255, 255, 0.1);
            color: white; border-radius: 5px;
            box-sizing: border-box;
        }
        select option { background: #1b2735; color: white; }

        button {
            width: 100%; padding: 12px;
            background: linear-gradient(45deg, #f1c40f, #d4ac0d);
            color: #111; border: none; border-radius: 5px;
            cursor: pointer; font-weight: bold; font-size: 16px;
            margin-top: 20px;
        }
        button:hover { transform: scale(1.02); box-shadow: 0 0 15px rgba(241, 196, 15, 0.5); }

        .back-link {
            display: block; margin-top: 20px; text-align: center;
            color: #aaa; text-decoration: none; border: 1px solid #555;
            padding: 10px; border-radius: 5px; transition: all 0.3s;
        }
        .back-link:hover { background: rgba(255,255,255,0.1); color: white; border-color: white; }
    </style>
</head>
<body>
   
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>

    <div class="card">
        <h2>Modify Challenge Data</h2>
        
        <% String[] q = (String[]) request.getAttribute("qData"); %>
        
        <form action="ManageSystemServlet" method="POST">
            <input type="hidden" name="action" value="updateQuestion">
            <input type="hidden" name="question_id" value="<%= q[0] %>">
            
            <label>Target Sector:</label>
            <select name="subject_id">
                <% 
                List<String[]> subs = (List<String[]>) request.getAttribute("subjects");
                if(subs != null) { 
                    for(String[] s : subs) {
                        String selected = s[0].equals(q[7]) ? "selected" : "";
                %>
                    <option value="<%= s[0] %>" <%= selected %>><%= s[1] %></option>
                <% }} %>
            </select>

            <label>Challenge Text:</label>
            <input type="text" name="question_text" value="<%= q[1] %>" required>

            <label>Vector Options:</label>
            <input type="text" name="option_a" value="<%= q[2] %>" required placeholder="Option A">
            <input type="text" name="option_b" value="<%= q[3] %>" required placeholder="Option B">
            <input type="text" name="option_c" value="<%= q[4] %>" required placeholder="Option C">
            <input type="text" name="option_d" value="<%= q[5] %>" required placeholder="Option D">

            <label>Correct Answer</label>
            <select name="correct_answer">
                <option value="A" <%= q[6].equals("A") ? "selected" : "" %>>Option A</option>
                <option value="B" <%= q[6].equals("B") ? "selected" : "" %>>Option B</option>
                <option value="C" <%= q[6].equals("C") ? "selected" : "" %>>Option C</option>
                <option value="D" <%= q[6].equals("D") ? "selected" : "" %>>Option D</option>
            </select>

            <button type="submit">Update Database</button>
        </form>
        
        <a href="AdminServlet" class="back-link">Cancel / Return to Command</a>
    </div>
</body>
</html>