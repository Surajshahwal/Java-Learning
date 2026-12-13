package in.suraj.app;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import in.suraj.Student;

public class Driver {
	public static void main(String[] args) {
		String configPath = "beans.xml";
		ApplicationContext context = new ClassPathXmlApplicationContext(configPath);
		Student student = (Student) context.getBean("student");
		System.out.println(student.getName() + "  , " + student.getPhno());
	}
}
