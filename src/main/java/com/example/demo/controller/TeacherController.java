package com.example.demo.controller;

import com.example.demo.model.Teacher;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/teachers")
public class TeacherController {

    private List<Teacher> teachers = new ArrayList<>();
    private int idCounter = 1;

    // SHOW PAGE
    @GetMapping
    public String showTeachers(Model model) {
        model.addAttribute("teachers", teachers);
        model.addAttribute("teacher", new Teacher()); // for ADD
        return "teachers";
    }

    // ADD
    @PostMapping("/add")
    public String addTeacher(@RequestParam String name,
                             @RequestParam String subject) {

        teachers.add(new Teacher(idCounter++, name, subject));
        return "redirect:/teachers";
    }

    // EDIT (LOAD DATA IN FORM)
    @GetMapping("/edit/{id}")
    public String editTeacher(@PathVariable int id, Model model) {
        for (Teacher t : teachers) {
            if (t.getId() == id) {
                model.addAttribute("teacher", t); // fill form
                break;
            }
        }
        model.addAttribute("teachers", teachers);
        return "teachers";
    }

    // UPDATE
    @PostMapping("/update")
    public String updateTeacher(@RequestParam int id,
                                @RequestParam String name,
                                @RequestParam String subject) {

        for (Teacher t : teachers) {
            if (t.getId() == id) {
                t.setName(name);
                t.setSubject(subject);
                break;
            }
        }
        return "redirect:/teachers";
    }

    // DELETE
    @GetMapping("/delete/{id}")
    public String deleteTeacher(@PathVariable int id) {
        teachers.removeIf(t -> t.getId() == id);
        return "redirect:/teachers";
    }
}
