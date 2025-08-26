package model;

public class Admin {
	
	private String username;
	private String password;
	
	public Admin(String username, String password) {
		super();
		this.username = username;
		this.password = password;
	}
	
	public String getUserName() {
		return username;
	}
	public void setUserName(String username) {
		this.username = username;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
	public boolean isValid() {
        return "admin".equals(username) && "admin123".equals(password);
    }

	@Override
	public String toString() {
		return "LoginUser [userId=" + username + ", password=" + password + "]";
	}

	
}
