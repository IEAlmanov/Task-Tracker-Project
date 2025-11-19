package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.WorkJournalDAO;
import ru.almanov.models.WorkJournal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class WorkJournalDAOImpl implements WorkJournalDAO {
    private Connection connection;

    public WorkJournalDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String SELECT_WORK_JOURNAL_BY_PROJECT_ID = "SELECT * FROM work_journal WHERE project_id=?";
    private static final String UPDATE_JOURNAL_SQL = "UPDATE work_journal SET hours_count = ?, result_of_work = ? WHERE id=? AND user_id=?";
    private static final String SAVE_JOURNAL_RECORD_SQL = "INSERT INTO work_journal(project_id, user_id, hours_count, result_of_work) VALUES (?, ?, ?, ?)";

    @Override
    public List<WorkJournal> getWorkRecordsByProject(int projectId) {
        List<WorkJournal> journals = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(SELECT_WORK_JOURNAL_BY_PROJECT_ID)) {
            statement.setInt(1, projectId);
            try (ResultSet rs = statement.executeQuery()) {
                WorkJournal workJournal;
                while (rs.next()) {
                    workJournal = WorkJournal.builder()
                            .id(rs.getInt("id"))
                            .projectId(rs.getInt("project_id"))
                            .userId(rs.getInt("user_id"))
                            .hoursCount(rs.getInt("hours_count"))
                            .resultOfWork(rs.getString("result_of_work"))
                            .workDate("" + rs.getDate("work_date"))
                            .build();
                    journals.add(workJournal);
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            return journals;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

        @Override
    public boolean updateWorkRecord(int recordId, int userId, int hoursCount, String resultOfWork) {
        try (PreparedStatement statement = connection.prepareStatement(UPDATE_JOURNAL_SQL)) {

            statement.setInt(4, userId);
            statement.setInt(1, hoursCount);
            statement.setString(2, resultOfWork);
            statement.setInt(3, recordId);

            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean addWorkRecord(int projectId, int userId, int hoursCount, String resultOfWork) {
        try (PreparedStatement statement = connection.prepareStatement(SAVE_JOURNAL_RECORD_SQL)) {


            statement.setInt(1, projectId);
            statement.setInt(2, userId);
            statement.setInt(3, hoursCount);
            statement.setString(4, resultOfWork);
            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
