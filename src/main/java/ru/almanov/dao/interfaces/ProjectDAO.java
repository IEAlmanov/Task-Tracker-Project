package ru.almanov.dao.interfaces;

import ru.almanov.models.Project;

import java.util.List;
import java.util.Optional;

public interface ProjectDAO {
    boolean saveProject(String projectName, String projectDescription, int creatorId);
    Optional<Project> getProjectById(int id);

}
