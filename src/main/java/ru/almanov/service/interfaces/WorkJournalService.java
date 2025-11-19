package ru.almanov.service.interfaces;

import ru.almanov.models.WorkJournal;

import java.util.List;

public interface WorkJournalService {
    List<WorkJournal> getWorkRecordsByProject(int projectId);

    boolean updateWorkRecord(int recordId, int userId, int hoursCount, String resultOfWork);

    boolean addWorkRecord(int projectId, int userId, int hoursCount, String resultOfWork);

}
