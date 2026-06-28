<%@page import="java.sql.*"%>
<%@page import="com.profile.dao.DBConnection"%>

<!DOCTYPE html>
<html>
<head>

<title>View All Healthcare Records</title>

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
    max-width:1200px;
    margin:auto;

    background:rgba(255,255,255,0.9);

    padding:40px;

    border-radius:20px;

    box-shadow:0 4px 15px rgba(0,0,0,0.3);
}

h1{
    text-align:center;
    color:darkgreen;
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
    background:darkgreen;
    color:white;
}

tr:nth-child(even){
    background:#f4f4f4;
}

tr:hover{
    background:#dcfce7;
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

<h1>Healthcare Records</h1>

<form method="get" action="viewHealth.jsp">

<input type="text"
       name="search"
       placeholder="Search Blood Type"
       value="<%= request.getParameter("search")==null ? "" : request.getParameter("search") %>">

<input type="submit" value="Search">

</form>

<br>

<table>

<tr>

<th>Age</th>
<th>Blood Type</th>
<th>Weight</th>
<th>Height</th>
<th>Allergies</th>
<th>Health Condition</th>

</tr>

<%

try{

Connection conn = DBConnection.getConnection();

String search = request.getParameter("search");

PreparedStatement ps;

if(search != null && !search.trim().equals("")){

    String sql = "SELECT * FROM healthcare WHERE blood LIKE ?";

    ps = conn.prepareStatement(sql);
    ps.setString(1, "%" + search + "%");

}else{

    String sql = "SELECT * FROM healthcare";

    ps = conn.prepareStatement(sql);

}

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getString("age") %></td>
<td><%= rs.getString("blood") %></td>
<td><%= rs.getString("weight") %></td>
<td><%= rs.getString("height") %></td>
<td><%= rs.getString("allergies") %></td>
<td><%= rs.getString("condition") %></td>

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

<a href="healthcare.html" class="btn">
Back to Healthcare Form
</a>

<a href="index.html" class="btn">
Home
</a>

</div>

</body>
</html>