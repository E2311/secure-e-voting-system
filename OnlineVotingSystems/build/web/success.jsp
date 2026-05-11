<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Success - Online Voting System</title>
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
            padding: 60px 40px;
            border-radius: 20px;
            width: 450px;
            box-shadow: 0 25px 45px rgba(0,0,0,0.3);
            text-align: center;
        }
        .success-icon {
            font-size: 80px;
            margin-bottom: 20px;
            animation: bounce 1s ease infinite alternate;
        }
        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-10px); }
        }
        h2 {
            color: #27ae60;
            font-size: 28px;
            margin-bottom: 15px;
            letter-spacing: 1px;
        }
        p {
            color: rgba(255,255,255,0.5);
            font-size: 15px;
            margin-bottom: 10px;
            line-height: 1.6;
        }
        .divider {
            border: none;
            border-top: 1px solid rgba(255,255,255,0.1);
            margin: 25px 0;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border-radius: 10px;
            text-decoration: none;
            font-size: 15px;
            font-weight: bold;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }
        .badge {
            display: inline-block;
            background: rgba(39,174,96,0.2);
            border: 1px solid rgba(39,174,96,0.4);
            color: #27ae60;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 13px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="success-icon"></div>
    <div class="badge"> Vote Recorded</div>
    <h2>Vote Submitted Successfully!</h2>
    <p>Thank you for participating in the election.</p>
    <p>Your vote has been recorded securely in our system.</p>
    <hr class="divider">
    <a href="index.html" class="btn"> Back to Home</a>
</div>
</body>
</html>