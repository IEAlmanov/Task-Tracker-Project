package ru.almanov.dao.interfaces;

import ru.almanov.models.Task;
import ru.almanov.models.User;

import java.util.List;

public interface UserTaskDAO {
    List<Task> getUsersTasks(int userId);
    List<Task> getActiveTasks(int userId);
    List<Task> getTasksFromUserProjects(int userId);
}
