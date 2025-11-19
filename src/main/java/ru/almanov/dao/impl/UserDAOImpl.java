package ru.almanov.dao.impl;

import ru.almanov.dao.interfaces.UserDAO;
import ru.almanov.models.User;
import ru.almanov.util.PasswordHasherUtil;

import java.sql.*;
import java.util.Optional;

public class UserDAOImpl implements UserDAO {

    private final Connection connection;

    public UserDAOImpl(Connection connection) {
        this.connection = connection;
    }

    private static final String SAVE_SQL = "INSERT INTO users(login, password, first_name, last_name) VALUES (?, ?, ?, ?)";
    private static final String UPDATE_USER_SQL = "UPDATE users SET password = ?, first_name = ?, last_name = ? WHERE login = ?";
    private static final String DELETE_USER_BY_LOGIN_SQL = "DELETE FROM users WHERE login = ?";
    private static final String GET_USER_BY_LOGIN_SQL = "SELECT * FROM users WHERE login = ?";
    private static final String GET_USER_BY_ID_SQL = "SELECT * FROM users WHERE id = ?";
    private static final String CREATE_ADMIN_SQL = "INSERT INTO users(login, password, first_name, last_name, role) VALUES (?, ?, ?, ?, 'ADMIN')";


    @Override
    public boolean saveUser(String login, String password, String firstName, String lastName) {
        try (PreparedStatement statement = connection.prepareStatement(SAVE_SQL, Statement.RETURN_GENERATED_KEYS)) {


            statement.setString(1, login);
            statement.setString(2, PasswordHasherUtil.hashPassword(password));
            statement.setString(3, firstName);
            statement.setString(4, lastName);

            int affectedRows = statement.executeUpdate();

            return affectedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateUser(String login, String password, String firstName, String lastName) {
        try (PreparedStatement statement = connection.prepareStatement(UPDATE_USER_SQL)) {


            statement.setString(1, PasswordHasherUtil.hashPassword(password));
            statement.setString(2, firstName);
            statement.setString(3, lastName);
            statement.setString(4, login);
            statement.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean isUserPresent(String login) {
        try(PreparedStatement statement = connection.prepareStatement(GET_USER_BY_LOGIN_SQL)){
            statement.setString(1, login);
            try (ResultSet rs = statement.executeQuery()) {
                return rs.next();
            }
        }catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteUserByLogin(String login) {
        try (PreparedStatement statement = connection.prepareStatement(DELETE_USER_BY_LOGIN_SQL)) {
            statement.setString(1, login);
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean createAdmin(String login, String firstName, String lastName) {
        try(PreparedStatement statement = connection.prepareStatement(CREATE_ADMIN_SQL)){
            statement.setString(1, login);
            statement.setString(2, PasswordHasherUtil.hashPassword("admin999"));
            statement.setString(3, firstName);
            statement.setString(4, lastName);
            try (ResultSet rs = statement.executeQuery()) {
                return rs.next();
            }
        }catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public Optional<User> getUserByLogin(String login) {
        try (PreparedStatement statement = connection.prepareStatement(GET_USER_BY_LOGIN_SQL)) {
            statement.setString(1, login);

            try (ResultSet rs = statement.executeQuery()) {
                User user;
                if (rs.next()) {
                    user = User.builder()
                            .id(rs.getInt("id"))
                            .login(rs.getString("login"))
                            .password(rs.getString("password"))
                            .firstName(rs.getString("first_name"))
                            .lastName(rs.getString("last_name"))
                            .role(rs.getString("role"))
                            .build();
                    return Optional.of(user);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return Optional.empty();
    }

    @Override
    public Optional<User> getUserById(int userId) {
        try(PreparedStatement statement = connection.prepareStatement(GET_USER_BY_ID_SQL)) {
            statement.setInt(1, userId);

            try (ResultSet rs = statement.executeQuery()) {
                User user;
                if (rs.next()) {
                    user = User.builder()
                            .id(rs.getInt("id"))
                            .login(rs.getString("login"))
                            .password(rs.getString("password")) // Хеш!
                            .firstName(rs.getString("first_name"))
                            .lastName(rs.getString("last_name"))
                            .role(rs.getString("role"))
                            .build();
                    return Optional.of(user);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return Optional.empty();
    }
}