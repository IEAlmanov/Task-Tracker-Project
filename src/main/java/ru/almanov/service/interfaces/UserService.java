package ru.almanov.service.interfaces;

import ru.almanov.models.User;

import java.util.Optional;

public interface UserService {
    boolean registerUser(String login, String password, String firstName, String lastName);

    boolean deleteUser(String login);

    boolean loginUser(String login, String password);

    boolean isUserPresent(String login);

    String getUserNameByLogin(String login);

    String getLastNameByLogin(String login);

    int getIdByLogin(String login);

    boolean updateUserProfile(int userId, String firstName, String lastName);

    Optional<User> getUserById(int id);

    Optional<User> getUserByLogin(String login);

    boolean updateUserPassword(int userId, String newPassword);

    boolean createAdmin(String login, String firstName, String lastName);
}
