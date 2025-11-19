package ru.almanov.service.interfaces;

import ru.almanov.models.Comment;

import java.util.List;

public interface CommentService {
    List<Comment> getCommentsByTaskId(int taskId);

    boolean addComment(int taskId, int userId, String title, String description);

    boolean updateComment(int commentId, int userId, String title, String description);

    boolean deleteComment(int commentId, int userId);
}
