<%@ page import="java.util.*, java.sql.*, com.ecommerce.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if(userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if(cart == null) cart = new HashMap<>();

    String prodIdStr = request.getParameter("productId");
    String qtyStr = request.getParameter("quantity");
    if(prodIdStr != null && qtyStr != null) {
        int prodId = Integer.parseInt(prodIdStr);
        int qty = Integer.parseInt(qtyStr);
        cart.put(prodId, cart.getOrDefault(prodId, 0) + qty);
        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GlowCode - Shopping Cart</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #fef9f9, #e6f7f1, #fef6ec);
            margin: 0; 
            padding: 20px; 
            color: #333;
        }

        /* Navbar */
        .navbar {
            background: linear-gradient(90deg, #a8edea, #fed6e3);
            padding: 15px 0;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin-bottom: 40px;
        }

        .navbar a {
            color: #2e7d5a;
            margin: 0 18px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            transition: 0.3s;
        }

        .navbar a:hover {
            color: #ff6f61;
        }

        h2 { 
            text-align: center; 
            color: #43a047; 
            margin-bottom: 25px; 
            font-size: 2em;
        }

        /* Cart Container */
        .cart-container {
            width: 85%;
            margin: auto;
            background: #fff;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: center;
        }

        th {
            background: #a8edea;
            color: #2e7d5a;
            font-weight: 600;
            font-size: 1em;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }

        tr:hover {
            background: #fff7f7;
        }

        .btn {
            padding: 10px 22px;
            background: linear-gradient(45deg, #43a047, #66bb6a);
            color: white;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
            margin: 5px;
        }

        .btn:hover {
            background: linear-gradient(45deg, #66bb6a, #43a047);
            box-shadow: 0 4px 12px rgba(67,160,71,0.4);
            transform: scale(1.05);
        }

        .checkout-btn {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 30px;
            background: linear-gradient(45deg, #ff6f61, #ff9472);
            color: white;
            font-weight: 600;
            border-radius: 30px;
            text-decoration: none;
            transition: 0.3s;
        }

        .checkout-btn:hover {
            background: linear-gradient(45deg, #ff9472, #ff6f61);
            box-shadow: 0 6px 18px rgba(255,111,97,0.4);
            transform: scale(1.05);
        }

        .empty {
            text-align: center;
            font-size: 1.2em;
            margin-top: 40px;
        }

        @media(max-width:768px){
            .cart-container { width: 95%; padding: 15px; }
            th, td { font-size: 0.9em; padding: 10px; }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="myOrders.jsp">My Orders</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <h2>🛒 Your GlowCode Cart</h2>

    <%
        double grandTotal = 0.0;

        if(cart.isEmpty()) {
    %>
        <p class="empty">Your cart is empty. <a href="products.jsp">Shop our skincare collection 🌸</a></p>
    <%
        } else {
    %>
    <div class="cart-container">

        <!-- Continue Shopping Button -->
        <div style="text-align:center; margin-bottom: 20px;">
            <a class="btn" href="products.jsp">← Continue Shopping</a>
        </div>

        <table>
            <tr>
                <th>Product</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Total (₹)</th>
                <th>Action</th>
            </tr>
            <%
                try(Connection conn = DBConnection.getConnection()) {
                    for(Map.Entry<Integer,Integer> entry : cart.entrySet()) {
                        int pid = entry.getKey();
                        int qty = entry.getValue();

                        String sql = "SELECT name, price FROM products WHERE id=?";
                        try(PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setInt(1, pid);
                            try(ResultSet rs = ps.executeQuery()) {
                                if(rs.next()) {
                                    String name = rs.getString("name");
                                    double price = rs.getDouble("price");
                                    double total = price * qty;
                                    grandTotal += total;
            %>
            <tr>
                <td><%=name%></td>
                <td>₹<%=price%></td>
                <td><%=qty%></td>
                <td>₹<%=total%></td>
                <td>
                    <a class="btn" href="cart.jsp?remove=<%=pid%>">Remove</a>
                </td>
            </tr>
            <%
                                }
                            }
                        }
                    }

                    String removeIdStr = request.getParameter("remove");
                    if(removeIdStr != null) {
                        int removeId = Integer.parseInt(removeIdStr);
                        cart.remove(removeId);
                        session.setAttribute("cart", cart);
                        response.sendRedirect("cart.jsp");
                        return;
                    }

                } catch(Exception e) {
                    out.println("<tr><td colspan='5' style='color:red;'>Error: "+e.getMessage()+"</td></tr>");
                }
            %>
            <tr>
                <th colspan="3">Grand Total</th>
                <th colspan="2">₹ <%=grandTotal%></th>
            </tr>
        </table>

        <!-- Proceed to Checkout Button -->
        <div style="text-align:center;">
            <a class="checkout-btn" href="checkout.jsp">Proceed to Checkout</a>
        </div>
    </div>
    <%
        }
    %>
</body>
</html>
