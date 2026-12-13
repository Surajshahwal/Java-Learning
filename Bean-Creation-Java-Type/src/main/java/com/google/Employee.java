package com.google;

import org.springframework.stereotype.Component;

@Component
public class Employee {
	private Integer id;
	private String name;
	private String phno;

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getPhno() {
		return phno;
	}

	public void setPhno(String phno) {
		this.phno = phno;
	}

	@Override
	public String toString() {
		return "Employee [id=" + id + ", name=" + name + ", phno=" + phno + "]";
	}

}
