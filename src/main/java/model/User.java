package model;

public class User {
	
	private String name;
	private String email;
	private String code;
	private String mobile;
	private String address;
	private int userid;
	private String password;
	private String preferences;
	private String role;
	
	public User(String name, String email, String code, String mobile, String address, int userid,
			String password, String preferences,String role) {
		super();
		this.name = name;
		this.email = email;
		this.code = code;
		this.mobile = mobile;
		this.address = address;
		this.userid = userid;
		this.password = password;
		this.preferences = preferences;
		this.role = role;
	}
	
	public User() {}
	
	
	
	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getMobile() {
		return mobile;
	}
	public void setMobile(String mobile) {
		this.mobile = mobile;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public int getUserid() {
		return userid;
	}
	public void setUserid(int userid) {
		this.userid = userid;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getPreferences() {
		return preferences;
	}
	public void setPreferences(String preferences) {
		this.preferences = preferences;
	}

	@Override
	public String toString() {
		return "User [name=" + name + ", email=" + email + ", code=" + code + ", mobile=" + mobile + ", address="
				+ address + ", userid=" + userid + ", password=" + password + ", preferences=" + preferences + ", role="
				+ role + "]";
	}
	
	
	
	

}
