package com.google;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.google.config.SpringConfig;
import com.google.student.Student;

/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
       ApplicationContext context= new AnnotationConfigApplicationContext(SpringConfig.class);
       Student student = context.getBean(Student.class);
       String result = student.toString();
       System.out.println(result);
       
       
    }
}
