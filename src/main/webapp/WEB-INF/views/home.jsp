<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Product" %>
<%@ page import="com.fashionstore.model.Category" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>v off.vstore - We are digital meets fashions</title>
  <meta name="description" content="Show your vstore pride, get high-quality swag directly from the vstore foundation.">
  <link rel="icon" type="image/png" href="<%= request.getContextPath() %>/assets/images/favicon.png">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/home.css">
</head>
<body class="dark-theme">

<jsp:include page="/WEB-INF/views/partials/navbar.jsp" />

<!-- Hero Section matching the mockup -->
<div class="hero-container">
  <div class="hero-card">
    <div class="hero-bg-mask"></div>
    <div class="hero-content">
      <div class="hero-nav">
        <div class="hero-nav-arrows">
          <button class="nav-arrow">&lt;</button>
          <button class="nav-arrow">&gt;</button>
        </div>
      </div>
      
      <div class="hero-text-block">
        <h1>We are digital<br>meets fashions</h1>
        <div class="hero-subtitle">
          <span class="diagonal-arrow">&#8600;</span>
          <p>Show your vstore pride, get high-quality<br>swag directly from the vstore foundation.</p>
        </div>
      </div>

      <div class="hero-bottom">
        <div class="hero-buttons">
          <a href="<%= request.getContextPath() %>/products" class="btn-start-shopping">Start shopping <span>&#8599;</span></a>
          <a href="<%= request.getContextPath() %>/products" class="btn-top-collections">Top collections</a>
        </div>
        <div class="hero-side-text">
          Transforming into stylish<br>&amp; functional pieces
        </div>
      </div>
      
      <!-- Big watermark text behind the image matching mockup -->
      <div class="hero-watermark">LUXURIOUS</div>
    </div>
  </div>
</div>

<!-- Catalogs Section -->
<div class="catalogs-section">
  <div class="catalogs-header">
    <div class="catalogs-label">Catalogs</div>
    <div class="catalogs-title-row">
      <h2>Fresh arrivals and new<br>selections.</h2>
      <div class="catalogs-actions">
        <button class="nav-arrow">&lt;</button>
        <button class="nav-arrow">&gt;</button>
        <a href="<%= request.getContextPath() %>/products" class="btn-view-all">View all</a>
      </div>
    </div>
  </div>

  <div class="horizontal-scroll-container">
    <div class="product-cards-row">
      <%
        List<Product> products = (List<Product>) request.getAttribute("latestProducts");
        if (products != null) {
          for (Product p : products) {
      %>
      <div class="mockup-product-card">
        <div class="card-image-wrapper">
          <img src="<%= request.getContextPath() + "/" + p.getImageUrl() %>" alt="<%= p.getProductName() %>" onerror="this.src='https://images.unsplash.com/photo-1516257984-b1b4d707412e?auto=format&fit=crop&w=500&q=80'">
          <button class="add-collection-btn">Add collections <span>+</span></button>
          <div class="pill-badge"><%= p.getBrand() != null && !p.getBrand().isEmpty() ? p.getBrand() : "Collection" %></div>
        </div>
      </div>
      <% } } else { %>
        <!-- Placeholders if no products -->
        <div class="mockup-product-card">
          <div class="card-image-wrapper">
            <img src="https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80" alt="Women">
            <button class="add-collection-btn">Add collections <span>+</span></button>
            <div class="pill-badge">Women</div>
          </div>
        </div>
        <div class="mockup-product-card">
          <div class="card-image-wrapper">
            <img src="https://images.unsplash.com/photo-1516257984-b1b4d707412e?auto=format&fit=crop&w=500&q=80" alt="Men">
            <button class="add-collection-btn">Add collections <span>+</span></button>
            <div class="pill-badge">Men</div>
          </div>
        </div>
      <% } %>
    </div>
  </div>
</div>

<!-- Offers Section -->
<div class="offers-section">
  <div class="offers-title-block">
    <div class="offers-brand">
      <span class="v-icon">v</span> off.vstore
    </div>
    <div class="offers-links">
      <a href="#">About</a>
      <a href="#">FAQs</a>
      <a href="#" class="bag-icon">&#128717;</a>
    </div>
  </div>

  <div class="offers-subnav">
    <div class="filters">
      <select><option>New Product</option></select>
    </div>
    <div class="search-bar-small">
      <span class="icon">🔍</span>
      <input type="text" placeholder="search...">
    </div>
    <div class="category-pills">
      <a href="#" class="active">Men</a>
      <a href="#">Women</a>
      <a href="#">Children</a>
      <a href="#">Brand</a>
    </div>
  </div>

  <h2 class="offers-main-title">Fashion and offers for<br>every body</h2>

  <div class="offers-grid">
    <div class="offer-image-card">
      <img src="https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=600&q=80" alt="Minimal Shirt">
      <div class="offer-nav-arrows">
        <button class="nav-arrow">&lt;</button>
        <button class="nav-arrow">&gt;</button>
      </div>
    </div>
    
    <div class="offer-promo-card">
      <div class="promo-badge">Offers</div>
      <h3>Exclusive fashion<br>offers await</h3>
      <p>Unlock fashion favorites transformed to affordable luxuries. Every selection within our Offer Section beckons you to embrace.</p>
      <a href="<%= request.getContextPath() %>/products" class="btn-try-now">Try now <span>&#8599;</span></a>
    </div>
  </div>
</div>

<!-- Stay in touch Section -->
<div class="contact-section">
  <div class="contact-card">
    <div class="contact-images">
      <img src="https://images.unsplash.com/photo-1529139574466-a303027c028b?auto=format&fit=crop&w=300&q=80" class="img-left" alt="Girls jumping">
      <img src="https://images.unsplash.com/photo-1542282088-fe8426682b8f?auto=format&fit=crop&w=300&q=80" class="img-right" alt="Couple">
    </div>
    <h2>Stay in touch</h2>
    <div class="subscribe-form">
      <input type="email" placeholder="Enter email here...">
      <button>Join Us</button>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/partials/footer.jsp" />

<script>
function toggleWish(btn, productId) {
  const isAdded = btn.textContent.trim() === '\u2665';
  const action = isAdded ? 'remove' : 'add';
  
  fetch('<%= request.getContextPath() %>/wishlist?action=' + action + '&productId=' + productId, {
    method: 'POST'
  })
  .then(response => response.text())
  .then(data => {
    if (data === 'success') {
      btn.textContent = isAdded ? '\u2661' : '\u2665';
      btn.style.color = isAdded ? '' : '#ff6b9d';
    } else if (data === 'unauthorized') {
      window.location.href = '<%= request.getContextPath() %>/login';
    }
  });
}
</script>
</body>
</html>
