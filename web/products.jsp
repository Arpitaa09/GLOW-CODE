<%@ page import="java.sql.*, com.ecommerce.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GlowCode - Skincare Products</title>
    <style>
        /* Reset */
        * { margin:0; padding:0; box-sizing:border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #fef9f9, #e6f7f1, #fef6ec);
            padding: 20px;
            color: #333;
        }

        /* Navbar */
        .navbar {
            text-align: center;
            background: linear-gradient(90deg, #a8edea, #fed6e3);
            padding: 15px 0;
            box-shadow: 0 3px 12px rgba(0,0,0,0.1);
            border-radius: 15px;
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

        /* Title */
        h2 {
            text-align: center;
            color: #43a047;
            margin-bottom: 30px;
            font-size: 2.2em;
        }

        /* Grid */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            width: 90%;
            margin: auto;
        }

        /* Product Card */
        .product-card {
            background: #fff;
            border-radius: 20px;
            padding: 20px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .product-name {
            font-size: 1.2em;
            font-weight: 600;
            color: #2e7d5a;
            margin-bottom: 10px;
        }

        .product-desc {
            font-size: 0.95em;
            color: #555;
            margin-bottom: 12px;
            min-height: 50px;
        }

        .product-price {
            font-size: 1.1em;
            font-weight: bold;
            color: #ff6f61;
            margin-bottom: 10px;
        }

        .product-stock {
            font-size: 0.9em;
            color: #777;
            margin-bottom: 15px;
        }

        .quantity {
            width: 60px;
            padding: 6px;
            border-radius: 8px;
            border: 1px solid #ccc;
            text-align: center;
            margin-bottom: 12px;
        }

        .btn {
            padding: 10px 20px;
            background: linear-gradient(45deg, #66bb6a, #43a047);
            color: #fff;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s ease;
        }

        .btn:hover {
            background: linear-gradient(45deg, #81c784, #2e7d32);
            box-shadow: 0 6px 18px rgba(67,160,71,0.4);
            transform: scale(1.05);
        }

        /* Responsive */
        @media(max-width:768px){
            h2 { font-size: 1.6em; }
            .btn { padding: 8px 16px; }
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

    <h2>✨ Our Skincare Collection ✨</h2>

    <div class="product-grid">
        <%
            try(Connection conn = DBConnection.getConnection()) {
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM products");
                while(rs.next()){
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String desc = rs.getString("description");
                    double price = rs.getDouble("price");
                    int stock = rs.getInt("stock");
        %>
            <div class="product-card">
                <div class="product-name"><%=name%></div>
                <div class="product-desc"><%=desc%></div>
                <div class="product-price">₹<%=price%></div>
                <div class="product-stock">Stock: <%=stock%></div>

                <form action="cart.jsp" method="get">
                    <input type="hidden" name="productId" value="<%=id%>">
                    <input type="number" class="quantity" name="quantity" value="1" min="1" max="<%=stock%>" required>
                    <br>
                    <button type="submit" class="btn">Add to Cart</button>
                </form>
            </div>
        <%
                }
                rs.close();
                st.close();
            } catch(Exception e){
                out.println("<p style='color:red; text-align:center;'>Error: "+e.getMessage()+"</p>");
            }
        %>
    </div>
</body>
</html>
