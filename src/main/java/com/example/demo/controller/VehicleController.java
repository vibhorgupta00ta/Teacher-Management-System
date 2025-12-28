package com.example.demo.controller;

import com.example.demo.model.Vehicle;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/vehicles")
public class VehicleController {

    private List<Vehicle> vehicles = new ArrayList<>();
    private int idCounter = 1;

    // SHOW PAGE
    @GetMapping
    public String showVehicles(Model model) {
        model.addAttribute("vehicles", vehicles);
        model.addAttribute("vehicle", new Vehicle()); // for add
        return "vehicles";
    }

    // ADD
    @PostMapping("/add")
    public String addVehicle(@RequestParam String number,
                             @RequestParam String owner) {

        Vehicle v = new Vehicle();
        v.setId(idCounter++);
        v.setNumber(number);
        v.setOwner(owner);
        vehicles.add(v);

        return "redirect:/vehicles";
    }

    // DELETE
    @GetMapping("/delete/{id}")
    public String deleteVehicle(@PathVariable int id) {
        vehicles.removeIf(v -> v.getId() == id);
        return "redirect:/vehicles";
    }

    // EDIT (LOAD DATA)
    @GetMapping("/edit/{id}")
    public String editVehicle(@PathVariable int id, Model model) {
        for (Vehicle v : vehicles) {
            if (v.getId() == id) {
                model.addAttribute("vehicle", v);
                break;
            }
        }
        model.addAttribute("vehicles", vehicles);
        return "vehicles";
    }

    // UPDATE
    @PostMapping("/update")
    public String updateVehicle(@RequestParam int id,
                                @RequestParam String number,
                                @RequestParam String owner) {

        for (Vehicle v : vehicles) {
            if (v.getId() == id) {
                v.setNumber(number);
                v.setOwner(owner);
                break;
            }
        }
        return "redirect:/vehicles";
    }
}
