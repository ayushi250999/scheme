<!DOCTYPE html>
<html lang="mr">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>महाराष्ट्र शासन – Official Website</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Devanagari:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="CSS/Index.css" rel="stylesheet" />
</head>
<body>

    <!-- Modal Popup -->
   

    <div class="main-container">

        <!-- === TOP BAR === -->
        <div class="top-bar">
            <div>
                <img src="Images/emb.png" alt="Emblem" class="emblem-img">
            </div>
            <div class="access-links">
                <a href="Login.aspx" class="hide-mobile">Login</a>
                <a href="#" class="hide-mobile">राज्यगीत</a>
                <a href="#" class="hide-mobile"><i class="bi bi-volume-up-fill"></i></a>
                <a href="#" class="font-link hide-mobile">अ-</a>
                <a href="#" class="font-link hide-mobile" style="font-weight:700;">अ</a>
                <a href="#" class="font-link hide-mobile">अ+</a>
                <a href="#" class="highlight-bg hide-mobile">अ</a>
                <a href="#" class="dark-bg hide-mobile">अ</a>
                <a href="#" class="lang-link">English</a>
            </div>
        </div>

        <!-- === MAIN HEADER === -->
        <div class="main-header">
            <div class="logo-area">
                <!-- ✅ REPLACED placeholder with real IMG src -->
                <img src="Images/logo_MH.png" alt="Maharashtra Logo">

                <div class="logo-text">
                    <h1>महाराष्ट्र शासन</h1>
                    <span>अधिकृत संकेतस्थळ</span>
                </div>
            </div>
            <button class="navbar-toggler d-xl-none" style="background:#d4a017; color:#fff; border:none; padding:6px 16px; border-radius:6px;" onclick="toggleMenu()">
                Menu <i class="bi bi-caret-down-fill"></i>
            </button>
        </div>

        <!-- === NAVIGATION === -->
        <div class="nav-bar">
            <ul class="nav-links" id="navMenu">
                <li><a href="Login.aspx">Login</a></li>
                <li><a href="#">मुख्यपृष्ठ</a></li>
                <li><a href="#">१०० दिवसांचा कार्यक्रम <span class="new-tag">NEW</span></a></li>
                <li><a href="#">विकसित महाराष्ट्र २०४७ <span class="new-tag">NEW</span></a></li>
                <li><a href="#">आमच्याविषयी</a></li>
                <li><a href="#">आपत्कालीन सेवा</a></li>
                <li><a href="#">सेवा</a></li>
                <li><a href="#">गुंतवणुकदार</a></li>
                <li><a href="#">शासकीय निर्णय</a></li>
                <li><a href="#">जलद दुवे</a></li>
                <li><a href="#">महाराष्ट्र लोकसेवा हक्क अधिनियम 2015</a></li>
                <li><a href="#">संपर्क</a></li>
            </ul>
        </div>

        <!-- ============================================ -->
        <!-- WELCOME SECTION WITH BACKGROUND SLIDER       -->
        <!-- ============================================ -->
        <div class="welcome-section">

            <!-- Background Slider Layer (Using IMG tags) -->
            <div class="background-slider">
                <div class="slide active">
                    <img src="Images/download (1).gif" alt="Slider Image 1">
                </div>
                <div class="slide">
                    <img src="Images/download.gif" alt="Slider Image 2">
                </div>
                <div class="slide">
                    <img src="Images/download (2).gif" alt="Slider Image 3">
                </div>
                <%--<div class="slide">
                    <img src="#" alt="Slider Image 4">
                </div>
                <div class="slide">
                    <img src="#" alt="Slider Image 5">
                </div>--%>
            </div>

            <!-- Content over the slider -->
            <h2>महाराष्ट्रात आपले स्वागत आहे</h2>

            <!-- Search -->
            <div class="search-area">
                <input type="text" placeholder="येथे शोधा">
                <button>शोधा</button>
            </div>

            <!-- Key Persons -->
            <div class="key-person-wrapper">
                <div class="key-person">
                    <div class="person-card">
                        <a href="#">
                            <img src="Images/Governor-Photo.jpg" alt="Governor">
                            <div class="info">
                                <div class="name">श्री. जिष्णू देव वर्मा</div>
                                <div class="title">माननीय राज्यपाल</div>
                            </div>
                        </a>
                    </div>
                    <div class="person-card">
                        <a href="#">
                            <img src="Images/deputyCm.png" alt="CM">
                            <div class="info">
                                <div class="name">श्री. देवेंद्र फडणवीस</div>
                                <div class="title">माननीय मुख्यमंत्री</div>
                            </div>
                        </a>
                    </div>
                    <div class="person-card">
                        <a href="#">
                            <img src="Images/DCM.jpg" alt="DCM">
                            <div class="info">
                                <div class="name">श्री. एकनाथ शिंदे</div>
                                <div class="title">माननीय उपमुख्यमंत्री</div>
                            </div>
                        </a>
                    </div>
                    <div class="person-card">
                        <a href="#">
                            <img src="Images/sunetrapawar-img.jpg" alt="DCM">
                            <div class="info">
                                <div class="name">श्रीमती सुनेत्रा अजित पवार</div>
                                <div class="title">माननीय उपमुख्यमंत्री</div>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- === FOOTER === -->
        <div class="footer-section">
            <div class="footer-links">
                <a href="#">सेवाप्रमाणे आव्हान</a>
                <a href="#">दर्शक सारांश</a>
                <a href="#">मित्र परिवाराला सांगा</a>
                <a href="#">लिंक शेअर करतांना</a>
                <a href="#">उत्तरदायित्वाचा नकार आणि धोरणे</a>
                <a href="#">मदत</a>
                <a href="#">वापरसुरुतमता</a>
                <a href="#">साईटमीन</a>
                <a href="#">अभिषेय</a>
            </div>
            <div class="footer-bottom">
                <i class="bi bi-c-circle"></i> <strong>स्वामिन् हक्क @ २०२६</strong>, हे महाराष्ट्र राज्य आसनाचे अधिकृत संकेतस्थळ आहे. <br>
                रचना, विवेक आणि देखभाल महाशाखा
            </div>
        </div>

    </div>

    <script>
        // Toggle mobile menu
        function toggleMenu() {
            var menu = document.getElementById('navMenu');
            if (menu.style.display === 'flex') {
                menu.style.display = 'none';
            } else {
                menu.style.display = 'flex';
                menu.style.flexDirection = 'column';
                menu.style.width = '100%';
                menu.style.padding = '10px 0';
            }
        }

        // Close modal
        function closeModal() {
            document.getElementById('welcomeModal').classList.add('hidden');
        }

        // Close modal on outside click
        document.getElementById('welcomeModal').addEventListener('click', function (e) {
            if (e.target === this) {
                this.classList.add('hidden');
            }
        });

        // Responsive: reset nav on resize
        window.addEventListener('resize', function () {
            var menu = document.getElementById('navMenu');
            if (window.innerWidth > 1200) {
                menu.style.display = 'flex';
                menu.style.flexDirection = 'row';
            }
        });

        // ============================================
        // BACKGROUND SLIDER JAVASCRIPT LOGIC (WITH IMG TAGS)
        // ============================================
        document.addEventListener('DOMContentLoaded', function () {
            const slides = document.querySelectorAll('.background-slider .slide');
            let currentSlide = 0;
            const slideInterval = 5000; // Change image every 5 seconds

            function nextSlide() {
                // Remove active class from current
                slides[currentSlide].classList.remove('active');

                // Calculate next index
                currentSlide = (currentSlide + 1) % slides.length;

                // Add active class to next
                slides[currentSlide].classList.add('active');
            }

            // Start the interval
            setInterval(nextSlide, slideInterval);
        });
    </script>

</body>
</html>