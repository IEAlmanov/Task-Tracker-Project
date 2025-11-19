package ru.almanov.service.interfaces;


import ru.almanov.models.Project;
import ru.almanov.models.User;

import java.util.List;

public interface UserProjectService {
    int getCountOfUsersProjects(int userId);

    List<Project> getAllUserProjects(int userId);

    List<Project> getAllCreatingByUserProjects(int userId);

    boolean isUserCreatorOfProject(int projectId, int userId);

    List<User> getAllProjectMembers(int projectId);

    boolean addUserInProject(int projectId, String userLogin);

boolean removeUserFromProject(int projectId, String userLogin);
}
