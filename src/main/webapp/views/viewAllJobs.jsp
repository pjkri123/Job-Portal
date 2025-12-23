<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link rel="stylesheet" href="style.css">
        <title>Job Portal</title>
    </head>
    <body>
      <%-- Navbar --%>
        <nav class="navbar navbar-expand-lg">
          <div class="container-fluid">
            <a class="navbar-brand" id="nav-title">
              <img src="https://img.icons8.com/?size=100&id=XKEluC8mPaFl&format=png&color=000000" width="30" height="30">Job Portal</a>
              <ul class="nav navbar-nav">
                <li class="nav-item">
                  <a class="nav-link" href="home">Home</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="viewAllJobs">All Jobs</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="#">Contact</a>
                </li>
              </ul>

              <!-- Search Form -->
              <form class="d-flex" action="searchJobs" method="get">
                <input class="form-control me-2" type="search" name="keyword" placeholder="Search jobs..." aria-label="Search">
                <button class="btn btn-outline-warning" type="submit">Search</button>
              </form>
          </div>
        </nav>

      <%-- Functions --%>

        <div class="container mt-5">
            <h2 class="mb-4 text-center font-weight-bold">Job Post List</h2>

            <div class="row row-cols-2">
                <c:forEach var="jobPost" items="${jobPosts}">

                    <div class="col mb-4">
                        <div class="card border-dark bg-dark text-white">
                            <div class="card-body">
                                <h5 class="card-title">${jobPost.postProfile}</h5>
                                <p class="card-text">
                                    <strong>Description:</strong>
                                        ${jobPost.postDesc}</p>
                                <p class="card-text">
                                    <strong>Experience Required:</strong>
                                        ${jobPost.reqExperience}
                                    years
                                </p>
                                <p class="card-text">
                                    <strong>Tech Stack:</strong>
                                <ul>
                                    <c:forEach var="tech" items="${jobPost.postTechStack}">
                                        <li>${tech}</li>
                                    </c:forEach>
                                </ul>
                                </p>
                            </div>
                            <div class="card-footer d-flex justify-content-end gap-2">
                                <form action="editJob" method="get">
                                    <input type="hidden" name="postId" value="${jobPost.postId}" />
                                    <button type="submit" class="btn btn-warning btn-sm">
                                    <i class="bi bi-pencil-square"></i> Edit
                                    </button>
                                </form>

                                <form action="deleteJob/${jobPost.postId}" method="post" onsubmit="return confirm('Are you sure you want to delete this job?');">
                                    <button type="submit" class="btn btn-danger btn-sm">
                                        <i class="bi bi-trash"></i> Delete
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

    </body>
</html>