package com.amazon.constra;

class SuperUser extends Object {
	public SuperUser() {
		System.out.println("Super User Contractuer ...");
	}

}

public class User extends SuperUser {
	String uId;
	String name;
	String mobile;

	public User(String _uId, String _name, String _mobile) {

		this.uId = _uId;
		this(122);
		this.mobile = _mobile;
		this.name = _name;

	}

	public User(int n) {
		System.out.println("User without pramter.......");
	}
}
