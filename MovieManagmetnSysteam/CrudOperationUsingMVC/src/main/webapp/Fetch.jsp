 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="Entity.Movie" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Movies</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

body{
    min-height:100vh;
    background:
    linear-gradient(rgba(0,0,0,0.75),
    rgba(0,0,0,0.85)),
    url("https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=2070");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
    padding:40px;
}

.main-title{
    text-align:center;
    color:white;
    font-size:60px;
    margin-bottom:15px;
    text-shadow:0px 0px 20px rgba(255,255,255,0.5);
}

.sub-title{
    text-align:center;
    color:#d1d5db;
    font-size:20px;
    margin-bottom:50px;
}

.container{
    width:95%;
    margin:auto;

    display:grid;
    grid-template-columns:
    repeat(auto-fit,minmax(350px,1fr));

    gap:30px;
}

.card{
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(15px);
    border:1px solid rgba(255,255,255,0.2);
    border-radius:25px;
    padding:35px;
    color:white;
    transition:0.4s;
    box-shadow:0px 10px 30px rgba(0,0,0,0.5);
}

.card:hover{
    transform:translateY(-10px) scale(1.02);
    box-shadow:0px 15px 35px rgba(0,0,0,0.7);
}

.movie-icon{
    font-size:60px;
    text-align:center;
    margin-bottom:20px;
}

.card h2{
    margin-bottom:18px;
    font-size:24px;
    font-weight:500;
}

.movie-name{
    color:#38bdf8;
}

.actor{
    color:#f472b6;
}

.actress{
    color:#4ade80;
}

.btn-box{
    text-align:center;
    margin-top:50px;
}

a{
    text-decoration:none;
}

button{
    padding:16px 35px;
    border:none;
    border-radius:14px;
    background:linear-gradient(to right,#2563eb,#06b6d4);
    color:white;
    font-size:18px;
    font-weight:600;
    cursor:pointer;
    transition:0.4s;
}

button:hover{
    transform:translateY(-4px);
    box-shadow:0px 10px 25px rgba(0,114,255,0.5);
    background:linear-gradient(to right,#06b6d4,#2563eb);
}

@media(max-width:768px){

    .main-title{
        font-size:42px;
    }

    .card{
        padding:25px;
    }

    .card h2{
        font-size:20px;
    }
}

</style>

</head>

<body>

<h1 class="main-title">
🎬 All Movies
</h1>

<p class="sub-title">
Movie Collection Details
</p>

<div class="container">

<%
List<Movie> movies =
(List<Movie>)request.getAttribute("movies");

for(Movie m : movies){
%>

<div class="card">

    <div class="movie-icon">
        🎥
    </div>

    <h2 class="movie-name">
        🎬 Movie :
        <%= m.getMoviename() %>
    </h2>

    <h2 class="actor">
        ⭐ Actor :
        <%= m.getActor() %>
    </h2>

    <h2 class="actress">
        🎭 Actress :
        <%= m.getActrsis() %>
    </h2>

</div>

<%
}
%>

</div>

<div class="btn-box">

 <%@ page isELIgnored="false" %>

<a href="${pageContext.request.contextPath}/HomePage.jsp">

    <button>
        ⬅ Back To Home
    </button>

</a>

</div>

</body>
</html>