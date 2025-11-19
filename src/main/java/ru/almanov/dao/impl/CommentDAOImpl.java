package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.CommentDAO;
import ru.almanov.models.Comment;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CommentDAOImpl implements CommentDAO {
    private Connection connection;

    public CommentDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String SELECT_ALL_COMMENTS_BY_TASK_ID = "SELECT * FROM comments WHERE task_id=?";
    private static final String SAVE_COMMENT_SQL = "INSERT INTO comments (task_id, creator_id, title, description) VALUES (?, ?, ?, ?)";
    private static final String DELETE_COMMENT_SQL = "DELETE FROM comments WHERE id=? AND creator_id=?";
    private static final String UPDATE_COMMENT_SQL = "UPDATE comments SET title=?, description=? WHERE id=? AND  creator_id=?";

    @Override
    public List<Comment> getCommentsByTaskId(int taskId) {
        List<Comment> comments = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(SELECT_ALL_COMMENTS_BY_TASK_ID)) {
            statement.setInt(1, taskId);
            try (ResultSet rs = statement.executeQuery()) {
                Comment comment;
                while (rs.next()) {
                    comment = Comment.builder()
                            .id(rs.getInt("id"))
                            .title(rs.getString("title"))
                            .description(rs.getString("description"))
                            .taskId(rs.getString("task_id"))
                            .creatorId(rs.getInt("creator_id"))
                            .creatingDate(rs.getString("created_date"))
                            .build();
                    comments.add(comment);
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            return comments;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean addComment(int taskId, int userId, String title, String description) {
        try (PreparedStatement statement = connection.prepareStatement(SAVE_COMMENT_SQL)) {


            statement.setInt(1, taskId);
            statement.setInt(2, userId);
            statement.setString(3, title);
            statement.setString(4, description);
            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateComment(int commentId, int userId, String title, String description) {
        try (PreparedStatement statement = connection.prepareStatement(UPDATE_COMMENT_SQL)) {


            statement.setInt(4, userId);
            statement.setString(1, title);
            statement.setString(2, description);
            statement.setInt(3, commentId);

            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteComment(int commentId, int userId) {
        try (PreparedStatement statement = connection.prepareStatement(DELETE_COMMENT_SQL)) {

            statement.setInt(1, commentId);
            statement.setInt(2, userId);

            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
