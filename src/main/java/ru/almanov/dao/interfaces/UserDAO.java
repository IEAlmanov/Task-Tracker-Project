package ru.almanov.dao.interfaces;

import ru.almanov.models.User;

import java.util.List;
import java.util.Optional;

public interface UserDAO {
    boolean saveUser(String login, String password, String firstName, String lastName);
    boolean updateUser(String login, String password, String firstName, String lastName);
    boolean isUserPresent(String login);
    Optional<User> getUserByLogin(String login);
    Optional<User> getUserById(int id);
    boolean deleteUserByLogin(String login);
    boolean createAdmin(String login, String firstName, String lastName);

}
