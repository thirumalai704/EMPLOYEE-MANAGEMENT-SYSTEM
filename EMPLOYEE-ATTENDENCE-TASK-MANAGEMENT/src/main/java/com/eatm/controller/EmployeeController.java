package com.eatm.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.eatm.dto.Addressdto;
import com.eatm.dto.Attendencedto;
import com.eatm.dto.Employeedto;
import com.eatm.dto.Taskdto;
import com.eatm.service.IEmployeeService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class EmployeeController {

//	modelAttribute create object for dto
//	data coming from will be stored into dto object using setter method

	@Autowired
	IEmployeeService employeeService;

	@RequestMapping("/register")
	public String requestMethodName(@ModelAttribute Employeedto employeedto, @ModelAttribute Addressdto addressdto) {
		return employeeService.registerEmployee(employeedto, addressdto);
	}

	@RequestMapping("/login")
	public String loginEmployee(@RequestParam("email") String email, @RequestParam("password") String password) {

		return employeeService.loginEmployee(email, password);
	}

	@RequestMapping("/addDeveloper")
	public String addDeveloper(@ModelAttribute Employeedto employeedto, @ModelAttribute Addressdto addressdto) {
		return employeeService.registerDeveloper(employeedto, addressdto);
	}

	@RequestMapping("/createTask")
	public String createTask(@ModelAttribute Taskdto taskdto) {
		return employeeService.createTask(taskdto);
	}

	@RequestMapping("/assignTask")
	public String assignTask(@ModelAttribute Employeedto employeedto, @ModelAttribute Taskdto taskdto) {
		return employeeService.assignTask(employeedto, taskdto);
	}

	@RequestMapping("/viewAllDeveloper")
	public String getAll(HttpServletRequest request) {
	   
		return  employeeService.getAllEmployeeWithTask();
	}
	
	@RequestMapping("/delete")
	public String deleteDev(@ModelAttribute Employeedto employeedto) {
	   
		return  employeeService.deleteDeveloper(employeedto);
	}
	
	@RequestMapping("/update")
	public String updateDetail(@ModelAttribute Employeedto employeedto)
	{
		return employeeService.updateDetails(employeedto);
	}
	
	@RequestMapping("/statuschange")
	public String setStatus(@ModelAttribute Taskdto taskdto)
	{
		return employeeService.changeTask(taskdto );
	}
	
	@RequestMapping("/logout")
	public String logoutEmp(@ModelAttribute Attendencedto attendencedto)
	{
		return employeeService.logoutEmp(attendencedto);
	}
	
}
