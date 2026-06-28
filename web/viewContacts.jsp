<%@page import="java.sql.*"%>
<%@page import="com.profile.dao.DBConnection"%>

<!DOCTYPE html>
<html>
<head>

    <title>View All Contact Details</title>

    <style>

        body{
            font-family:'Segoe UI',sans-serif;

            background-image:url('contactpage.png');
            background-size:cover;
            background-position:center;
            background-repeat:no-repeat;
            background-attachment:fixed;

            margin:0;
            padding:40px;
        }

        .container{
            max-width:1100px;
            margin:auto;

            background:rgba(255,255,255,0.9);

            backdrop-filter:blur(5px);

            padding:40px;

            border-radius:20px;

            box-shadow:0 4px 15px rgba(0,0,0,0.3);
        }

        h1{
            text-align:center;
            color:#14b8a6;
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
            background:#14b8a6;
            color:white;
        }

        tr:nth-child(even){
            background:#f8f8f8;
        }

        tr:hover{
            background:#ccfbf1;
        }

        .btn{
            display:inline-block;
            margin-top:20px;
            margin-right:10px;

            padding:12px 20px;

            background:#14b8a6;
            color:white;

            text-decoration:none;

            border-radius:10px;

            font-weight:bold;
        }

        .btn:hover{
            background:#0f766e;
        }

    </style>

</head>

<body>

<div class="container">

<h1>All Contact Details</h1>

<form method="get" action="viewContacts.jsp">

<input type="text"
       name="search"
       placeholder="Search Phone Number"
       value="<%= request.getParameter("search")==null ? "" : request.getParameter("search") %>">

<input type="submit" value="Search">

</form>

<br>

<table>

<tr>

    <th>Phone Number</th>
    <th>Address</th>
    <th>Emergency Contact</th>

</tr>

<%

try{

    Connection conn = DBConnection.getConnection();

    String search = request.getParameter("search");

PreparedStatement ps;

if(search != null && !search.trim().equals("")){

    String sql = "SELECT * FROM contacts WHERE phone LIKE ?";

    ps = conn.prepareStatement(sql);
    ps.setString(1, "%" + search + "%");

}else{

    String sql = "SELECT * FROM contacts";

    ps = conn.prepareStatement(sql);

}

ResultSet rs = ps.executeQuery();

    while(rs.next()){

%>

<tr>

    <td><%= rs.getString("phone") %></td>

    <td><%= rs.getString("address") %></td>

    <td><%= rs.getString("emergency") %></td>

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

<br>

<a href="contact.html" class="btn">
    Back to Contact Form
</a>

<a href="index.html" class="btn">
    Home
</a>

</div>

</body>
</html>