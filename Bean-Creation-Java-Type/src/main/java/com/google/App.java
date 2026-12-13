package com.google;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.google.config.EmpConfig;

/**
 * Hello world!
 *
 */
@Configuration
public class App {
	public static void main(String[] args) {
	ApplicationContext context= new AnnotationConfigApplicationContext(EmpConfig.class);
		Employee emp = (Employee) context.getBean("emp");
		String result = emp.toString();
		System.out.println(result);
	}
}
