package ru.almanov.service.interfaces;

import ru.almanov.models.Project;

import java.util.Optional;

public interface ProjectService {
    boolean addProject(String projectName, String projectDescription, int creatorId);

    Optional<Project> getProjectById(int projectId);
}
