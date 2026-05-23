<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie Management System</title>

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
    linear-gradient(rgba(0,0,0,0.7),
    rgba(0,0,0,0.8)),
    url("https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=2070");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
    padding:40px;
}

.container{
    width:95%;
    max-width:1300px;
    margin:auto;
}

.main-title{
    text-align:center;
    color:white;
    font-size:65px;
    font-weight:700;
    margin-bottom:15px;
    text-shadow:0px 0px 25px rgba(255,255,255,0.5);
}

.sub-title{
    text-align:center;
    color:#d1d5db;
    margin-bottom:50px;
    font-size:20px;
}

.msg{
    text-align:center;
    background:#ffcc00;
    color:black;
    padding:15px;
    width:60%;
    margin:20px auto;
    border-radius:12px;
    font-size:20px;
    font-weight:600;
    box-shadow:0px 5px 15px rgba(0,0,0,0.3);
}

.grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(350px,1fr));
    gap:30px;
}

.card{
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(15px);
    border:1px solid rgba(255,255,255,0.2);
    border-radius:25px;
    padding:35px;
    box-shadow:0px 10px 30px rgba(0,0,0,0.5);
    transition:0.4s;
}

.card:hover{
    transform:translateY(-12px) scale(1.02);
    box-shadow:0px 15px 35px rgba(0,0,0,0.7);
}

.card h2{
    color:white;
    margin-bottom:30px;
    text-align:center;
    font-size:32px;
}

form{
    display:flex;
    flex-direction:column;
}

input{
    padding:16px;
    margin-bottom:20px;
    border:none;
    border-radius:14px;
    background:rgba(255,255,255,0.15);
    color:white;
    font-size:16px;
    outline:none;
    transition:0.3s;
}

input::placeholder{
    color:#e5e7eb;
}

input:focus{
    background:rgba(255,255,255,0.25);
    box-shadow:0px 0px 12px #38bdf8;
}

button{
    padding:16px;
    border:none;
    border-radius:14px;
    color:white;
    font-size:18px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
    letter-spacing:1px;
}

.save-btn{
    background:linear-gradient(to right,#2563eb,#06b6d4);
}

.save-btn:hover{
    background:linear-gradient(to right,#06b6d4,#2563eb);
    transform:scale(1.03);
}

.fetch-btn{
    background:linear-gradient(to right,#16a34a,#22c55e);
}

.fetch-btn:hover{
    background:linear-gradient(to right,#22c55e,#16a34a);
    transform:scale(1.03);
}

.update-btn{
    background:linear-gradient(to right,#7c3aed,#9333ea);
}

.update-btn:hover{
    background:linear-gradient(to right,#9333ea,#7c3aed);
    transform:scale(1.03);
}

.delete-btn{
    background:linear-gradient(to right,#dc2626,#f43f5e);
}

.delete-btn:hover{
    background:linear-gradient(to right,#f43f5e,#dc2626);
    transform:scale(1.03);
}

.footer{
    text-align:center;
    color:#d1d5db;
    margin-top:50px;
    font-size:18px;
}

@media(max-width:768px){

    .main-title{
        font-size:45px;
    }

    .card{
        padding:25px;
    }

    .card h2{
        font-size:26px;
    }
}

</style>

</head>

<body>

<div class="container">

    <h1 class="main-title">
        🎬 Movie Management System
    </h1>

    <p class="sub-title">
        Manage Movies, Actors & Actress Data Easily
    </p>

    <h2 class="msg">${msg}</h2>

    <div class="grid">

        <!-- INSERT -->

        <div class="card">

            <h2>🎥 Insert Movie</h2>

            <form action="save" method="post">

                <input type="text"
                       name="moviename"
                       placeholder="Enter Movie Name"
                       required>

                <input type="text"
                       name="Actor"
                       placeholder="Enter Actor Name"
                       required>

                <input type="text"
                       name="Actrsis"
                       placeholder="Enter Actress Name"
                       required>

                <button type="submit"
                        class="save-btn">
                    Save Movie
                </button>

            </form>

        </div>

        <!-- FETCH -->

        <div class="card">

            <h2>📂 Fetch Movies</h2>

            <form action="get" method="get">

                <button type="submit"
                        class="fetch-btn">
                    Fetch All Records
                </button>

            </form>

        </div>

        <!-- UPDATE -->

        <div class="card">

            <h2>✏ Update Movie</h2>

            <form action="update" method="post">

                <input type="number"
                       name="id"
                       placeholder="Enter Movie ID"
                       required>

                <input type="text"
                       name="moviename"
                       placeholder="Enter New Movie Name"
                       required>

                <input type="text"
                       name="Actor"
                       placeholder="Enter New Actor Name"
                       required>

                <input type="text"
                       name="Actrsis"
                       placeholder="Enter New Actress Name"
                       required>

                <button type="submit"
                        class="update-btn">
                    Update Movie
                </button>

            </form>

        </div>

        <!-- DELETE -->

        <div class="card">

            <h2>🗑 Delete Movie</h2>

            <form action="remove" method="post">

                <input type="number"
                       name="id"
                       placeholder="Enter Movie ID"
                       required>

                <button type="submit"
                        class="delete-btn">
                    Delete Movie
                </button>

            </form>

        </div>

    </div>

    <div class="footer">
        © 2026 Movie Management System
    </div>

</div>

</body>
</html>