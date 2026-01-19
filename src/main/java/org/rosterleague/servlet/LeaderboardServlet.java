package org.rosterleague.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.rosterleague.common.GameDetails;
import org.rosterleague.common.LeaderboardEntry;
import org.rosterleague.common.LeagueDetails;
import org.rosterleague.common.Request;
import org.rosterleague.common.TeamDetails;

@WebServlet(name = "leaderboardServlet", value = "/leaderboard")
public class LeaderboardServlet extends HttpServlet {
    @Inject
    Request ejbRequest;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Always fetch all leagues for the buttons
        List<LeagueDetails> allLeagues = ejbRequest.getAllLeagues();
        request.setAttribute("allLeagues", allLeagues);

        String leagueId = request.getParameter("leagueId");
        String teamId = request.getParameter("teamId");

        // Handle league leaderboard request
        if (leagueId != null && !leagueId.isEmpty()) {
            try {
                LeagueDetails league = ejbRequest.getLeague(leagueId);
                List<LeaderboardEntry> leaderboard = ejbRequest.getLeaderboard(leagueId);

                request.setAttribute("league", league);
                request.setAttribute("leaderboard", leaderboard);
            } catch (Exception e) {
                request.setAttribute("error", "League not found: " + leagueId);
            }
        }

        // Handle team games request
        if (teamId != null && !teamId.isEmpty()) {
            try {
                TeamDetails team = ejbRequest.getTeam(teamId);
                List<GameDetails> teamGames = ejbRequest.getGamesOfTeam(teamId);

                request.setAttribute("selectedTeam", team);
                request.setAttribute("teamGames", teamGames);
            } catch (Exception e) {
                request.setAttribute("error", "Team not found: " + teamId);
            }
        }

        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
