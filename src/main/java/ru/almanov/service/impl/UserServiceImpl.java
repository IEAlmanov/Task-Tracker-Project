package ru.almanov.service.impl;

import ru.almanov.dao.interfaces.UserDAO;
import ru.almanov.models.User;
import ru.almanov.service.interfaces.UserService;
import ru.almanov.util.PasswordHasherUtil;

import java.util.Optional;

public class UserServiceImpl implements UserService {

    private final UserDAO userDAO;

    public UserServiceImpl(UserDAO userDAO){
        this.userDAO = userDAO;
    }

    public boolean registerUser(String login, String password, String firstName, String lastName) {
        if(userDAO.isUserPresent(login)){
            System.out.println("Пользователь уже зарегестрирован!");
            return false;
        }else{
            userDAO.saveUser(login, password, firstName, lastName);
            System.out.println("Пользователь зарегестрирован!");
            return true;
        }
    }

    @Override
    public boolean deleteUser(String login) {
        return userDAO.deleteUserByLogin(login);
    }

    public boolean loginUser(String login, String password) {
        return userDAO.isUserPresent(login) && PasswordHasherUtil.checkPassword(password, userDAO.getUserByLogin(login).get().getPassword());
    }

    public boolean isUserPresent(String login) {
        return userDAO.isUserPresent(login);
    }

    @Override
    public String getUserNameByLogin(String login) {
        String userName;
        if(userDAO.isUserPresent(login)){
            userName = userDAO.getUserByLogin(login).get().getFirstName();
            return userName;
        }else{return "";}
    }

    @Override
    public String getLastNameByLogin(String login) {
        String lastName;
        if(userDAO.isUserPresent(login)){
            lastName = userDAO.getUserByLogin(login).get().getLastName();
            return lastName;
        }else{return "";}
    }

    @Override
    public int getIdByLogin(String login) {
        int id;
        if(userDAO.isUserPresent(login)){
            id = userDAO.getUserByLogin(login).get().getId();
            return id;
        }
        return 0;
    }

    @Override
    public boolean updateUserProfile(int userId, String firstName, String lastName) {
        if(getUserById(userId).isPresent()){
            User user = getUserById(userId).get();
            userDAO.updateUser(user.getLogin(), user.getPassword(), firstName, lastName);
            return true;
        }
        return false;
    }

    @Override
    public Optional<User> getUserById(int id) {
        if(userDAO.getUserById(id).isPresent()){
            return Optional.of(userDAO.getUserById(id).get());
        }else {return Optional.empty();}
    }

    @Override
    public Optional<User> getUserByLogin(String login) {
        return userDAO.getUserByLogin(login);
    }

    @Override
    public boolean updateUserPassword(int userId, String newPassword) {
        if(getUserById(userId).isPresent()){
            User user = getUserById(userId).get();
            userDAO.updateUser(user.getLogin(), newPassword, user.getFirstName(), user.getLastName());
            return true;
        }
        return false;
    }

    @Override
    public boolean createAdmin(String login, String firstName, String lastName) {
        return userDAO.createAdmin(login, firstName, lastName);
    }


}
