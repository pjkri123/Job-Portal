<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
        <link rel="stylesheet" href="style.css">
        <title>Post Job</title>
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
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card addJob-card">
                        <div class="card-body">
                            <h2 class="mb-3 text-center fs-3 font-weight-bold">Post a
                                new Job</h2>
                            <form action="updateJob" method="post">
                                <div class="mb-1">
                                    <label for="postId" class="form-label">Post ID</label>
                                    <input type="text" class="form-control" id="postId"
                                           name="postId" value="${jobPost.postId}" readonly>
                                </div>

                                <div class="mb-1">
                                    <label for="postProfile" class="form-label">Post Profile</label>
                                    <input type="text" class="form-control" id="postProfile" name="postProfile" value="${jobPost.postProfile}" required>
                                </div>


                                <div class="mb-1">
                                    <label for="postDesc" class="form-label">Post Description</label>
                                    <textarea class="form-control" id="postDesc" name="postDesc" rows="2" required>${jobPost.postDesc}</textarea>
                                </div>


                                <div class="mb-1">
                                    <label for="reqExperience" class="form-label">Required
                                        Experience</label>
                                    <input type="number" class="form-control" id="reqExperience" name="reqExperience" value="${jobPost.reqExperience}" required>
                                </div>


                                <div class="mb-2">
                                    <label for="postTechStack" class="form-label">Tech Stack</label>
                                    <select class="form-select" id="postTechStack" name="postTechStack" multiple required>
                                        <option value="Java">Java</option>
                                        <option value="JavaScript">JavaScript</option>
                                        <option value="C">C</option>
                                        <option value="C++">C++</option>
                                        <option value="Swift">Swift</option>
                                        <option value="TypeScript">TypeScript</option>
                                        <option value="Go">Go</option>
                                        <option value="Kotlin">Kotlin</option>
                                        <option value="Rust">Rust</option>
                                        <option value="PHP">PHP</option>
                                        <option value="HTML5">HTML5</option>
                                        <option value="CSS3">CSS3</option>
                                        <option value="GraphQL">GraphQL</option>
                                        <option value="Raspberry Pi">Raspberry Pi</option>
                                        <option value="Arduino">Arduino</option>
                                        <option value="IoT (Internet of Things)">IoT (Internet of Things)</option>
                                        <option value="Apache Kafka">Apache Kafka</option>
                                        <option value="Elasticsearch">Elasticsearch</option>
                                        <option value="Unity">Unity</option>
                                        <option value="Game Development">Game Development</option>
                                        <option value="Vue.js">Vue.js</option>
                                        <option value="Angular">Angular</option>
                                        <option value="React.js">React.js</option>
                                        <option value="Flutter">Flutter</option>
                                        <option value="Node.js">Node.js</option>
                                        <option value="Express.js">Express.js</option>
                                        <option value="Django">Django</option>
                                        <option value="Flask">Flask</option>
                                        <option value="Ruby on Rails">Ruby on Rails</option>
                                        <option value="Laravel">Laravel</option>
                                        <option value="TensorFlow">TensorFlow</option>
                                        <option value="PyTorch">PyTorch</option>
                                        <option value="Kubernetes">Kubernetes</option>
                                        <option value="Docker">Docker</option>
                                        <option value="Jenkins">Jenkins</option>
                                        <option value="AWS (Amazon Web Services)">AWS (Amazon Web Services)</option>
                                        <option value="Azure">Azure</option>
                                        <option value="Google Cloud">Google Cloud</option>
                                        <option value="DevOps">DevOps</option>
                                        <option value="Blockchain">Blockchain</option>
                                        <option value="Machine Learning">Machine Learning</option>
                                        <option value="Artificial Intelligence">Artificial Intelligence</option>
                                        <option value="Cybersecurity">Cybersecurity</option>
                                        <option value="CISSP (Certified Information Systems Security Professional)">CISSP (Certified Information Systems Security Professional)</option>
                                        <option value="CompTIA Security+">CompTIA Security+</option>
                                        <option value="Certified Ethical Hacker (CEH)">Certified Ethical Hacker (CEH)</option>
                                        <option value="Scrum">Scrum</option>
                                        <option value="Agile">Agile</option>
                                        <option value="Kanban">Kanban</option>
                                        <option value="Python">Python</option>
                                        <option value="React Native">React Native</option>
                                        <option value="Data Analysis">Data Analysis</option>
                                        <option value="Networking">Networking</option>
                                        <option value="Cisco">Cisco</option>
                                        <option value="Routing">Routing</option>
                                        <option value="Switching">Switching</option>
                                        <option value="iOS Development">iOS Development</option>
                                        <option value="Android Development">Android Development</option>
                                        <option value="Mobile App">Mobile App</option>
                                    </select>
                                </div>

                                <button type="submit" class="btn btn-primary">Post</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>