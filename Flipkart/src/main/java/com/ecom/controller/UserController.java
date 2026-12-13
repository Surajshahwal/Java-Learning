
package com.ecom.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecom.entity.User;
import com.ecom.service.EmailService;
import com.ecom.service.OtpService;
import com.ecom.service.UserService;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private OtpService otpService;

    @Autowired
    private EmailService emailService;

    // Open Registration Page
    @GetMapping("/")
    public String registerPage() {
        return "index";
    }

    // User Registration
    @PostMapping("/register")
    public String registerUser(
            @ModelAttribute User user,
            @RequestParam("confirmPwd") String confirmPwd,
            Model model) {

        if (!user.getPwd().equals(confirmPwd)) {
            model.addAttribute("error", "Password does not match!");
            return "index";
        }

        userService.registerUser(user);
        model.addAttribute("msg", "Registration Successful!");

        return "login";
    }

    // Open Login Page
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // Login User
    @PostMapping("/login")
    public String loginUser(
            @RequestParam("emailOrPhone") String emailOrPhone,
            @RequestParam("pwd") String pwd,
            Model model) {

        User user = userService.loginUser(emailOrPhone, pwd);

        if (user != null) {
            model.addAttribute("user", user);
            return "home";
        }

        model.addAttribute("error", "Invalid Email or Password!");
        return "login";
    }

    // Open Forgot Password Page
    @GetMapping("/forgetpwd")
    public String forgetPwdPage() {
        return "forgotpwd";
    }

    // Generate and Send OTP
    @PostMapping("/forgetpwd")
    public String sendOtp(
            @RequestParam("email") String email,
            Model model) {

        User user = userService.findUserByEmail(email);

        if (user == null) {
            model.addAttribute("error", "Email is not registered!");
            return "forgotpwd";
        }

        String otp = otpService.generateOtp(email);

        emailService.sendOtpEmail(email, otp);

        model.addAttribute("email", email);
        model.addAttribute("msg", "OTP sent successfully!");

        return "verifyotp";
    }

    // Verify OTP
    @PostMapping("/verifyotp")
    public String verifyOtp(
            @RequestParam("email") String email,
            @RequestParam("otp") String enteredOtp,
            Model model) {

        boolean isValid = otpService.verifyOtp(email, enteredOtp);

        if (isValid) {
            model.addAttribute("email", email);
            return "resetpassword";
        }

        model.addAttribute("email", email);
        model.addAttribute("error", "Invalid or expired OTP!");

        return "verifyotp";
    }

    // Reset Password
    @PostMapping("/resetpassword")
    public String resetPassword(
            @RequestParam("email") String email,
            @RequestParam("newPwd") String newPwd,
            @RequestParam("confirmPwd") String confirmPwd,
            Model model) {

        if (!newPwd.equals(confirmPwd)) {
            model.addAttribute("email", email);
            model.addAttribute("error", "Passwords do not match!");
            return "resetpassword";
        }

        userService.updatePassword(email, newPwd);

        model.addAttribute("msg",
                "Password reset successfully! Please login.");

        return "login";
    }
}
