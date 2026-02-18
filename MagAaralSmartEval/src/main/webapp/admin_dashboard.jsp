<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            margin: 0; font-family: 'Segoe UI', sans-serif; color: #fff;
            background: linear-gradient(-45deg, #000000, #1b2735, #3a1c71, #090a0f);
            background-size: 400% 400%;
            animation: nebulaFlow 20s ease infinite;
            min-height: 100vh;
        }
        @keyframes nebulaFlow { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }

        .stars { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; pointer-events: none; }
        .stars::after {
            content: " "; position: absolute; top: 2000px; width: 1px; height: 1px; background: transparent;
            box-shadow: 120px 500px #FFF, 500px 200px #FFF, 800px 100px #FFF, 100px 800px #FFF, 300px 500px #FFF, 900px 900px #FFF;
            animation: starScroll 50s linear infinite;
        }
        @keyframes starScroll { from { transform: translateY(0); } to { transform: translateY(-2000px); } }

        .header { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(5px); padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        h2 { margin: 0; color: #a965f1; }
        
        .container { max-width: 1100px; margin: 30px auto; display: grid; grid-template-columns: 1fr 1fr; gap: 20px; padding-bottom: 50px; }
        .full-width { grid-column: span 2; }
        .card { background: rgba(0, 0, 0, 0.5); backdrop-filter: blur(12px); border: 1px solid rgba(82, 39, 255, 0.2); padding: 20px; border-radius: 15px; box-shadow: 0 0 20px rgba(0, 0, 0, 0.5); }
        
        input, select { width: 100%; padding: 10px; margin: 5px 0 15px; border: 1px solid rgba(255,255,255,0.2); background: rgba(255, 255, 255, 0.1); color: white; border-radius: 5px; box-sizing: border-box; }
        select option { background: #1b2735; color: white; }
        button { background: linear-gradient(45deg, #667eea, #764ba2); color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; width: 100%; font-weight: bold; }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid rgba(255,255,255,0.1); }
        th { background-color: rgba(82, 39, 255, 0.2); color: #fff; }
        
        .logout { color: #ff6b6b; text-decoration: none; border: 1px solid #ff6b6b; padding: 5px 15px; border-radius: 4px; }
        .btn-action { text-decoration: none; padding: 5px 10px; border-radius: 4px; font-size: 0.8em; margin-right: 5px; color: white; display: inline-block; }
        .btn-edit { background-color: #f1c40f; color: #333; }
        .btn-delete { background-color: #e74c3c; }

        
        .stats-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin-bottom: 20px; }
        .stat-box { background: rgba(82, 39, 255, 0.1); border: 1px solid rgba(82, 39, 255, 0.4); padding: 15px; text-align: center; border-radius: 10px; }
        .stat-number { font-size: 2em; font-weight: bold; color: #a965f1; }
        .stat-label { color: #ccc; font-size: 0.9em; text-transform: uppercase; }
        
        .search-bar { display: flex; gap: 10px; margin-bottom: 10px; }
        .search-bar input { margin: 0; }
        .search-bar button { width: auto; margin: 0; }
        
        
        .filter-bar { display: flex; gap: 10px; align-items: center; margin-bottom: 10px; background: rgba(255,255,255,0.05); padding: 10px; border-radius: 8px; }
        .filter-bar select { margin: 0; flex-grow: 1; }
    </style>
</head>
<body>
    <div class="stars"></div>
    <div class="stars" style="animation-delay: -25s; opacity: 0.5;"></div>

    <div class="header">
        <div><h2>Command Center</h2><span style="font-size: 0.9em; color: #aaa;">Fleet Admin Panel</span></div>
        <div><span style="margin-right: 15px;">Welcome, Commander</span><a href="login.jsp" class="logout">Logout</a></div>
    </div>

    <div class="container">
        <% if(request.getParameter("msg") != null) { %>
            <div class="full-width card" style="border-color: #2ecc71; color: #2ecc71;"><%= request.getParameter("msg") %></div>
        <% } %>

      
        <div class="full-width">
            <div class="stats-grid">
                <div class="stat-box">
                    <div class="stat-number"><%= request.getAttribute("totalStudents") %></div>
                    <div class="stat-label">Active Cadets</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number"><%= request.getAttribute("totalExams") %></div>
                    <div class="stat-label">Missions Flown</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number"><%= request.getAttribute("avgScore") %></div>
                    <div class="stat-label">Avg. Efficiency</div>
                </div>
            </div>
        </div>

        
        <div class="card">
            <h3>Top 5 student Leaderboard</h3>
            <table>
                <thead><tr><th>Pilot</th><th>High Score</th></tr></thead>
                <tbody>
                    <% List<String[]> leader = (List<String[]>) request.getAttribute("leaderboard");
                       if(leader != null) { for(String[] l : leader) { %>
                    <tr>
                        <td style="color: #f1c40f;">★ <%= l[0] %></td>
                        <td><%= l[1] %></td>
                    </tr>
                    <% }} %>
                </tbody>
            </table>
        </div>

       
        <div class="card">
            <h3>Manage Course</h3>
            <form action="ManageSystemServlet" method="POST">
                <input type="hidden" name="action" value="addSubject">
                <input type="text" name="subjectName" required placeholder="New Subject Name...">
                <button type="submit">Initialize Sector</button>
            </form>
            <br>
            <form action="ManageSystemServlet" method="POST">
                <input type="hidden" name="action" value="addQuestion">
                <a href="#" onclick="alert('Use the full form below to add questions!')" style="color: #aaa; text-decoration: none; font-size: 0.9em;">(Scroll down to add Questions)</a>
            </form>
        </div>

        
        <div class="card full-width">
            <h3>Question Database</h3>
            <div style="background: rgba(255,255,255,0.05); padding: 15px; border-radius: 8px; margin-bottom: 10px;">
                <form action="ManageSystemServlet" method="POST">
                    <input type="hidden" name="action" value="addQuestion">
                    <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 10px;">
                        <select name="subject_id" required>
                            <option value="" disabled selected>Select Sector...</option>
                            <% List<String[]> subs = (List<String[]>) request.getAttribute("subjects");
                               if(subs != null) { for(String[] s : subs) { %>
                                <option value="<%= s[0] %>"><%= s[1] %></option>
                            <% }} %>
                        </select>
                        <input type="text" name="question_text" required placeholder="New Challenge Question..." style="margin:0;">
                    </div>
                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr 1fr 1fr; gap: 5px; margin-top: 5px;">
                        <input type="text" name="option_a" placeholder="A" required style="margin:0;">
                        <input type="text" name="option_b" placeholder="B" required style="margin:0;">
                        <input type="text" name="option_c" placeholder="C" required style="margin:0;">
                        <input type="text" name="option_d" placeholder="D" required style="margin:0;">
                        <select name="correct_answer" style="margin:0;">
                            <option value="A">Ans: A</option><option value="B">Ans: B</option>
                            <option value="C">Ans: C</option><option value="D">Ans: D</option>
                        </select>
                    </div>
                    <button type="submit" style="margin-top: 10px;">Deploy Challenge</button>
                </form>
            </div>

            
            <div class="filter-bar">
                <span style="white-space: nowrap; color: #ccc;">Filter View:</span>
                <form action="AdminServlet" method="GET" style="flex-grow: 1; display: flex; gap: 10px; margin: 0;">
                    <select name="filterSubject" onchange="this.form.submit()">
                        <option value="">All Sectors (Show All)</option>
                        <% 
                        String selectedFilter = (String) request.getAttribute("selectedFilter");
                        if(subs != null) { for(String[] s : subs) { 
                            String isSelected = (selectedFilter != null && selectedFilter.equals(s[0])) ? "selected" : "";
                        %>
                            <option value="<%= s[0] %>" <%= isSelected %>><%= s[1] %></option>
                        <% }} %>
                    </select>
                </form>
            </div>

            <div style="max-height: 300px; overflow-y: auto;">
                <table>
                    <thead><tr><th>ID</th><th>Question</th><th>Sector</th><th>Controls</th></tr></thead>
                    <tbody>
                        <% List<String[]> qs = (List<String[]>) request.getAttribute("questions");
                           if(qs != null && !qs.isEmpty()) { for(String[] q : qs) { %>
                        <tr>
                            <td><%= q[0] %></td><td><%= q[1] %></td><td><%= q[2] %></td>
                            <td>
                                <a href="EditQuestionServlet?id=<%= q[0] %>" class="btn-action btn-edit">Edit</a>
                                <a href="ManageSystemServlet?action=deleteQuestion&id=<%= q[0] %>" class="btn-action btn-delete" onclick="return confirm('Purge?')">Delete</a>
                            </td>
                        </tr>
                        <% }} else { %>
                            <tr><td colspan="4" style="text-align:center; color:#aaa;">No questions found in this sector.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        
        <div class="card full-width">
            <h3>Student Performance Logs</h3>
            
            <form action="AdminServlet" method="GET" class="search-bar">
                <input type="text" name="search" placeholder="Search Pilot Name..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit">Search</button>
                <% if(request.getParameter("search") != null) { %>
                    <a href="AdminServlet" style="align-self: center; color: #ccc; margin-left: 10px;">Clear</a>
                <% } %>
            </form>

            <table>
                <thead>
                    <tr>
                        <th>Pilot Name</th>
                        <th>Sector (Subject)</th>
                        <th>Score</th>
                        <th>Total</th>
                        <th>Date Logged</th>
                    </tr>
                </thead>
                <tbody>
                    <% List<String[]> res = (List<String[]>) request.getAttribute("results");
                       if(res != null && !res.isEmpty()) { for(String[] r : res) { %>
                    <tr>
                        <td><%= r[0] %></td>
                        <td style="color: #a965f1;"><%= r[4] %></td>
                        <td><%= r[1] %></td>
                        <td><%= r[2] %></td>
                        <td><%= r[3] %></td>
                    </tr>
                    <% }} else { %>
                    <tr><td colspan="5" style="text-align:center; color: #aaa;">No records found.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>