<%@page language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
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
        <div class="container mt-5 p-5">
            <div class="row">
                <div class="col-md-6">
                    <div class="card home-cards">
                        <div class="card-body mx-auto">
                          <a href="viewAllJobs" class="btn btn-primary">View All Jobs</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card home-cards">
                        <div class="card-body mx-auto">
                          <a href="addJob" class="btn btn-primary">Add Job</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>