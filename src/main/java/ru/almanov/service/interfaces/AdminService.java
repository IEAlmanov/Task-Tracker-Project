package ru.almanov.service.interfaces;

import ru.almanov.models.User;

import java.util.List;

public interface AdminService {
    List<User> getAllUsers();

    int countOfUsers();

    int countOfProjects();

    int countOfTasks();
}
