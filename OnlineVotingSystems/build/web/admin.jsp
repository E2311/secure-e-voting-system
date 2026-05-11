<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Vote Results</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            min-height: 100vh;
            padding: 30px 20px;
        }
        .container {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 50px;
            border-radius: 24px;
            max-width: 1200px;
            margin: 0 auto;
            box-shadow: 0 40px 100px rgba(0,0,0,0.5);
        }
        h2 {
            color: white;
            text-align: center;
            font-size: 26px;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }
        .stats {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 30px;
        }
        .stat-box {
            flex: 1;
            text-align: center;
            padding: 20px;
            border-radius: 12px;
            transition: transform 0.2s;
        }
        .stat-box:hover { transform: translateY(-3px); }
        .stat-box.blue {
            background: linear-gradient(135deg, #3498db, #2980b9);
        }
        .stat-box.green {
            background: linear-gradient(135deg, #27ae60, #219a52);
        }
        .stat-box.red {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
        }
        .stat-box h3 {
            font-size: 40px;
            color: white;
            margin-bottom: 5px;
        }
        .stat-box p {
            color: rgba(255,255,255,0.8);
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }
        .results-title {
            color: rgba(255,255,255,0.7);
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 0.5px;
            margin-bottom: 15px;
        }
        .candidate-result {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 12px;
            transition: transform 0.2s;
        }
        .candidate-result:hover {
            transform: translateX(5px);
            border-color: rgba(255,255,255,0.2);
        }
        .candidate-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        .candidate-name {
            color: white;
            font-size: 16px;
            font-weight: bold;
        }
        .vote-count {
            color: #3498db;
            font-size: 14px;
            font-weight: bold;
            background: rgba(52,152,219,0.15);
            padding: 4px 12px;
            border-radius: 20px;
        }
        .progress-bar {
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            height: 10px;
            width: 100%;
            overflow: hidden;
        }
        .progress-fill {
            background: linear-gradient(135deg, #3498db, #2980b9);
            border-radius: 10px;
            height: 10px;
            transition: width 1s ease;
        }
        .percent {
            color: rgba(255,255,255,0.4);
            font-size: 12px;
            margin-top: 5px;
            text-align: right;
        }
        .no-votes {
            text-align: center;
            color: rgba(255,255,255,0.3);
            padding: 30px;
            font-size: 15px;
        }
        .divider {
            border: none;
            border-top: 1px solid rgba(255,255,255,0.1);
            margin: 25px 0;
        }
        .home-btn {
            display: block;
            text-align: center;
            padding: 12px;
            background: linear-gradient(135deg, #8e44ad, #7d3c98);
            color: white;
            border-radius: 10px;
            text-decoration: none;
            font-weight: bold;
            font-size: 15px;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .home-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }
        .admin-grid {
            display: grid;
            grid-template-columns: 1.6fr 1fr;
            gap: 40px;
            align-items: start;
        }
        @media (max-width: 1100px) {
            .admin-grid {
                grid-template-columns: 1fr;
            }
            .container { padding: 30px 20px; }
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Live  Panel - Vote Results</h2>

<%
    // Safety Redirection: If the JSP is accessed directly instead of through AdminServlet
    if (request.getAttribute("totalVoters") == null) {
        response.sendRedirect("AdminServlet");
        return;
    }

    int totalVoters = (int) request.getAttribute("totalVoters");
    int votedCount = (int) request.getAttribute("votedCount");
    int notVotedCount = (int) request.getAttribute("notVotedCount");
    Map<String, Integer> results = (Map<String, Integer>) request.getAttribute("results");

    // Leaderboard Logic: Finding the current winner
    String leaderName = "No Votes Yet";
    int leaderVotes = 0;
    if (results != null && !results.isEmpty()) {
        for (Map.Entry<String, Integer> entry : results.entrySet()) {
            if (entry.getValue() > leaderVotes) {
                leaderVotes = entry.getValue();
                leaderName = entry.getKey();
            }
        }
    }
%>

    <!-- Top Header -->
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 20px;">
        <h2 style="margin: 0; text-align: left; font-size: 32px;">
            <i class="fas fa-shield-alt" style="color: #3498db; margin-right: 15px;"></i> Live Dashboard
        </h2>
        <div style="text-align: right;">
            <div style="color: #2ecc71; font-weight: bold; font-size: 14px; margin-bottom: 5px;">
                <i class="fas fa-circle" style="font-size: 8px; margin-right: 8px;"></i> LIVE ELECTION ACTIVE
            </div>
            <div style="color: rgba(255,255,255,0.4); font-size: 12px;">SYSTEM MONITORING v2.0</div>
        </div>
    </div>

    <!-- Stats Row -->
    <div class="stats">
        <div class="stat-box blue">
            <i class="fas fa-users" style="color: rgba(255,255,255,0.4); font-size: 24px; margin-bottom: 10px;"></i>
            <h3><%= totalVoters %></h3>
            <p>TOTAL REGISTERED</p>
        </div>
        <div class="stat-box green">
            <i class="fas fa-check-double" style="color: rgba(255,255,255,0.4); font-size: 24px; margin-bottom: 10px;"></i>
            <h3><%= votedCount %></h3>
            <p>VOTES CAST</p>
        </div>
        <div class="stat-box red">
            <i class="fas fa-hourglass-half" style="color: rgba(255,255,255,0.4); font-size: 24px; margin-bottom: 10px;"></i>
            <h3><%= notVotedCount %></h3>
            <p>PENDING VOTES</p>
        </div>
    </div>

    <!-- Grid Wrapper for Desktop -->
    <div class="admin-grid">
        
        <!-- Left Column: Leader & Chart -->
        <div class="left-col">
            <!-- Leader Card -->
            <div style="background: linear-gradient(135deg, #f1c40f, #f39c12); border-radius: 15px; padding: 25px; margin-bottom: 30px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 10px 20px rgba(243, 156, 18, 0.2);">
                <div>
                    <p style="color: rgba(0,0,0,0.6); font-weight: 800; font-size: 11px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px;">🏆 Current Election Leader</p>
                    <h3 style="color: #2c3e50; font-size: 26px; font-weight: 800;"><%= leaderName %></h3>
                </div>
                <div style="text-align: right;">
                    <p style="color: rgba(0,0,0,0.6); font-size: 12px; font-weight: bold;">VOICE OF THE PEOPLE</p>
                    <h4 style="color: #2c3e50; font-size: 20px; font-weight: 800;"><%= leaderVotes %> Votes</h4>
                </div>
            </div>

            <!-- Chart Container -->
            <% if (results != null && !results.isEmpty()) { %>
            <div style="background: rgba(255,255,255,0.03); padding: 20px; border-radius: 15px; border: 1px solid rgba(255,255,255,0.1); margin-bottom: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.2);">
                <canvas id="voteChart" height="350"></canvas>
            </div>
            <% } %>
        </div>

        <!-- Right Column: Results Overview -->
        <div class="right-col">
            <p class="results-title">🏅 DETAILED CANDIDATE BREAKDOWN:</p>
            <%
                if (results != null && !results.isEmpty()) {
                    for (Map.Entry<String, Integer> entry : results.entrySet()) {
                        int percent = votedCount > 0 ? (entry.getValue() * 100 / votedCount) : 0;
            %>
            <div class="candidate-result">
                <div class="candidate-header">
                    <span class="candidate-name">🏅 <%= entry.getKey() %></span>
                    <span class="vote-count"><%= entry.getValue() %> votes</span>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width:<%= percent %>%"></div>
                </div>
                <div class="percent"><%= percent %>%</div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="no-votes">🗳️ No votes recorded yet!</div>
            <% } %>
        </div>
    </div> <!-- End .admin-grid -->

    <hr class="divider">
    <div style="text-align: center;">
        <a href="index.html" class="home-btn" style="display: inline-block; padding: 15px 40px;">Return to Main Gate</a>
    </div>

<!-- Chart Logic -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    <% if (results != null && !results.isEmpty()) { %>
    const labels = [
        <% for(String key : results.keySet()) { %> "<%= key %>", <% } %>
    ];
    const data = [
        <% for(Integer val : results.values()) { %> <%= val %>, <% } %>
    ];
    
    // Dynamic Colors based on count
    const bgColors = [
        'rgba(52, 152, 219, 0.7)',  // Blue
        'rgba(39, 174, 96, 0.7)',   // Green
        'rgba(155, 89, 182, 0.7)',  // Purple
        'rgba(241, 196, 15, 0.7)',  // Yellow
        'rgba(230, 126, 34, 0.7)',  // Orange
        'rgba(231, 76, 60, 0.7)'    // Red
    ];
    const borderColors = bgColors.map(c => c.replace('0.7', '1'));

    const ctx = document.getElementById('voteChart').getContext('2d');
    new Chart(ctx, {
        type: 'bar', // A bar chart looks very professional for candidate races
        data: {
            labels: labels,
            datasets: [{
                label: 'Total Votes Recorded',
                data: data,
                backgroundColor: bgColors,
                borderColor: borderColors,
                borderWidth: 2,
                borderRadius: 8,
                barPercentage: 0.6
            }]
        },
        options: {
            color: '#fff',
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false },
                tooltip: { 
                    backgroundColor: 'rgba(0,0,0,0.8)',
                    titleFont: { size: 14, family: 'sans-serif' },
                    bodyFont: { size: 16, weight: 'bold' },
                    padding: 15,
                    cornerRadius: 8
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { color: 'rgba(255,255,255,0.6)', stepSize: 1, precision: 0 },
                    grid: { color: 'rgba(255,255,255,0.05)' }
                },
                x: {
                    ticks: { color: 'rgba(255,255,255,0.8)', font: { weight: 'bold' } },
                    grid: { display: false }
                }
            }
        }
    });
    <% } %>
</script>
</div>
</body>
</html>