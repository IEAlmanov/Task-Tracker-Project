package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.TaskDAO;
import ru.almanov.models.Task;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class TaskDAOImpl implements TaskDAO {

    private final Connection connection;

    public TaskDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String SAVE_TASK_SQL = "INSERT INTO tasks (title, description, priority, status, creator_id, project_id) VALUES (?, ?, ?, ?, ?, ?)";
    private static final String DELETE_TASK_SQL = "DELETE FROM tasks WHERE id = ?";
    private static final String SELECT_TASK_SQL = "SELECT * FROM tasks WHERE id = ?";
    private static final String SELECT_ALL_PROJECT_TASKS_SQL = "SELECT * FROM tasks WHERE project_id = ?";
    @Override
    public boolean saveTask(String title, String description, String priority, String status, int creatorId, int projectId) {
        try (PreparedStatement ps = connection.prepareStatement(SAVE_TASK_SQL);) {
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, priority);
            ps.setString(4, status);
            ps.setInt(5, creatorId);
            ps.setInt(6, projectId);

            int affectedRows = ps.executeUpdate();

            return affectedRows > 0;
        }catch (SQLException e){
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteTask(int id) {
        try (PreparedStatement statement = connection.prepareStatement(DELETE_TASK_SQL)) {
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public Optional<Task> getTask(int id) {
        try (PreparedStatement statement = connection.prepareStatement(SELECT_TASK_SQL)) {
            statement.setInt(1, id);

            try (ResultSet rs = statement.executeQuery()) {
                Task task;
                if (rs.next()) {
                    task = Task.builder()
                            .id(rs.getInt("id"))
                            .title(rs.getString("title"))
                            .description(rs.getString("description")) // Хеш!
                            .priority(rs.getString("priority"))
                            .status(rs.getString("status"))
                            .creatorId(rs.getInt("creator_id"))
                            .projectId(rs.getInt("project_id"))
                        .creatingDate(("" + rs.getDate("created_date")))
                            .build();
                    return Optional.of(task);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return Optional.empty();
    }

    @Override
    public List<Task> getAllProjectTasks(int projectId) {
        List<Task> tasks = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(SELECT_ALL_PROJECT_TASKS_SQL)) {
            statement.setInt(1, projectId);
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
        return tasks;
    }
}
