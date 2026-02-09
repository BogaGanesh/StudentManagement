package com.wynara.springmvcdatajpa.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.wynara.springmvcdatajpa.entity.Student;
import com.wynara.springmvcdatajpa.service.StudentService;

@Controller
public class StudentController {

	@Autowired
	private StudentService service;
	
	@GetMapping("/")
	public String home(Model model)
	{
		model.addAttribute("students", service.getAll());
		return "viewstudents";
	}
	
	
	
	@GetMapping("/addstudent")
	public String addstudent(Model model)
	{
		model.addAttribute("add", new Student());
		return "addstudent";
		
	}
	
	@PostMapping("/save")
	public String savestudent(@ModelAttribute Student student)
	{
		
		service.save(student);
		return  "redirect:/";
		
	}

	
	@GetMapping("/edit/{id}")
	public String editstudent(@PathVariable Integer id, Model model)
	{
		
		model.addAttribute("student", service.get(id));
		return "editstudent";
	}
	
	
	
	
	@GetMapping("/delete/{id}")
	public String deletestudent(@PathVariable Integer id)
	{
		service.delete(id);
		return "redirect:/";
	}
	
}
