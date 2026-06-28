<%@page import="java.sql.*"%>
<%@page import="com.profile.dao.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
    <title>View All Student Profiles</title>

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
            max-width:1200px;
            margin:auto;

            background:rgba(255,255,255,0.9);
            backdrop-filter:blur(5px);

            padding:40px;

            border-radius:20px;

            box-shadow:0px 4px 15px rgba(0,0,0,0.3);
        }

        h1{
            text-align:center;
            color:darkblue;
            margin-bottom:30px;
        }

        table{
            width:100%;
            border-collapse:collapse;
            background:white;
        }

        th,td{
            border:1px solid #ccc;
            padding:12px;
            text-align:left;
        }

        th{
            background:#1e3a8a;
            color:white;
        }

        tr:nth-child(even){
            background:#f2f2f2;
        }

        tr:hover{
            background:#dbeafe;
        }

        .btn{
            display:inline-block;
            margin-top:25px;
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

<h1>Student Profile List</h1>

<form method="get" action="viewProfiles.jsp">

    <input type="text"
           name="search"
           placeholder="Search Student ID"
           value="<%= request.getParameter("search") == null ? "" : request.getParameter("search") %>">

    <input type="submit" value="Search">

</form>

<br>

<table>

<tr>
    <th>Student ID</th>
    <th>Full Name</th>
    <th>Programme</th>
    <th>Email</th>
    <th>Hobby</th>
    <th>Introduction</th>
</tr>

<%
try{

    Connection conn = DBConnection.getConnection();

    String search = request.getParameter("search");

PreparedStatement ps;

if(search != null && !search.trim().equals("")){

    String sql = "SELECT * FROM profiles WHERE student_id LIKE ?";

    ps = conn.prepareStatement(sql);
    ps.setString(1, "%" + search + "%");

}else{

    String sql = "SELECT * FROM profiles";

    ps = conn.prepareStatement(sql);

}

ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>

    <td><%= rs.getString("student_id") %></td>

    <td><%= rs.getString("full_name") %></td>

    <td><%= rs.getString("programme") %></td>

    <td><%= rs.getString("email") %></td>

    <td><%= rs.getString("hobby") %></td>

    <td><%= rs.getString("intro") %></td>

</tr>

<%

    }

    rs.close();
    ps.close();
    conn.close();

}catch(Exception e){

    out.println(e);

}

%>

</table>

<a href="index.html" class="btn">
    Back to Form
</a>

</div>

</body>
</html>