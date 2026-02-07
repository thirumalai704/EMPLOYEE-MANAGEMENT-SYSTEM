package com.eatm.entity;

import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
public class Employee {
 
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int employeeeId ;
	private String employeeName ;	
	@Column(unique = true , nullable = false)
	private String email;
	private String password ;
	private long phoneNumber ;
	private double salary;
	private String role ;	
	
	@OneToOne
	private Address address;
	
	@OneToMany
	private List<Attendance> attendance ;	
	
	@OneToMany(mappedBy = "employee" , cascade = CascadeType.ALL)
	private List<Task> task ;
}
