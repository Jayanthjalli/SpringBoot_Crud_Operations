package com.doctorapp.controller;

import com.doctorapp.dao.DoctorDAO;
import com.doctorapp.model.Doctor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/doctors")
public class DoctorController {
	private final DoctorDAO doctorDAO;

	public DoctorController(DoctorDAO doctorDAO) {
		this.doctorDAO = doctorDAO;
	}

	@GetMapping("/")
	public String list(Model model) {
		model.addAttribute("doctors", doctorDAO.findAll());
		return "doctor-list";
	}

	@GetMapping("/new")
	public String createForm(Model model) {
		model.addAttribute("doctor", new Doctor());
		model.addAttribute("pageTitle", "Add Doctor");
		return "doctor-form";
	}

	@PostMapping("/save")
	public String save(@ModelAttribute("doctor") Doctor doctor, RedirectAttributes ra) {
		doctorDAO.save(doctor);
		ra.addFlashAttribute("message", "Doctor added successfully.");
		return "redirect:/doctors";
	}

	@GetMapping("/edit/{id}")
	public String editForm(@PathVariable int id, Model model, RedirectAttributes ra) {
		Doctor doctor = doctorDAO.findById(id);
		if (doctor == null) {
			ra.addFlashAttribute("error", "Doctor record not found.");
			return "redirect:/doctors";
		}
		model.addAttribute("doctor", doctor);
		model.addAttribute("pageTitle", "Update Doctor");
		return "doctor-form";
	}

	@PostMapping("/update")
	public String update(@ModelAttribute("doctor") Doctor doctor, RedirectAttributes ra) {
		doctorDAO.update(doctor);
		ra.addFlashAttribute("message", "Doctor updated successfully.");
		return "redirect:/doctors";
	}

	@PostMapping("/delete/{id}")
	public String delete(@PathVariable int id, RedirectAttributes ra) {
		doctorDAO.delete(id);
		ra.addFlashAttribute("message", "Doctor deleted successfully.");
		return "redirect:/doctors";
	}
}
