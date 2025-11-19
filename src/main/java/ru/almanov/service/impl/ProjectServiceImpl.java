package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.ProjectDAO;
import ru.almanov.models.Project;
import ru.almanov.service.interfaces.ProjectService;

import java.util.Optional;

public class ProjectServiceImpl implements ProjectService {

    private ProjectDAO projectDAO;

    public ProjectServiceImpl(ProjectDAO projectDAO) {
        this.projectDAO = projectDAO;
    }

    @Override
    public boolean addProject(String projectName, String projectDescription, int creatorId) {
        return projectDAO.saveProject(projectName, projectDescription, creatorId);
    }
    @Override
    public Optional<Project> getProjectById(int projectId) {
        return projectDAO.getProjectById(projectId);
    }
}
