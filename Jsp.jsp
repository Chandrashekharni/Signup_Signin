<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@page import ="java.sql.*"%>
      
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here </title>
</head>
<body>
<%
  String Name=request.getParameter("Name");

  String Email=request.getParameter("Email");
  
  String Password=request.getParameter("Password");
  


  try{
    Class.forName("com.mysql.jdbc.Driver");
     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydata","root","chandan!@#$");

        PreparedStatement ps=con.prepareStatement("insert into login(Name,Email,Password) values(?,?,?)");
         
          ps.setString(1,Name);
          ps.setString(2,Email);
          ps.setString(3,Password);

          ps.executeUpdate();
  }
  catch(Exception e1)
  {
    out.println(e1);
  }
  %>
   
</body>
</html>