<%@ page import="java.sql.*" %>
<html>
<body>
    <%@ include file="menudemo2.jsp" %>
    <div id="mydata">
        <center>
            <%
                String s21 = request.getParameter("n1");
                String s22 = request.getParameter("n2");
                String s23 = request.getParameter("n3");
                String s24 = request.getParameter("n4");
                String s25 = request.getParameter("n5");

                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/pooja1?useSSL=false", "root", "root");
                    Statement st=con.createStatement();
                    
                    int x = st.executeUpdate("UPDATE insdemo SET name='"+s22+"', PHY='"+s23+"', CHE='"+s24+"', maths='"+s25+"' WHERE RNO='"+s21+"'");
                    
                   

                    if (x> 0) {
            
                      response.sendRedirect("ShowAll.jsp");

            
                    } else {
            %>
                        <h3 style="color:red;">Update failed! Please check RNO and try again.</h3>
            <%
                    }

                    con.close();
                } catch (Exception e) {
            %>
                    <h3 style="color:red;">Error: <%= e %></h3>
            <%
                }
            %>
           
        </center>
    </div>
</body>
</html>
