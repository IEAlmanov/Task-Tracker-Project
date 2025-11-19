package ru.almanov.servlets;

import ru.almanov.models.WorkJournal;
import ru.almanov.service.interfaces.WorkJournalService;

import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/homepage/project/workjournal")
public class WorkJournalServlet extends HttpServlet {
    private WorkJournalService workJournalService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        workJournalService = (WorkJournalService) servletContext.getAttribute("workJournalService");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {

            String projectIdParam = request.getParameter("projectId");

            int projectId = Integer.parseInt(projectIdParam);

            List<WorkJournal> workRecords = workJournalService.getWorkRecordsByProject(projectId);
            request.setAttribute("workRecords", workRecords);
            request.setAttribute("projectId", projectId);

            request.getRequestDispatcher("/jsp/work_journal.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            System.out.println("Invalid project ID format: " + e.getMessage());
            response.sendError(400, "Invalid project ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Server error: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("user_id");

        try {
            String projectIdParam = request.getParameter("projectId");
            String action = request.getParameter("action");
            String hoursParam = request.getParameter("hours");
            String description = request.getParameter("description");
            String recordIdParam = request.getParameter("recordId");

            int projectId = Integer.parseInt(projectIdParam);

            if ("update".equals(action)) {
                int recordId = Integer.parseInt(recordIdParam);
                int hoursCount = Integer.parseInt(hoursParam);
                String resultOfWork = description;

                boolean success = workJournalService.updateWorkRecord(recordId, userId, hoursCount, resultOfWork);

            } else {
                int hoursCount = Integer.parseInt(hoursParam);
                String resultOfWork = description;

                boolean success = workJournalService.addWorkRecord(projectId, userId, hoursCount, resultOfWork);
            }

            response.sendRedirect(request.getContextPath() + "/homepage/project/workjournal?projectId=" + projectId);

        } catch (NumberFormatException e) {
            System.out.println("Invalid number format: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/homepage/projects?error=invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Error processing request");
        }
    }
}
