<%@page import="java.sql.*" %>
<html>
<body>
   <%@include file="menudemo2.jsp"%>  
<div id="mydata">
<center>

<%
    String s1 = request.getParameter("u1");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pooja1?useSSL=false", "root", "root");

    
        Statement st = con.createStatement();
       
        ResultSet rs = st.executeQuery("SELECT * FROM insdemo WHERE RNO = '"+s1+"'");

        if (rs.next()) {
%>
            <form action="updatedemo2.jsp">
            <table cellpadding="12">
                <tr>
                    <td>RNO</td>
                    <td><input type="text" value="<%=rs.getString(1)%>" name="n1"></td>
                </tr>
                <tr>
                    <td>name</td>
                    <td><input type="text" value="<%=rs.getString(2)%>" name="n2"></td>
                </tr>
                <tr>
                    <td>PHY</td>
                    <td><input type="text" value="<%=rs.getString(3)%>" name="n3"></td>
                </tr>
                <tr>
                    <td>CHE</td>
                    <td><input type="text" value="<%=rs.getString(4)%>" name="n4"></td>
                </tr>
                <tr>
                    <td>maths</td>
                    <td><input type="text" value="<%=rs.getString(5)%>" name="n5"></td>
                </tr>
                <tr>
            <td colspan="2" align="center">
                <input type="submit" value="Update">
            </td>
        </tr>

            </table>
            </form>
<%
        } else {
%>
            <%= "invalid rno" %>
<%
        }

        con.close();
    } catch (Exception e) {
%>
        <%= e %>
<%
    }
%>

</center>

</div>
</body>
</html>
