package ru.almanov.dao.interfaces;

import ru.almanov.models.Project;
import ru.almanov.models.User;

import java.util.List;

public interface UserProjectDAO {
    List<Project> getAllUserProjects(int userId);
    List<Project> getAllCreatingByUserProjects(int userId);
    List<User> getAllProjectMembers(int projectId);
    boolean isUserCreatorOfProject(int projectId, int userId);
    boolean addUserInProject(int projectId, String login);
    boolean removeUserFromProject(int projectId, String login);
}
