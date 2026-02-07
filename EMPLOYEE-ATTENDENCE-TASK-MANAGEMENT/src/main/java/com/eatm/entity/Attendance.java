package com.eatm.entity;

import java.time.LocalDateTime;
import java.util.List;

import org.hibernate.annotations.CreationTimestamp;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
public class Attendance {
 
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int attendenceId;
	
	@CreationTimestamp   // when we create attendance object -- date automatically updated 
	private LocalDateTime loginTime ;
	
	private LocalDateTime logoutTime;  // we set explicitly
	
	@ManyToOne
	private Employee employees;

}
