<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Healthcare Details</title>

<style>

body{
    font-family:'Segoe UI',sans-serif;

    background-image:url('healthbg.jpg');
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    background-attachment:fixed;

    margin:0;
    padding:40px;
}

.container{
    max-width:900px;
    margin:auto;

    background:rgba(255,255,255,0.9);

    backdrop-filter:blur(5px);

    padding:40px;

    border-radius:20px;

    box-shadow:0 4px 15px rgba(0,0,0,0.3);
}

h1{
    text-align:center;
    color:darkgreen;
    margin-bottom:40px;
}

p{
    font-size:22px;
    margin-bottom:20px;
    color:#111827;
}

b{
    color:darkgreen;
}

.btn{
    display:inline-block;
    margin-top:20px;
    margin-right:10px;

    padding:12px 20px;

    background:darkgreen;
    color:white;

    text-decoration:none;

    border-radius:10px;

    font-weight:bold;
}

.btn:hover{
    background:#166534;
}

</style>

</head>

<body>

<div class="container">

<h1>Healthcare Details</h1>

<p><b>Age:</b> ${age}</p>

<p><b>Blood Type:</b> ${blood}</p>

<p><b>Weight:</b> ${weight}</p>

<p><b>Height:</b> ${height}</p>

<p><b>Allergies:</b> ${allergies}</p>

<p><b>Health Condition:</b> ${condition}</p>

<br>

<a href="healthcare.html" class="btn">
    Back to Healthcare Form
</a>

<a href="viewHealth.jsp" class="btn">
    View All Healthcare Details
</a>

<a href="index.html" class="btn">
    Home
</a>

</div>

</body>
</html>