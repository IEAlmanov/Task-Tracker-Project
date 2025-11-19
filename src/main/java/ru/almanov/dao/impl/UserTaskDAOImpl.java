package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.TaskDAO;
import ru.almanov.dao.interfaces.UserDAO;
import ru.almanov.dao.interfaces.UserTaskDAO;
import ru.almanov.models.Task;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserTaskDAOImpl implements UserTaskDAO {

    Connection connection;
    UserDAO userDAO;
    TaskDAO taskDAO;

    public UserTaskDAOImpl(Connection connection, UserDAO userDAO, TaskDAO taskDAO) {
        this.connection = connection;
        this.userDAO = userDAO;
        this.taskDAO = taskDAO;
    }

    private static final String FIND_USER_TASKS_SQL =
            "SELECT t.id, t.title, t.description, t.status, t.priority, " +
                    "t.project_id, p.name as project_name, t.created_date, t.creator_id " +  // убрал лишнюю кавычку
                    "FROM tasks t " +
                    "INNER JOIN projects p ON t.project_id = p.id " +
                    "WHERE p.id IN (SELECT project_id FROM projects_users WHERE user_id = ?) " +
                    "ORDER BY t.created_date DESC";

    @Override
    public List<Task> getUsersTasks(int userId) {
        List<Task> tasks = new ArrayList<>();
        try (PreparedStatement stmt = connection.prepareStatement(FIND_USER_TASKS_SQL)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Task task = Task.builder()
                        .id(rs.getInt("id"))
                        .title(rs.getString("title"))
                        .description(rs.getString("description"))
                        .priority(rs.getString("priority"))
                        .status(rs.getString("status"))
                        .creatorId(rs.getInt("creator_id"))
                        .projectId(rs.getInt("project_id"))
                        .creatingDate(rs.getString("created_date"))
                        .build();
                tasks.add(task);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }

    @Override
    public List<Task> getActiveTasks(int userId) {
        List<Task> activeTasks = new ArrayList<>();
        for(Task task : getUsersTasks(userId)){
            if(task.getStatus().equals("OPEN")){
                activeTasks.add(task);
            }
        }
        return activeTasks;
    }

    @Override
    public List<Task> getTasksFromUserProjects(int userId) {
        List<Task> tasks = new ArrayList<>();
        for(Task task : getUsersTasks(userId)){
            if(task.getCreatorId() == userId){
                tasks.add(task);
            }
        }
        return tasks;
    }
}
