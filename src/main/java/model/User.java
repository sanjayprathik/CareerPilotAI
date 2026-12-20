package model;

public class User {

	private int id;
	private String name;
	private String email;
	private String password;
	private String qualification;
	private String skills;
	private String resume;
	
	public User() {
		
	}
	
	public User(String name,String email,String password,String qualification,String skills) {
		this.name=name;
		this.email=email;
		this.password=password;
		this.qualification=qualification;
		this.skills=skills;
	}
	
	public int getId() {
		return id;
	}
	
	public void setId(int id) {
		this.id=id;
	}
	
	
	public String getName() {
		return name;
	}
	
	public void setName(String name) {
		this.name=name;
	}
	
	
	public String getEmail() {
		return email;
	}
	
	public void setEmail(String email) {
		this.email=email;
	}
	
	
	public String getPassword() {
		return password;
	}
	
	public void setPassword(String password) {
		this.password=password;
	}
	
	
	public String getQualification() {
		return qualification;
	}
	
	public void setQualification(String qualification) {
		this.qualification=qualification;
	}
	
	
	public String getSkills() {
		return skills;
	}
	
	public void setSkills(String skills) {
		this.skills=skills;
	}
	
	
	
	public String getResume() {
	    return resume;
	}

	public void setResume(String resume) {
	    this.resume = resume;
	}
}
