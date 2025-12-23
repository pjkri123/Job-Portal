package com.project.JobPortal.service;

import com.project.JobPortal.model.JobPost;
import com.project.JobPortal.repository.JobRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static java.util.Arrays.stream;

@Service
public class JobService {

    @Autowired
    private JobRepository jobRepository;

    public void addJob(JobPost job) {
        jobRepository.save(job);
    }

    public List<JobPost> getAllJobs() {
        return jobRepository.findAll();
    }

    public void deleteJobById(int postId) {
        jobRepository.deleteById(postId);
    }

    public void updateJob(JobPost job) {
        jobRepository.save(job);
    }

    public JobPost findJobById(int postId) {
        Optional<JobPost> job=jobRepository.findById(postId);
        return job.orElse(new JobPost());
    }

    public List<JobPost> findByKeyword(String keyword) {
        List<JobPost> jobs=jobRepository.findAll();
        List<JobPost> updatedJobs=new ArrayList<>();
        for(JobPost job:jobs)
            if(job.getPostProfile().toLowerCase().contains(keyword.toLowerCase()) ||
                    job.getPostDesc().toLowerCase().contains(keyword.toLowerCase()) ||
                    job.getPostTechStack().stream().anyMatch(tech->tech.toLowerCase().contains(keyword.toLowerCase())))
                updatedJobs.add(job);
        return updatedJobs;
    }
}
