package com.eatm.dto;

import java.time.LocalDateTime;
import java.util.List;

import org.hibernate.annotations.CreationTimestamp;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

import com.eatm.entity.Attendance;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Component
@Scope(value = "prototype")
public class Attendencedto {

	private int attendenceId;
	private LocalDateTime loginTime;
	private LocalDateTime logoutTime;
	private List<Attendance> attendance;
}
