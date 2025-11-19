package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.UserTaskDAO;
import ru.almanov.models.Task;
import ru.almanov.service.interfaces.UserTaskService;

import java.util.List;

public class UserTaskServiceImpl implements UserTaskService {
    UserTaskDAO userTaskDAO;

    public UserTaskServiceImpl(UserTaskDAO userTaskDAO) {
        this.userTaskDAO = userTaskDAO;
    }

    @Override
    public int getCountOfUsersTasks(int userId) {
        return userTaskDAO.getUsersTasks(userId).size();
    }

    @Override
    public int activeTaskCount(int userId) {
        return userTaskDAO.getActiveTasks(userId).size();
    }

    @Override
    public List<Task> getTasksFromUserProjects(int userId) {
        return userTaskDAO.getTasksFromUserProjects(userId);
    }

    @Override
    public List<Task> getUsersTasks(int userId) {
        return userTaskDAO.getUsersTasks(userId);
    }
}
