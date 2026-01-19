<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>League Leaderboard</title>
    <style>
        body {
            font-family: "Times New Roman", sans-serif;
            max-width: 900px;
            margin: 50px auto;
            padding: 20px;
        }
        h1 {
            color: #555;
            text-align: center;
        }
        h2 {
            color: #555;
            margin-top: 30px;
            text-align: center;
        }
        .league-buttons {
            margin-bottom: 30px;
            text-align: center;
        }
        .league-btn {
            padding: 12px 24px;
            font-size: 14px;
            cursor: pointer;
            margin-right: 10px;
            margin-bottom: 10px;
            border: none;
            border-radius: 5px;
            background-color: #555;
            color: white;
            text-decoration: none;
            display: inline-block;
        }
        .league-btn:hover {
            background-color: #555;
        }
        .league-btn.active {
            background-color: #000000;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px auto;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            background-color: white;
        }
        th {
            background-color: #555;
            color: white;
        }

        .rank { font-weight: bold; text-align: center; width: 50px; }
        .points { font-weight: bold; text-align: center; }
        .games { text-align: center; }
        .score { text-align: center; font-weight: bold; }
        .team-link {
            color: #1976d2;
            text-decoration: none;
            cursor: pointer;
        }
        .team-link:hover {
            text-decoration: underline;
        }
        .error { color: red; font-weight: bold; }
        .info { color: #555; font-style: italic; }
        .back-link {
            margin-top: 20px;
            display: inline-block;
            color: #1976d2;
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .section {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #ddd;
        }

    </style>
</head>
<body>
    <h1>League Leaderboard</h1>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <div class="league-buttons">
        <c:choose>
            <c:when test="${not empty allLeagues}">
                <c:forEach var="l" items="${allLeagues}">
                    <a href="leaderboard?leagueId=${l.id}"
                       class="league-btn ${param.leagueId == l.id ? 'active' : ''}">
                        ${l.name} (${l.sport})
                    </a>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <p class="info">No leagues available. Please initialize data first by visiting the main servlet.</p>
            </c:otherwise>
        </c:choose>
    </div>

    <c:if test="${not empty league and not empty leaderboard}">
        <h2>${league.name} - Leaderboard</h2>
        <table>
            <thead>
                <tr>
                    <th class="rank">Position</th>
                    <th>Team</th>
                    <th class="games">Games Played</th>
                    <th class="points">Points</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="entry" items="${leaderboard}" varStatus="status">
                    <tr>
                        <td class="rank">${status.index + 1}</td>
                        <td>
                            <a href="leaderboard?leagueId=${param.leagueId}&teamId=${entry.teamId}"
                               class="team-link">${entry.teamName}</a>
                        </td>
                        <td class="games">${entry.gamesPlayed}</td>
                        <td class="points">${entry.points}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <c:if test="${not empty selectedTeam and not empty teamGames}">
        <div class="section">
            <h2>${selectedTeam.name} - Games</h2>
            <table>
                <thead>
                    <tr>
                        <th>Home Team</th>
                        <th class="score">Score</th>
                        <th>Away Team</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="game" items="${teamGames}">
                        <tr>
                            <td>${game.homeTeamName}</td>
                            <td class="score">${game.homeScore} - ${game.awayScore}</td>
                            <td>${game.awayTeamName}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <a href="leaderboard?leagueId=${param.leagueId}" class="back-link">← Back to leaderboard</a>
        </div>
    </c:if>

    <c:if test="${empty param.leagueId and empty allLeagues}">
        <p class="info">Visit <a href="/">main page</a> first to initialize the data.</p>
    </c:if>
</body>
</html>
