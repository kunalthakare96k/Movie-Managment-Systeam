<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Success</title>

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
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:
    linear-gradient(rgba(0,0,0,0.7),
    rgba(0,0,0,0.8)),
    url("https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=2070");
    background-size:cover;
    background-position:center;
    overflow:hidden;
}

/* Glow Effects */

body::before{
    content:'';
    position:absolute;
    width:350px;
    height:350px;
    background:rgba(0,255,170,0.15);
    border-radius:50%;
    top:-100px;
    left:-100px;
    filter:blur(20px);
}

body::after{
    content:'';
    position:absolute;
    width:280px;
    height:280px;
    background:rgba(0,114,255,0.15);
    border-radius:50%;
    bottom:-100px;
    right:-100px;
    filter:blur(20px);
}

/* Main Card */

.container{
    position:relative;
    width:450px;
    padding:50px;
    text-align:center;
    border-radius:30px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:0px 10px 40px rgba(0,0,0,0.45);
    color:white;
    animation:popup 1s ease;
}

/* Animation */

@keyframes popup{

    0%{
        opacity:0;
        transform:scale(0.6);
    }

    100%{
        opacity:1;
        transform:scale(1);
    }
}

/* Success Icon */

.icon{
    width:100px;
    height:100px;
    border-radius:50%;
    background:linear-gradient(to right,#00c853,#69f0ae);
    display:flex;
    justify-content:center;
    align-items:center;
    margin:auto;
    margin-bottom:25px;
    font-size:50px;
    font-weight:bold;
    box-shadow:0px 0px 25px rgba(0,255,150,0.6);
}

/* Heading */

h1{
    font-size:42px;
    margin-bottom:18px;
    letter-spacing:1px;
}

/* Paragraph */

p{
    color:#e5e7eb;
    font-size:18px;
    line-height:1.7;
    margin-bottom:30px;
}

/* Button */

a{
    text-decoration:none;
}

button{
    padding:14px 35px;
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

</style>

</head>

<body>

<div class="container">

    <div class="icon">
        ✔
    </div>

    <h1>Update Success</h1>

    <p>
        Your movie information has been updated successfully in the database.
    </p>

    <a href="HomePage.jsp">

        <button>
            ⬅ Back To Home
        </button>

    </a>

</div>

</body>
</html>