package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.CommentDAO;
import ru.almanov.models.Comment;
import ru.almanov.service.interfaces.CommentService;

import java.util.List;

public class CommentServiceImpl implements CommentService {
    private CommentDAO commentDAO;

    public CommentServiceImpl(CommentDAO commentDAO) {
        this.commentDAO = commentDAO;
    }

    @Override
    public List<Comment> getCommentsByTaskId(int taskId) {
        return commentDAO.getCommentsByTaskId(taskId);
    }

    @Override
    public boolean addComment(int taskId, int userId, String title, String description) {
        return commentDAO.addComment(taskId, userId, title, description);
    }

    @Override
    public boolean updateComment(int commentId, int userId, String title, String description) {
        return commentDAO.updateComment(commentId, userId, title, description);
    }

    @Override
    public boolean deleteComment(int commentId, int userId) {
        return commentDAO.deleteComment(commentId, userId);
    }
}
