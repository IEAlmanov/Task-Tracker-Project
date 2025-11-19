package ru.almanov.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordHasherUtil {

    public static String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }

    public static boolean checkPassword(String password, String hashedPassword) {
        try {
            return BCrypt.checkpw(password, hashedPassword);
        } catch (Exception e) {
            System.out.println("Ошибка при проверке пароля: " + e.getMessage());
            return false;
        }
    }
}