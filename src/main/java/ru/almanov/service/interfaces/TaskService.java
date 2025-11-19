package ru.almanov.service.interfaces;

import ru.almanov.models.Task;

import java.util.List;
import java.util.Optional;

public interface TaskService {
    List<Task> getAllProjectTasks(int projectId);

    Optional<Task> getTaskById(int taskId);

    boolean deleteTaskById(int taskId);

    boolean addTask(String taskName, String taskDescription, int projectId, int userId, String priority, String status);
}
