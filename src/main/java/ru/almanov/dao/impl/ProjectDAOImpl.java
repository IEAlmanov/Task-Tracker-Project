package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.ProjectDAO;
import ru.almanov.models.Project;


import java.sql.*;
import java.util.Optional;

public class ProjectDAOImpl implements ProjectDAO {

    Connection connection;

    public ProjectDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String SAVE_PROJECT_SQL = "INSERT INTO projects(name, description, creator_id) VALUES (?,?,?)";
    private static final String SAVE_PROJECT_USER_SQL = "INSERT INTO projects_users (project_id, user_id, user_role) VALUES (?,?,?)";
    private static final String SELECT_PROJECT_BY_ID_SQL = "SELECT * FROM projects WHERE id = ?";

    @Override
    public boolean saveProject(String projectName, String projectDescription, int creatorId) {
        try (PreparedStatement projectStmt = connection.prepareStatement(SAVE_PROJECT_SQL, Statement.RETURN_GENERATED_KEYS);
             PreparedStatement userStmt = connection.prepareStatement(SAVE_PROJECT_USER_SQL)) {

            connection.setAutoCommit(false);

            projectStmt.setString(1, projectName);
            projectStmt.setString(2, projectDescription);
            projectStmt.setInt(3, creatorId);

            int affectedRows = projectStmt.executeUpdate();
            if (affectedRows == 0) {
                connection.rollback();
                return false;
            }

            int projectId;
            try (ResultSet generatedKeys = projectStmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    projectId = generatedKeys.getInt(1);
                } else {
                    connection.rollback();
                    return false;
                }
            }

            userStmt.setInt(1, projectId);
            userStmt.setInt(2, creatorId);
            userStmt.setString(3, "OWNER");
            userStmt.executeUpdate();

            connection.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public Optional<Project> getProjectById(int id) {
        System.out.println("=== Getting project by ID: " + id + " ===");
        try (PreparedStatement statement = connection.prepareStatement(SELECT_PROJECT_BY_ID_SQL)) {
            statement.setInt(1, id);
            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    Project project = Project.builder()
                            .id(rs.getInt("id"))
                            .name(rs.getString("name"))
                            .description(rs.getString("description"))
                            .creatorId(rs.getInt("creator_id"))
                            .creatingDate("" + rs.getDate("created_date"))
                            .build();
                    return Optional.of(project);
                } else {
                    System.out.println("Project not found in DB");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return Optional.empty();
    }
}
