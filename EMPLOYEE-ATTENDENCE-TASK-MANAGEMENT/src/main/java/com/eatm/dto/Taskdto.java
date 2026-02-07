package com.eatm.dto;

import org.springframework.stereotype.Component;

import com.eatm.entity.Employee;
import com.eatm.entity.Status;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class Taskdto {

	private int taskId;
	private String taskname;
	private int duration;
	private Status status;
	private Employee employee;
}
