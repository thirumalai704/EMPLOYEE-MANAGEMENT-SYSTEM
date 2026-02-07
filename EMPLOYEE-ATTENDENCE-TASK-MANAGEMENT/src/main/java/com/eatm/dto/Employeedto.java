package com.eatm.dto;

import java.util.List;

import com.eatm.entity.Address;
import com.eatm.entity.Attendance;
import com.eatm.entity.Task;

import jakarta.persistence.Column;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class Employeedto {

	private int employeeeId;
	private String employeeName;

	private String email;
	private String password;
	private long phoneNumber;
	private double salary;
	private String role;

	private Address address;

	private List<Attendance> attendance;

	private List<Task> task;
}
