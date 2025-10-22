<%@page import="java.sql.*"%>
<%
    String s1=request.getParameter("u1");
    String s2=request.getParameter("u2");
     try
     {
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/pooja1?useSSL=false","root","root");
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select *from regis where UNAME='"+s1+"' AND PASSWORD='"+s2+"'");
  
if(rs.next())
{
response.sendRedirect("menudemo2.jsp");

}
else
{
response.sendRedirect("logindemo.jsp");
        out.println("invalid username and password");
}
	con.close();
		
		}
    catch(Exception e)
    {
    out.println(e);
    }
    
  %>
