package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.WorkJournalDAO;
import ru.almanov.models.WorkJournal;
import ru.almanov.service.interfaces.WorkJournalService;

import java.util.List;

public class WorkJournalServiceImpl implements WorkJournalService {
    private WorkJournalDAO workJournalDAO;

    public WorkJournalServiceImpl(WorkJournalDAO workJournalDAO) {
        this.workJournalDAO = workJournalDAO;
    }

    @Override
    public List<WorkJournal> getWorkRecordsByProject(int projectId) {
        return workJournalDAO.getWorkRecordsByProject(projectId);
    }

    @Override
    public boolean updateWorkRecord(int recordId, int userId, int hoursCount, String resultOfWork) {
        return workJournalDAO.updateWorkRecord(recordId, userId, hoursCount, resultOfWork);
    }

    @Override
    public boolean addWorkRecord(int projectId, int userId, int hoursCount, String resultOfWork) {
        return workJournalDAO.addWorkRecord(projectId, userId, hoursCount, resultOfWork);
    }
}
