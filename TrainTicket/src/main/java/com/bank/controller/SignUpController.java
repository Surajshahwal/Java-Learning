package com.bank.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class SignUpController {
	@PostMapping("signup")
	@ResponseBody
	public String doSignUp(@RequestParam("firstName") String firstName, @RequestParam("lastName") String lastName,
			@RequestParam("email") String email, @RequestParam("userId") String userId) {

		System.out.println("First name :: " + firstName);
		System.out.println("Last name :: " + lastName);
		System.out.println("Email :: " + email);
		System.out.println("User :: " + userId);

		return "Account has been created";
	}

}
