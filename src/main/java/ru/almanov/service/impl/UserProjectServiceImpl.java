package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.UserProjectDAO;
import ru.almanov.models.Project;
import ru.almanov.models.User;
import ru.almanov.service.interfaces.UserProjectService;

import java.util.List;

public class UserProjectServiceImpl implements UserProjectService {

    UserProjectDAO userProjectDAO;

    public UserProjectServiceImpl(UserProjectDAO userProjectDAO) {
        this.userProjectDAO = userProjectDAO;
    }

    @Override
    public int getCountOfUsersProjects(int userId) {
        return userProjectDAO.getAllUserProjects(userId).size();
    }

    @Override
    public List<Project> getAllUserProjects(int userId) {
        return userProjectDAO.getAllUserProjects(userId);
    }

    @Override
    public List<Project> getAllCreatingByUserProjects(int userId) {
        return userProjectDAO.getAllCreatingByUserProjects(userId);
    }

    @Override
    public boolean isUserCreatorOfProject(int projectId, int userId) {
        return userProjectDAO.isUserCreatorOfProject(projectId, userId);
    }

    @Override
    public List<User> getAllProjectMembers(int projectId) {
        return userProjectDAO.getAllProjectMembers(projectId);
    }

    @Override
    public boolean addUserInProject(int projectId, String userLogin) {
        return userProjectDAO.addUserInProject(projectId, userLogin);
    }

    @Override
    public boolean removeUserFromProject(int projectId, String userlogin) {
        return userProjectDAO.removeUserFromProject(projectId, userlogin);
    }


}
