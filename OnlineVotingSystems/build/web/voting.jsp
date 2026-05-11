<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Vote - Online Voting System</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 40px;
            border-radius: 20px;
            width: 480px;
            box-shadow: 0 25px 45px rgba(0,0,0,0.3);
        }
        h2 {
            color: white;
            text-align: center;
            font-size: 24px;
            margin-bottom: 8px;
            letter-spacing: 1px;
        }
        .welcome {
            text-align: center;
            color: #27ae60;
            font-size: 16px;
            margin-bottom: 25px;
            padding: 10px;
            background: rgba(39,174,96,0.1);
            border-radius: 8px;
            border: 1px solid rgba(39,174,96,0.3);
        }
        .error {
            background: rgba(231,76,60,0.2);
            border: 1px solid #e74c3c;
            color: #e74c3c;
            padding: 10px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .select-label {
            color: rgba(255,255,255,0.7);
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 0.5px;
            margin-bottom: 15px;
            display: block;
        }
        .candidate {
            display: flex;
            align-items: center;
            padding: 16px 20px;
            margin: 10px 0;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .candidate:hover {
            background: rgba(52,152,219,0.15);
            border-color: #3498db;
            transform: translateX(5px);
        }
        .candidate input[type="radio"] {
            width: 18px;
            height: 18px;
            margin-right: 15px;
            cursor: pointer;
            accent-color: #3498db;
        }
        .candidate input[type="radio"]:checked + .candidate-info {
            color: #3498db;
        }
        .candidate-info {
            color: white;
            font-size: 16px;
            font-weight: bold;
        }
        .candidate-sub {
            color: rgba(255,255,255,0.4);
            font-size: 12px;
            margin-top: 3px;
        }
        .candidate:has(input:checked) {
            background: rgba(52,152,219,0.15);
            border-color: #3498db;
        }
        .btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            letter-spacing: 0.5px;
            margin-top: 20px;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
<div class="container">
    <h2>🗳️ Cast Your Vote</h2>

    <% String userName = (String) session.getAttribute("userName"); %>
    <% String userId = (String) session.getAttribute("userId"); %>

    <div class="welcome">
         Welcome, <%= userName %>! Your vote matters.
    </div>

    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
        <div class="error"> <%= error %></div>
    <% } %>

    <form action="VoteServlet" method="post">
        <input type="hidden" name="userId" value="<%= userId %>"/>

        <label class="select-label"> SELECT YOUR CANDIDATE:</label>

        <label class="candidate">
            <input type="radio" name="candidate" value="Candidate A" required/>
            <div>
                <div class="candidate-info"> Candidate A</div>
                <div class="candidate-sub">Party A</div>
            </div>
        </label>

        <label class="candidate">
            <input type="radio" name="candidate" value="Candidate B"/>
            <div>
                <div class="candidate-info"> Candidate B</div>
                <div class="candidate-sub">Party B</div>
            </div>
        </label>

        <label class="candidate">
            <input type="radio" name="candidate" value="Candidate C"/>
            <div>
                <div class="candidate-info"> Candidate C</div>
                <div class="candidate-sub">Party C</div>
            </div>
        </label>

        <button type="submit" class="btn"> Submit Vote</button>
    </form>
</div>
</body>
</html>