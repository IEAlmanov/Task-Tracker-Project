package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.AdminDAO;
import ru.almanov.models.User;
import ru.almanov.service.interfaces.AdminService;

import java.util.List;

public class AdminServiceImpl implements AdminService {
    final AdminDAO adminDAO;

    public AdminServiceImpl(AdminDAO adminDAO) {
        this.adminDAO = adminDAO;
    }

    @Override
    public List<User> getAllUsers() {
        return adminDAO.getAllUsers();
    }

    @Override
    public int countOfUsers() {
        return getAllUsers().size();
    }

    @Override
    public int countOfProjects() {
        return adminDAO.countOfProjects();
    }

    @Override
    public int countOfTasks() {
        return adminDAO.countOfTasks();
    }
}
