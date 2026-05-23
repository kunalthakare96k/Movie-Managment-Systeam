 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success Message</title>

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
    url("https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?q=80&w=2070");
    background-size:cover;
    background-position:center;
    overflow:hidden;
}

/* Animated Glow */

body::before{
    content:'';
    position:absolute;
    width:400px;
    height:400px;
    background:rgba(0,255,170,0.12);
    border-radius:50%;
    top:-120px;
    left:-120px;
    filter:blur(20px);
}

body::after{
    content:'';
    position:absolute;
    width:300px;
    height:300px;
    background:rgba(0,114,255,0.15);
    border-radius:50%;
    bottom:-100px;
    right:-100px;
    filter:blur(20px);
}

/* Success Card */

.success-card{
    position:relative;
    width:450px;
    padding:50px;
    text-align:center;
    border-radius:30px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:0 10px 40px rgba(0,0,0,0.45);
    color:white;
    animation:popup 1s ease;
}

/* Popup Animation */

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

/* Icon */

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
    box-shadow:0 0 25px rgba(0,255,150,0.6);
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
    display:inline-block;
    padding:14px 35px;
    border-radius:14px;
    text-decoration:none;
    background:linear-gradient(to right,#00c6ff,#0072ff);
    color:white;
    font-size:18px;
    font-weight:600;
    transition:0.4s;
}

a:hover{
    transform:translateY(-4px);
    box-shadow:0 10px 25px rgba(0,114,255,0.5);
    background:linear-gradient(to right,#0072ff,#00c6ff);
}

</style>

</head>

<body>

<div class="success-card">

    <div class="icon">
        ✔
    </div>

    <h1>Movie Saved</h1>

    <p>
        Your movie details have been successfully stored in the database.
        You can now manage, update, fetch or delete records anytime.
    </p>

   <a href="HomePage.jsp">
        Go Back
    </a>

</div>

</body>
</html>