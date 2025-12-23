package com.project.JobPortal.controller;

import com.project.JobPortal.model.JobPost;
import com.project.JobPortal.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class JobController {

    @Autowired
    private JobService jobService;

    @GetMapping({"/","home"})
    public String homePage() {
        return "home";
    }

    @GetMapping("addJob")
    public String addJobs() {
        return "addJob";
    }

    @PostMapping("handleForm")
    public String handleForm(JobPost jobPost) {
        jobService.addJob(jobPost);
        return "success";
    }

    @GetMapping("viewAllJobs")
    public String viewAllJobs(Model model) {
        List<JobPost> jobs=jobService.getAllJobs();
        model.addAttribute("jobPosts",jobs);
        return "viewAllJobs";
    }

    @GetMapping("editJob")
    public String updateJob(@RequestParam("postId") int postId, Model model) {
        JobPost jobPost = jobService.findJobById(postId);
        model.addAttribute("jobPost", jobPost);
        return "updateJob";
    }

    @PostMapping("updateJob")
    public String updateJob(@ModelAttribute JobPost jobPost, Model model) {
        jobService.updateJob(jobPost);
        model.addAttribute("jobPost", jobPost);
        return "success";
    }

    @PostMapping("/deleteJob/{postId}")
    public String deleteJobById(@PathVariable("postId") int postId) {
        jobService.deleteJobById(postId);
        return "redirect:/viewAllJobs";
    }

    @GetMapping("searchJobs")
    public String findByKeyword(@RequestParam("keyword") String keyword, Model model) {
        List<JobPost> jobs=jobService.findByKeyword(keyword);
        model.addAttribute("jobPosts", jobs);
        return "viewAllJobs";
    }
}
