<%--
    Document : index
    Created on : 20 Nov 2025, 13:44:05
    Author   : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles/main.css" type="text/css"/>
        <title>CD List</title>
    </head>
    <body>
        <h1>CD list</h1>

        <table>
            <tr>
                <th>Description</th>
                <th>Price</th>
                <th>&nbsp;</th>
            </tr>

            <c:forEach var="product" items="${products}">
                <tr>
                    <td><c:out value="${product.description}"/></td>
                    <%-- SỬ DỤNG PHƯƠNG THỨC getFormattedPrice() ĐÃ TẠO --%>
                    <td><c:out value="${product.formattedPrice}"/></td> 
                    <td>
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="addItem">
                            <%-- Dùng <c:out> cho thuộc tính value để tăng tính nhất quán --%>
                            <input type="hidden" name="productCode" value="<c:out value='${product.code}'/>">
                            <input type="submit" value="Add To Cart">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </body>
</html>