package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.ProjectDAO;
import ru.almanov.dao.interfaces.UserDAO;
import ru.almanov.dao.interfaces.UserProjectDAO;
import ru.almanov.models.Project;
import ru.almanov.models.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class UserProjectDAOImpl implements UserProjectDAO {
    Connection connection;
    ProjectDAO projectDAO;
    UserDAO userDAO;

    public UserProjectDAOImpl(Connection connection, UserDAO userDAO, ProjectDAO projectDAO) {
        this.connection = connection;
        this.projectDAO = projectDAO;
        this.userDAO = userDAO;
    }

    private static final String GET_USER_PROJECT_SQL = "SELECT * FROM projects_users WHERE user_id = ?";
    private static final String GET_CREATOR_PROJECT_SQL = "SELECT * FROM projects_users WHERE user_id = ? AND user_role = 'OWNER'";
    private static final String GET_PROJECT_USER_SQL = "SELECT * FROM projects_users WHERE project_id = ?";
    private static final String IS_USER_CREATOR_SQL = "SELECT * FROM projects_users  WHERE user_id=? AND project_id = ? AND user_role = 'OWNER'";
    private static final String ADD_IN_PROJECT_SQL = "INSERT INTO projects_users (project_id, user_id, user_role) VALUES (?,?,?)";
    private static final String REMOVE_USER_FROM_PROJECT_SQL = "DELETE FROM projects_users WHERE project_id=? AND user_id=?";


    @Override
    public List<Project> getAllUserProjects(int userId) {
        List<Project> projects = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(GET_USER_PROJECT_SQL)) {
            statement.setInt(1, userId);
            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    int projectId = rs.getInt("project_id");
                    Optional<Project> projectOpt = projectDAO.getProjectById(projectId);
                    projectOpt.ifPresent(projects::add);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects;
    }

    @Override
    public List<Project> getAllCreatingByUserProjects(int userId) {
        List<Project> projects = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(GET_CREATOR_PROJECT_SQL)) {
            statement.setInt(1, userId);
            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    int projectId = rs.getInt("project_id");
                    Optional<Project> projectOpt = projectDAO.getProjectById(projectId);
                    projectOpt.ifPresent(projects::add);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects;
    }

    @Override
    public List<User> getAllProjectMembers(int projectId) {
        List<User> users = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(GET_PROJECT_USER_SQL)) {
            statement.setInt(1, projectId);
            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    User user = userDAO.getUserById(rs.getInt("user_id")).get(); // ИСПРАВИТЬ на "user_id"
                    users.add(user);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    @Override
    public boolean isUserCreatorOfProject(int userId, int projectId) {
        try (PreparedStatement statement = connection.prepareStatement(IS_USER_CREATOR_SQL)) {
            statement.setInt(1, userId);
            statement.setInt(2, projectId);
            try (ResultSet rs = statement.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean addUserInProject(int projectId, String login) {
        try (PreparedStatement statement = connection.prepareStatement(ADD_IN_PROJECT_SQL)){


            statement.setInt(1, projectId);
            statement.setInt(2, userDAO.getUserByLogin(login).get().getId());
            statement.setString(3, "MEMBER");

            int affectedRows = statement.executeUpdate();

            return affectedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean removeUserFromProject(int projectId, String login) {
        try (PreparedStatement statement = connection.prepareStatement(REMOVE_USER_FROM_PROJECT_SQL)){


            statement.setInt(1, projectId);
            statement.setInt(2, userDAO.getUserByLogin(login).get().getId());


            int affectedRows = statement.executeUpdate();

            return affectedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
