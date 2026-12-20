package util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {

    // Convert normal password into BCrypt hash
    public static String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt(12));
    }

    // Verify entered password with stored hash
    public static boolean checkPassword(String password, String hashedPassword) {
        return BCrypt.checkpw(password, hashedPassword);
    }
}