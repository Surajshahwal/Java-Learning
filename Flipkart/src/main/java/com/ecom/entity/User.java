	package com.ecom.entity;
	
	import jakarta.persistence.Entity;
	import jakarta.persistence.GeneratedValue;
	import jakarta.persistence.GenerationType;
	import jakarta.persistence.Id;
	import jakarta.persistence.Table;
	
	@Entity
	@Table(name = "USER_DTLS")
	public class User {
		@Id
		@GeneratedValue(strategy = GenerationType.IDENTITY)
		private int userId;
	
		private String fullName;
	
		private String phno;
	
		private String email;
	
		private String pwd;
	
		private String gender;
	
		private String address;
	
		public User() {
			// TODO Auto-generated constructor stub
		}
	
		public int getUserId() {
			return userId;
		}
	
		public void setUserId(int userId) {
			this.userId = userId;
		}
	
		public String getFullName() {
			return fullName;
		}
	
		public void setFullName(String fullName) {
			this.fullName = fullName;
		}
	
		public String getPhno() {
			return phno;
		}
	
		public void setPhno(String phno) {
			this.phno = phno;
		}
	
		public String getEmail() {
			return email;
		}
	
		public void setEmail(String email) {
			this.email = email;
		}
	
		public String getPwd() {
			return pwd;
		}
	
		public void setPwd(String pwd) {
			this.pwd = pwd;
		}
	
		public String getGender() {
			return gender;
		}
	
		public void setGender(String gender) {
			this.gender = gender;
		}
	
		public String getAddress() {
			return address;
		}
	
		public void setAddress(String address) {
			this.address = address;
		}
	
	}
