
package com.ecom.service;

import java.security.SecureRandom;
import java.util.concurrent.ConcurrentHashMap;

import org.springframework.stereotype.Service;

@Service
public class OtpService {

    private final SecureRandom random = new SecureRandom();

    private final ConcurrentHashMap<String, OtpData> otpStorage =
            new ConcurrentHashMap<>();

    // Generate 6-digit OTP
    public String generateOtp(String email) {

        int number = 100000 + random.nextInt(900000);

        String otp = String.valueOf(number);

        long expiryTime = System.currentTimeMillis() + (5 * 60 * 1000);

        otpStorage.put(email, new OtpData(otp, expiryTime));

        return otp;
    }

    // Verify OTP
    public boolean verifyOtp(String email, String enteredOtp) {

        OtpData data = otpStorage.get(email);

        if (data == null) {
            return false;
        }

        // Check OTP expiry
        if (System.currentTimeMillis() > data.expiryTime) {
            otpStorage.remove(email);
            return false;
        }

        // Check OTP
        if (data.otp.equals(enteredOtp)) {
            otpStorage.remove(email);
            return true;
        }

        return false;
    }

    // OTP Data
    private static class OtpData {

        private String otp;
        private long expiryTime;

        public OtpData(String otp, long expiryTime) {
            this.otp = otp;
            this.expiryTime = expiryTime;
        }
    }
}
