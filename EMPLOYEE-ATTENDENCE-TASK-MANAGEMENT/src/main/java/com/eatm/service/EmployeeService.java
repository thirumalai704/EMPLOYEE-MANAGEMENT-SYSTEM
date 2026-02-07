package com.eatm.service;

import java.time.LocalDateTime;
import java.util.List;

import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.eatm.dao.Addresdao;
import com.eatm.dao.Attendencedao;
import com.eatm.dao.Employeedao;
import com.eatm.dao.Taskdao;
import com.eatm.dto.Addressdto;
import com.eatm.dto.Attendencedto;
import com.eatm.dto.Employeedto;
import com.eatm.dto.Taskdto;
import com.eatm.entity.Address;
import com.eatm.entity.Attendance;
import com.eatm.entity.Employee;
import com.eatm.entity.Status;
import com.eatm.entity.Task;
import com.eatm.util.MyConfig;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Service
public class EmployeeService implements IEmployeeService {

	private final MyConfig myConfig;

	@Autowired
	Employeedao employeedao;

	@Autowired
	ModelMapper modelMapper;

	@Autowired
	Addresdao addresdao;

	@Autowired
	Attendencedto attendencedto;

	@Autowired
	Attendencedao attendencedao;

	@Autowired
	Taskdao taskdao;

	@Autowired
	HttpSession session;

	EmployeeService(MyConfig myConfig) {
		this.myConfig = myConfig;
	}

	@Override
	public String registerEmployee(Employeedto employeedto, Addressdto addressdto) {

		/*
		 * model mapper used to convert one object to another object here we will
		 * convert dto to entity
		 */
		Employee employee = modelMapper.map(employeedto, Employee.class);
		/*
		 * the model mapper will help to reduce this
		 * employee.setEmail(employeedto.getEmail());
		 * employee.setPhoneNumber(employeedto.getPhoneNumber());
		 */
		employee.setRole("manager");
		Address address = modelMapper.map(addressdto, Address.class);
		employee.setAddress(address);
		addresdao.saveAddress(address);
		employeedao.saveEmployee(employee);
		return "success.jsp";
	}

	@Override
	public String loginEmployee(String email, String password) {

		/*
		 * find employee based email and password if present give login assess else
		 * failure message using jsp
		 * 
		 */

		Employee employeeDb = employeedao.findByEmailAndPassword(email, password);
		int empId = employeeDb.getEmployeeeId();
		
		session.setAttribute("empId", empId);

		if (employeeDb != null) {
			// create attendence
			Attendance attendance = modelMapper.map(attendencedto, Attendance.class);
			attendance.setEmployees(employeeDb);
			attendencedao.saveAttendance(attendance);
			session.setAttribute("attendanceId", attendance.getAttendenceId());
			
			if (employeeDb.getRole().equals("manager")) {
				return "manager.jsp";
			} else if (employeeDb.getRole().equals("developer")) {
				return "developer.jsp";
			}

			return "success.jsp";
		} else {
			return "failure.jsp";
		}

	}

	@Override
	public String registerDeveloper(Employeedto employeedto, Addressdto addressdto) {
		Employee employee = modelMapper.map(employeedto, Employee.class);
		employee.setRole("developer");
		Address address = modelMapper.map(addressdto, Address.class);
		employee.setAddress(address);
		addresdao.saveAddress(address);
		employeedao.saveEmployee(employee);
		return "success.jsp";

	}

	@Override
	public String createTask(Taskdto taskdto) {
		Task task = modelMapper.map(taskdto, Task.class);
		task.setStatus(Status.CREATED);
		taskdao.saveTask(task);
		return "success.jsp";
	}

	@Override
	public String assignTask(Employeedto employeedto, Taskdto taskdto) {

		Employee employee = employeedao.findbyEmployeeId(employeedto.getEmployeeeId());

		Task task = taskdao.findbyTaskId(taskdto.getTaskId());
		task.setStatus(Status.ASSIGNED);

		task.setEmployee(employee);

		// update both
		taskdao.updateTask(task);

		return "success.jsp";
	}

	@Autowired
	HttpServletRequest httpServletRequest;

	@Override
	public String getAllEmployeeWithTask() {
		List<Employee> employeeList = employeedao.findByAllEmployee();
		httpServletRequest.setAttribute("employeelist", employeeList);
		return "viewAllDeveloper.jsp";

	}

	@Override
	public String deleteDeveloper(Employeedto employeedto) {
		Employee employee = employeedao.findbyEmployeeId(employeedto.getEmployeeeId());
		employeedao.deleteEmployee(employee);
		return "manager.jsp";
	}

	@Override
	public String updateDetails(Employeedto employeedto) {

		String option = (String) session.getAttribute("option");
		int empId = (Integer) session.getAttribute("empId");

		if (option.equals("employeeName")) {
			Employee employee = employeedao.findbyEmployeeId(empId);
			employee.setEmployeeName(employeedto.getEmployeeName());
			employeedao.updateEmployee(employee);
			return "success.jsp";
		} else if (option.equals("email")) {
			Employee employee = employeedao.findbyEmployeeId(empId);
			employee.setEmail(employeedto.getEmail());
			employeedao.updateEmployee(employee);
			return "success.jsp";
		} else if (option.equals("phoneNumber")) {
			Employee employee = employeedao.findbyEmployeeId(empId);
			employee.setPhoneNumber(employeedto.getPhoneNumber());
			employeedao.updateEmployee(employee);
			return "success.jsp";
		}
		return "failure.jsp";
	}

	@Override
	public String changeTask(Taskdto taskdto) {
		Task task = taskdao.findbyTaskId(taskdto.getTaskId());
		task.setStatus(Status.COMPLETED);
	    taskdao.updateTask(task);
		return "success.jsp";
	}

	@Override
	public String logoutEmp(Attendencedto attendencedto) {
		Attendance attendance = attendencedao.findbyAttendanceId(attendencedto.getAttendenceId());
		attendance.setLogoutTime(LocalDateTime.now());
		attendencedao.saveAttendance(attendance);
		return "login.jsp";
	}

}
