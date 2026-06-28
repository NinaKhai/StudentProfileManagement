<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.model.ProfileBean"%>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Profile</title>

    <style>

        body{
            font-family:'Segoe UI',sans-serif;

            background-image:url('background.jpg');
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
            color:darkblue;
            margin-bottom:40px;
        }

        p{
            font-size:22px;
            margin-bottom:20px;
        }

        b{
            color:#1e3a8a;
        }

        .btn{
            display:inline-block;
            margin-top:20px;
            margin-right:10px;

            padding:12px 20px;

            background:#2563eb;
            color:white;

            text-decoration:none;

            border-radius:10px;

            font-weight:bold;
        }

        .btn:hover{
            background:#1e40af;
        }

    </style>

</head>

<body>

<div class="container">

<h1>Student Profile</h1>

<p><b>Name:</b> <%= profile.getFullName() %></p>

<p><b>Student ID:</b> <%= profile.getStudentId() %></p>

<p><b>Programme:</b> <%= profile.getProgramme() %></p>

<p><b>Email:</b> <%= profile.getEmail() %></p>

<p><b>Hobbies:</b> <%= profile.getHobby() %></p>

<p><b>Introduction:</b> <%= profile.getIntro() %></p>

<a href="index.html" class="btn">
    Back to Form
</a>

<a href="viewProfiles.jsp" class="btn">
    View All Profiles
</a>

</div>

</body>
</html>