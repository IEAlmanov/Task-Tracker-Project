package ru.almanov.dao.interfaces;

import ru.almanov.models.User;

import java.util.List;

public interface AdminDAO {
    List<User> getAllUsers();
    int countOfProjects();
    int countOfTasks();
}
