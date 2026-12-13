package com.ecom.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.ecom.entity.User;
import com.ecom.repo.UserRepo;

@Service
public class UserService {
	@Autowired
	private UserRepo userRepo;
	@Autowired
	private BCryptPasswordEncoder passwordEncoder;

	// register User
	public void registerUser(User user) {
		String encodepwd = passwordEncoder.encode(user.getPwd());
		user.setPwd(encodepwd);
		userRepo.save(user);

	}

	// login User
	public User loginUser(String emailOrPhno, String pwd) {

		User user;

		if (emailOrPhno.contains("@")) {

			// search by email
			user = userRepo.findByEmail(emailOrPhno);

		} else {
			// search by phone number
			user = userRepo.findByPhno(emailOrPhno);
		}
		
		if (user != null && passwordEncoder.matches(pwd, user.getPwd())) {

			return user;
		}

		return null;

	}

	// find user by email

	public User findUserByEmail(String email) {

		return userRepo.findByEmail(email);
	}

	public void updatePassword(String email, String newPwd) {
		User user = userRepo.findByEmail(email);

		if (user != null) {
			user.setPwd(passwordEncoder.encode(newPwd));
			userRepo.save(user);

		}
	}

}
