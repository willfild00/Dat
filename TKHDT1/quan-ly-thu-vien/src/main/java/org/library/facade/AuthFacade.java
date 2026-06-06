package org.library.facade;

import org.library.Dao.UserDAO;
import org.library.model.User;

public class AuthFacade {
    private final UserDAO userDAO = new UserDAO();

    public RegisterResult register(String fullName, String email, String phone,
                                   String password, String confirmPassword) {
        if (fullName == null || fullName.isBlank()
                || email == null || email.isBlank()
                || password == null || password.isBlank()) {
            return RegisterResult.fail("Vui lòng điền đầy đủ các trường bắt buộc.");
        }

        if (!password.equals(confirmPassword)) {
            return RegisterResult.fail("Mật khẩu xác nhận không khớp.");
        }

        if (password.length() < 6) {
            return RegisterResult.fail("Mật khẩu phải có ít nhất 6 ký tự.");
        }

        if (userDAO.emailExists(email.trim())) {
            return RegisterResult.fail("Email này đã được đăng ký.");
        }

        User newUser = new User();
        newUser.setFullName(fullName.trim());
        newUser.setEmail(email.trim());
        newUser.setPassword(password);
        newUser.setPhoneNumber(phone != null ? phone.trim() : "");


        userDAO.save(newUser);
        return RegisterResult.ok("Đăng ký thành công! Vui lòng đăng nhập.");
    }
}
