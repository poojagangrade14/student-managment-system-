<%@page import="java.sql.*"%>
<%
    String s1=request.getParameter("u1");
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/pooja1?useSSL=false","root","root");
        Statement st=con.createStatement();
        int x=st.executeUpdate("delete from insdemo where RNO='"+s1+"'");
        if(x!=0)
        {
            response.sendRedirect("ShowAll.jsp");
        }
        else
        {
            out.println("invalid RNO...");
        }
        con.close();
    }
    catch(Exception e1)
    {
        out.println(e1);
    }
    %>