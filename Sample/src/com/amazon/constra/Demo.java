package com.amazon.constra;

public class Demo {
	String name;
	String id;

	public void display() {
		System.out.println(id);
	}

	public Demo(String name, String id) {

		this.id = id;
		super();
		display();

		this.name = name;

	}

	public static void main(String[] args) {
		System.out.println("main method start .....");
		Demo d = new Demo("suraj", "435l");
		System.out.println("main method end .....");

	}
}
