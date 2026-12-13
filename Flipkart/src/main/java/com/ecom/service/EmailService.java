package com.ecom.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {
	@Autowired
	private JavaMailSender mailSender;
	public void sendOtpEmail(String toEmail, String otp) {

        SimpleMailMessage message = new SimpleMailMessage();

        message.setTo(toEmail);

        message.setSubject("Flipkart Password Reset OTP");

        message.setText(
            "Dear User,\n\n" +
            "Your OTP for resetting your Flipkart password is: "
            + otp +
            "\n\nThis OTP is valid for 5 minutes.\n\n" +
            "Thank you,\nFlipkart Team"
        );

        mailSender.send(message);

    }
}

