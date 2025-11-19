package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.AdminDAO;
import ru.almanov.models.Project;
import ru.almanov.models.Task;
import ru.almanov.models.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AdminDAOImpl implements AdminDAO {
    private Connection connection;

    public AdminDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String GET_ALL_USERS_SQL = "SELECT * FROM users";
    private static final String SELECT_ALL_PROJECTS_SQL = "SELECT * FROM projects";
    private static final String SELECT_ALL_TASKS_SQL = "SELECT * FROM tasks";

    @Override
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(GET_ALL_USERS_SQL);
             ResultSet rs = statement.executeQuery()) {
            User user;
            while (rs.next()) {
                user = User.builder()
                        .id(rs.getInt("id"))
                        .login(rs.getString("login"))
                        .password(rs.getString("password")) // Хеш!
                        .firstName(rs.getString("first_name"))
                        .lastName(rs.getString("last_name"))
                        .role(rs.getString("role"))
                        .build();
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    @Override
    public int countOfProjects() {
        List<Project> projects = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(SELECT_ALL_PROJECTS_SQL);
             ResultSet rs = statement.executeQuery()) {
            Project project;
            while (rs.next()) {
                project = Project.builder()
                        .id(rs.getInt("id"))
                        .name(rs.getString("name"))
                        .description(rs.getString("description"))
                        .creatorId(rs.getInt("creator_id"))
                        .creatingDate("" + rs.getDate("created_date"))
                        .build();
                projects.add(project);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects.size();
    }

    @Override
    public int countOfTasks() {
        List<Task> tasks = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(SELECT_ALL_TASKS_SQL)) {
            try (ResultSet rs = statement.executeQuery()) {
                Task task;
                while (rs.next()) {
                    task = Task.builder()
                            .id(rs.getInt("id"))
                            .title(rs.getString("title"))
                            .description(rs.getString("description"))
                            .priority(rs.getString("priority"))
                            .status(rs.getString("status"))
                            .creatorId(rs.getInt("creator_id"))
                            .projectId(rs.getInt("project_id"))
                            .creatingDate("" + rs.getDate("created_date"))
                            .build();
                    tasks.add(task);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks.size();
    }
}
