package ru.almanov.service.interfaces;

import ru.almanov.models.Task;

import java.util.List;

public interface UserTaskService {
    int getCountOfUsersTasks(int userId);

    int activeTaskCount(int userId);

    List<Task> getTasksFromUserProjects(int userId);

    List<Task> getUsersTasks(int userId);
}
