package org.rosterleague.common;

import java.io.Serial;
import java.io.Serializable;

public class LeaderboardEntry implements Serializable {
    @Serial
    private static final long serialVersionUID = 1L;

    private final String teamId;
    private final String teamName;
    private final int gamesPlayed;
    private final int points;

    public LeaderboardEntry(String teamId, String teamName, int gamesPlayed, int points) {
        this.teamId = teamId;
        this.teamName = teamName;
        this.gamesPlayed = gamesPlayed;
        this.points = points;
    }

    public String getTeamId() {
        return teamId;
    }

    public String getTeamName() {
        return teamName;
    }

    public int getGamesPlayed() {
        return gamesPlayed;
    }

    public int getPoints() {
        return points;
    }

    @Override
    public String toString() {
        return teamName + ": " + points + " pts (" + gamesPlayed + " games)";
    }
}
