<%@ page import="java.util.*,java.sql.*,com.ecommerce.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if(userEmail == null) { response.sendRedirect("login.jsp"); return; }

    Map<Integer,Integer> cart = (Map<Integer,Integer>) session.getAttribute("cart");
    if(cart == null || cart.isEmpty()) { response.sendRedirect("cart.jsp"); return; }

    double grandTotal = 0.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout - Confirm Order</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #a18cd1 0%, #fbc2eb 100%);
            color: #333;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            color: #fff;
            margin: 30px 0;
            font-size: 2.2em;
            text-shadow: 1px 1px 6px rgba(0,0,0,0.3);
        }

        .card {
            background: #ffffff;
            width: 85%;
            margin: 0 auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            margin-bottom: 40px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
        }

        th, td {
            padding: 14px;
            text-align: center;
            font-size: 1em;
        }

        th {
            background: #6c63ff;
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        tr:nth-child(even) {
            background: #f8f9fc;
        }

        textarea, select {
            width: 70%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 1em;
            margin-top: 10px;
            resize: none;
            transition: 0.3s;
        }

        textarea:focus, select:focus {
            outline: none;
            border-color: #6c63ff;
            box-shadow: 0 0 8px rgba(108,99,255,0.5);
        }

        label {
            font-weight: 600;
            display: block;
            margin-top: 20px;
            color: #444;
        }

        .btn {
            display: inline-block;
            padding: 14px 30px;
            margin-top: 25px;
            background: linear-gradient(135deg, #ff758c 0%, #ff7eb3 100%);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 1.1em;
            letter-spacing: 0.5px;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        }

        form {
            text-align: center;
        }

        @media(max-width: 768px) {
            .card { width: 95%; padding: 20px; }
            textarea, select { width: 90%; }
        }
    </style>
</head>
<body>
    <h2>Confirm Your Order</h2>

    <div class="card">
        <table>
            <tr><th>Product</th><th>Quantity</th><th>Price (₹)</th><th>Total (₹)</th></tr>
            <%
                try(Connection conn = DBConnection.getConnection()) {
                    for(Map.Entry<Integer,Integer> entry : cart.entrySet()){
                        int pid = entry.getKey();
                        int qty = entry.getValue();

                        PreparedStatement ps = conn.prepareStatement("SELECT name, price FROM products WHERE id=?");
                        ps.setInt(1, pid);
                        ResultSet rs = ps.executeQuery();
                        if(rs.next()){
                            String name = rs.getString("name");
                            double price = rs.getDouble("price");
                            double total = price * qty;
                            grandTotal += total;
            %>
                            <tr>
                                <td><%=name%></td>
                                <td><%=qty%></td>
                                <td>₹<%=price%></td>
                                <td>₹<%=total%></td>
                            </tr>
            <%
                        }
                        rs.close(); ps.close();
                    }
                } catch(Exception e){ out.println("<tr><td colspan='4'>Error: "+e.getMessage()+"</td></tr>"); }
            %>
            <tr><th colspan="3">Grand Total</th><th>₹<%=grandTotal%></th></tr>
        </table>

        <form action="placeOrder.jsp" method="post">
            <label>Shipping Address:</label>
            <textarea name="address" rows="3" required></textarea>

            <label>Payment Method:</label>
            <select name="payment" required>
                <option value="Cash on Delivery">Cash on Delivery</option>
                <option value="Online Payment">Online Payment</option>
            </select>

            <br>
            <button type="submit" class="btn">Confirm & Pay</button>
        </form>
    </div>
</body>
</html>
