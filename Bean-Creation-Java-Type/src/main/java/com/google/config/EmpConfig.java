package com.google.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

import com.google.Employee;

@Configuration
@ComponentScan(basePackages = "com.google")
public class EmpConfig {
	@Bean("emp")
	public Employee emp() {

		Employee e = new Employee();
		e.setId(110);
		e.setName("raju");
		e.setPhno("9325648489");
		return e;

	}

}
