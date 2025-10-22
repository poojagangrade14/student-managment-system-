
<html>
    <head>
        <link rel="stylesheet"href="abc.css"/>
    </head>
<body>
    <%@include file="menudemo2.jsp"%>
<div id="mydata">
<center>
<form action="insertdemo1.jsp">
<table cellpadding="12px">
<tr>
<td>Enter RNo.</td>
<td><input type="text" name="u1" class="t1" placeholder="Enter RNo...."></td>

</tr>
<tr>
<td>Enter Name</td>
<td><input type="text" name="u2" class="t1" placeholder="Enter Name..."></td>

</tr>
<tr>
<td>Enter Phy </td>
<td><input type="text" name="u3" class="t1" placeholder="Enter PHY..."></td>

</tr>
<tr>
<td>Enter Che</td>
<td><input type="text" name="u4" class="t1" placeholder="Enter CHE..."></td>
</tr>
<tr>

<td>Enter Maths</td>
<td><input type="text" name="u5" class="t1" placeholder="Enter MATHS..."></td>
</tr>
<tr>

<th colspan="2"><input type="submit" class="b1" value="Insert"></th>

</tr>
</table>
</form>
</center>
</div>
</body>
</html>