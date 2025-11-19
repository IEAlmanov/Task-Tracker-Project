package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.TaskDAO;
import ru.almanov.models.Task;
import ru.almanov.service.interfaces.TaskService;

import java.util.List;
import java.util.Optional;

public class TaskServiceImpl implements TaskService {

    private TaskDAO taskDAO;

    public TaskServiceImpl(TaskDAO taskDAO) {
        this.taskDAO = taskDAO;
    }


    @Override
    public List<Task> getAllProjectTasks(int projectId) {
        return taskDAO.getAllProjectTasks(projectId);
    }

    @Override
    public Optional<Task> getTaskById(int taskId) {
        return taskDAO.getTask(taskId);
    }

    @Override
    public boolean deleteTaskById(int taskId) {
        return taskDAO.deleteTask(taskId);
    }

    @Override
    public boolean addTask(String taskName, String taskDescription, int projectId, int userId, String priority, String status) {
        return taskDAO.saveTask(taskName, taskDescription, priority, status, userId, projectId);
    }
}
