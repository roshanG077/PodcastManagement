<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CastHub - Where Stories Come Alive</title>
        <link rel="icon" sizes="90x90" type="image/png" href="${pageContext.request.contextPath}/images/favicon_1.png">

        <!-- fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Outfit:wght@400;600;700;800&display=swap"
            rel="stylesheet">

        <!-- icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/Style.css">
    </head>

    <body class="landing-body">

        <!-- dim overlay when sidebar is open -->
        <div class="sidebar-overlay" id="sidebarOverlay" onclick="closeAuthSidebar()"></div>

        <!-- sidebar slideout drawer -->
        <div class="auth-sidebar" id="authSidebar">
            <button class="sidebar-close-btn" onclick="closeAuthSidebar()"><i class="fa-solid fa-xmark"></i></button>

            <div class="sidebar-header">
                <span class="sidebar-logo">CastHub</span>
                <h2 id="sidebarTitle">Welcome Back</h2>
            </div>

            <!-- signup / login tabs -->
            <div class="auth-tabs">
                <button class="auth-tab" id="tabSignup" onclick="switchAuthTab('signup')">Sign Up</button>
                <button class="auth-tab" id="tabLogin" onclick="switchAuthTab('login')">Log In</button>
            </div>

            <!-- signup form -->
            <div class="auth-form-container" id="formSignupContainer">
                <form action="${pageContext.request.contextPath}/register.fin" method="post">
                    <div class="form-group">
                        <label for="regName">Name</label>
                        <input type="text" id="regName" name="name" placeholder="Enter your name" required
                            pattern="^[A-Za-z ]{2,80}$" title="Please enter a valid name">
                    </div>
                    <div class="form-group">
                        <label for="regEmail">Email Address</label>
                        <input type="email" id="regEmail" name="email" placeholder="name@example.com" required
                            title="Please enter a valid email address">
                    </div>
                    <div class="form-group">
                        <label for="regPassword">Password</label>
                        <input type="password" id="regPassword" name="password" placeholder="Minimum 6 characters"
                            required pattern="^[A-Za-z0-9@#$%&*()_+]{6,30}$"
                            title="Password must be between 6 and 30 characters">
                    </div>
                    <button type="submit" class="submit-btn">Create Free Account</button>
                </form>
                <p class="auth-switch-msg">
                    Already have an account? <span class="auth-switch-link" onclick="switchAuthTab('login')">Log
                        In</span>
                </p>
            </div>

            <!-- login form -->
            <div class="auth-form-container" id="formLoginContainer">
                <form action="${pageContext.request.contextPath}/home.fin" method="post">
                    <div class="form-group">
                        <label for="logEmail">Email Address</label>
                        <input type="email" id="logEmail" name="email" placeholder="name@example.com" required
                            title="Please enter a valid email address">
                    </div>
                    <div class="form-group">
                        <label for="logPassword">Password</label>
                        <input type="password" id="logPassword" name="password" placeholder="Enter your password"
                            required pattern="^[A-Za-z0-9@#$%&*()_+]{6,30}$"
                            title="Password must be between 6 and 30 characters">
                    </div>
                    <button type="submit" class="submit-btn">Log In</button>
                </form>
                <p class="auth-switch-msg">
                    Don't have an account? <span class="auth-switch-link" onclick="switchAuthTab('signup')">Sign
                        Up</span>
                </p>
            </div>
        </div>

        <!-- navbar -->
        <header class="landing-header">
            <a href="${pageContext.request.contextPath}/index.fin" class="logo-container">
                <i class="fa-solid fa-circle-play logo-icon"></i>
                <span class="logo-text">CastHub</span>
            </a>
            <div class="nav-buttons">
                <button class="btn-secondary" onclick="openAuthSidebar('login')">Log In</button>
                <button class="btn-primary" onclick="openAuthSidebar('signup')">Sign Up Free</button>
            </div>
        </header>

        <!-- hero section -->
        <section class="hero">
            <div class="hero-info">
                <div class="badge">Podcasts</div>
                <h1 class="hero-title">Podcasts <br>that <span class="gradient-text">inspire you <br>to grow</span></h1>
                <p class="hero-desc">We have the best podcasts about movies, politics, music, inspiration,
                    relationships, and more.</p>
                <div class="hero-cta">
                    <button onclick="openAuthSidebar('signup')" class="btn-hero-lg primary">
                        Get For Free!
                    </button>
                    <button onclick="openAuthSidebar('signup')" class="btn-hero-lg black-pill">
                        <i class="fa-brands fa-apple" style="font-size: 24px;"></i>
                        <span style="text-align: left; font-size: 11px; font-weight: 500; line-height: 1.2;">
                            Download on the<br><strong style="font-size: 14px; font-weight: 700;">App Store</strong>
                        </span>
                    </button>
                </div>
            </div>

            <div class="hero-showcase">
                <div class="showcase-glow"></div>
                <div class="podcast-display-container">
                    <!-- podcast cards display -->
                    <!-- horror -->
                    <div class="pod-cover-card card-1" onclick="openAuthSidebar('signup')">
                        <img src="${pageContext.request.contextPath}/images/podcast_horror.png"
                            alt="Midnight Whispers Podcast Cover">
                        <div class="card-overlay">
                            <h3 class="card-title">Midnight Whispers</h3>
                            <p class="card-subtitle"><i class="fa-solid fa-volume-high"></i> Horror Stories</p>
                        </div>
                        <div class="card-play-btn"><i class="fa-solid fa-play"></i></div>
                    </div>

                    <!-- romance -->
                    <div class="pod-cover-card card-2" onclick="openAuthSidebar('signup')">
                        <img src="${pageContext.request.contextPath}/images/podcast_love.png"
                            alt="Love & Starlight Podcast Cover">
                        <div class="card-overlay">
                            <h3 class="card-title">Love & Starlight</h3>
                            <p class="card-subtitle"><i class="fa-solid fa-volume-high"></i> Romance & Destiny</p>
                        </div>
                        <div class="card-play-btn"><i class="fa-solid fa-play"></i></div>
                    </div>

                    <!-- comedy -->
                    <div class="pod-cover-card card-3" onclick="openAuthSidebar('signup')">
                        <img src="https://d3t3ozftmdmh3i.cloudfront.net/staging/podcast_uploaded_nologo/44801203/44801203-1763067454799-ceedc54de9a3b.jpg"
                            alt="Comedy Podcast Cover">
                        <div class="card-overlay">
                            <h3 class="card-title">The Comedy Lounge</h3>
                            <p class="card-subtitle"><i class="fa-solid fa-volume-high"></i> Comedy & Laughs</p>
                        </div>
                        <div class="card-play-btn"><i class="fa-solid fa-play"></i></div>
                    </div>
                </div>
            </div>
        </section>

        <!-- app features -->
        <section id="features" class="features-section">
            <div class="section-header">
                <h2>Streamlined Listening</h2>
                <p>Packed with modern and polished UX components engineered to elevate your daily audio consumption and
                    organization workflow.</p>
            </div>

            <div class="features-grid">
                <!-- rss import -->
                <div class="feature-card">
                    <div class="feature-icon-wrapper">
                        <i class="fa-solid fa-wand-magic-sparkles"></i>
                    </div>
                    <h3>Intelligent RSS Import</h3>
                    <p>Paste any standard podcast XML RSS feed or direct MP3 audio file. Our advanced parser processes
                        files on-the-fly and instantly fetches streaming files.</p>
                </div>

                <!-- auto play next -->
                <div class="feature-card">
                    <div class="feature-icon-wrapper">
                        <i class="fa-solid fa-forward-step"></i>
                    </div>
                    <h3>Auto-Queue Progression</h3>
                    <p>Never skip a beat. When an episode finishes, our custom HTML5 media player automatically
                        transitions and streams the next track in your queue.</p>
                </div>

                <!-- library tools -->
                <div class="feature-card">
                    <div class="feature-icon-wrapper">
                        <i class="fa-solid fa-sliders"></i>
                    </div>
                    <h3>Personalized Library</h3>
                    <p>Organize episodes by categories (Horror, Romance, Comedy, and more). Customize titles, curate
                        local playback, and track your history cleanly.</p>
                </div>
            </div>
        </section>

        <!-- join banner -->
        <section class="cta-banner-container">
            <div class="cta-glass-card">
                <h2>Ready to build your ultimate custom audio library?</h2>
                <p>Join thousands of audiophiles using CastHub. Get started today in under 30 seconds for free.</p>
                <button onclick="openAuthSidebar('signup')" class="btn-hero-lg primary">
                    Create Free Account <i class="fa-solid fa-bolt"></i>
                </button>
            </div>
        </section>

        <!-- footer -->
        <footer class="landing-footer">
            <a href="#" class="footer-logo">
                <i class="fa-solid fa-circle-play logo-icon" style="font-size: 18px;"></i>
                <span>CastHub</span>
            </a>
            <div class="footer-links">
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Use</a>
                <a href="#">Support</a>
            </div>
        </footer>

        <!-- javascript links -->
        <script src="${pageContext.request.contextPath}/js/script.js"></script>

    </body>

    </html>