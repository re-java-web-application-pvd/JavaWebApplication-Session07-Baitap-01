package com.re.restaurant.bt1.controller;

import com.re.restaurant.bt1.model.RestaurantProfile;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/restaurant")
public class RestaurantController {

    @GetMapping("/profile")
    public String showProfileForm(Model model) {
        model.addAttribute("restaurantProfile", new RestaurantProfile("Rikkei Food House", "0988888888", true));
        return "restaurant/profile-form";
    }

    @GetMapping("/profile-thymeleaf")
    public String showProfileThymeleaf(Model model) {
        model.addAttribute("restaurantProfile", new RestaurantProfile("Rikkei Food House", "0988888888", true));
        return "thymeleaf/restaurant/profile-form";
    }

    @PostMapping("/update-profile")
    public String updateProfile(@ModelAttribute RestaurantProfile profile, Model model) {
        System.out.println("Ten quan: " + profile.getName());
        System.out.println("So dien thoai: " + profile.getPhone());
        System.out.println("Trang thai mo cua: " + profile.isActive());

        model.addAttribute("profile", profile);
        return "restaurant/profile-success";
    }
}
