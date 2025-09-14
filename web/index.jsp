<%-- 
    Document   : index
    Author     : Sweta
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GlowCode Skincare - Home</title>
<style>
/* Import Google Font */
@import url('https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap');

/* Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Quicksand', sans-serif;
}

/* Background with floating leaves (pseudo-elements) */
body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    background: linear-gradient(135deg, #f7faf9, #e9f6ef, #d6f0e3);
    color: #333;
    overflow-x: hidden;
    animation: fadeIn 1s ease-in-out;
}

body::before, body::after {
    content: "";
    position: absolute;
    width: 200px;
    height: 200px;
    background: rgba(102, 187, 106, 0.15);
    border-radius: 50%;
    filter: blur(100px);
    animation: float 10s infinite alternate ease-in-out;
}
body::before {
    top: 10%;
    left: -5%;
}
body::after {
    bottom: 10%;
    right: -5%;
}

/* Fade-in animation */
@keyframes fadeIn {
    from {opacity: 0;}
    to {opacity: 1;}
}

/* Floating background elements */
@keyframes float {
    from { transform: translateY(0px); }
    to { transform: translateY(40px); }
}

/* Gradient Navbar */
.navbar {
    width: 95%;
    margin: 20px auto;
    padding: 15px 25px;
    display: flex;
    justify-content: center;
    gap: 25px;
    background: linear-gradient(90deg, #a8edea, #fed6e3);
    border-radius: 25px;
    box-shadow: 0 6px 25px rgba(0,0,0,0.1);
}

.navbar a {
    color: #2e7d5a;
    text-decoration: none;
    font-weight: 600;
    padding: 10px 22px;
    border-radius: 15px;
    transition: all 0.4s ease;
}

.navbar a:hover {
    background: rgba(255,255,255,0.6);
    color: #1b5e20;
    box-shadow: 0 5px 15px rgba(46,125,90,0.2);
}

/* Hero Card */
.welcome-card {
    margin-top: 70px;
    width: 90%;
    max-width: 750px;
    background: rgba(255, 255, 255, 0.75);
    backdrop-filter: blur(20px);
    border-radius: 30px;
    padding: 60px 45px;
    text-align: center;
    box-shadow: 0 15px 40px rgba(0,0,0,0.1);
    animation: floatHero 6s infinite alternate ease-in-out;
}

@keyframes floatHero {
    from { transform: translateY(0px); }
    to { transform: translateY(-12px); }
}

.welcome-card h1 {
    font-size: 3em;
    font-weight: 700;
    background: linear-gradient(90deg, #43a047, #81c784);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin-bottom: 20px;
}

.welcome-card p {
    font-size: 1.2em;
    color: #444;
    line-height: 1.7;
    margin-bottom: 35px;
}

/* Ripple Button */
.cta-btn {
    position: relative;
    display: inline-block;
    padding: 16px 45px;
    border-radius: 50px;
    border: none;
    background: linear-gradient(45deg, #66bb6a, #43a047);
    color: #fff;
    font-weight: 700;
    font-size: 1.1em;
    cursor: pointer;
    overflow: hidden;
    transition: transform 0.3s ease;
    text-decoration: none;
    box-shadow: 0 8px 25px rgba(67,160,71,0.4);
}

.cta-btn:hover {
    transform: scale(1.05);
}

.cta-btn::after {
    content: "";
    position: absolute;
    width: 0;
    height: 0;
    top: 50%;
    left: 50%;
    background: rgba(255,255,255,0.5);
    border-radius: 50%;
    transform: translate(-50%, -50%);
    transition: width 0.6s ease, height 0.6s ease;
}

.cta-btn:active::after {
    width: 300px;
    height: 300px;
}

/* Responsive */
@media(max-width:768px) {
    .welcome-card {
        padding: 35px 20px;
    }
    .welcome-card h1 {
        font-size: 2.2em;
    }
    .welcome-card p {
        font-size: 1em;
    }
    .navbar {
        flex-wrap: wrap;
        gap: 12px;
    }
    .navbar a {
        padding: 8px 15px;
    }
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

    <div class="welcome-card">
        <h1>🌸 Welcome to GlowCode 🌸</h1>
        <p>GlowCode brings you clean, natural, and effective skincare products.  
           Nourish your skin with nature’s best ingredients, designed to make you glow effortlessly.</p>
        <a href="products.jsp" class="cta-btn">Explore Skincare</a>
    </div>
</body>
</html>
