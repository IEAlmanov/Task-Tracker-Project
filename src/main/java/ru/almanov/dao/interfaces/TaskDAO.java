package ru.almanov.dao.interfaces;

import ru.almanov.models.Task;

import java.util.List;
import java.util.Optional;

public interface TaskDAO {
    boolean saveTask(String title, String description, String priority, String status, int creatorId, int projectId);
    boolean deleteTask(int id);
    Optional<Task> getTask(int taskId);
    List<Task> getAllProjectTasks(int projectId);
}
