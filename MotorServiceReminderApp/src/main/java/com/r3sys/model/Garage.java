package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name = "garage_tbl")
@Component
public class Garage {

    @Id
    
    private String contact;

    private String name;
    private String address;
    private String pincode;
    private String latitude;
    private String longitude;
    private String email;
    private String password;
	public String getContact() {
		return contact;
	}
	public void setContact(String contact) {
		this.contact = contact;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getPincode() {
		return pincode;
	}
	public void setPincode(String pincode) {
		this.pincode = pincode;
	}
	public String getLatitude() {
		return latitude;
	}
	public void setLatitude(String latitude) {
		this.latitude = latitude;
	}
	public String getLongitude() {
		return longitude;
	}
	public void setLongitude(String longitude) {
		this.longitude = longitude;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public Garage(String contact, String name, String address, String pincode, String latitude, String longitude,
			String email, String password) {
		super();
		this.contact = contact;
		this.name = name;
		this.address = address;
		this.pincode = pincode;
		this.latitude = latitude;
		this.longitude = longitude;
		this.email = email;
		this.password = password;
	}
	public Garage() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "Garage [contact=" + contact + ", name=" + name + ", address=" + address + ", pincode=" + pincode
				+ ", latitude=" + latitude + ", longitude=" + longitude + ", email=" + email + ", password=" + password
				+ "]";
	}
}