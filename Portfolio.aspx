<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Portfolio.aspx.cs" Inherits="Portfolio" MasterPageFile="~/Site.Master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        /* Portfolio Styles */
        .portfolio-container {
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #333;
            overflow-x: hidden;
        }
        
        /* Navbar Styles */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            background-color: #0a2463;
            padding: 15px 0;
            z-index: 1000;
            transform: translateY(-100%);
            transition: transform 0.3s ease;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar.visible {
            transform: translateY(0);
        }
        
        .navbar-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .navbar-logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
            letter-spacing: 1px;
        }
        
        .navbar-menu {
            display: flex;
            list-style: none;
            margin: 0;
            padding: 0;
        }
        
        .navbar-menu li {
            margin-left: 30px;
        }
        
        .navbar-menu a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            font-size: 1rem;
            transition: color 0.3s ease;
            position: relative;
        }
        
        .navbar-menu a:hover {
            color: #90caf9;
        }
        
        .navbar-menu a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background-color: #90caf9;
            transition: width 0.3s ease;
        }
        
        .navbar-menu a:hover::after {
            width: 100%;
        }
        
        /* Hero Section */
        .hero-section {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100vh;
            background: url('bg.jpg') center center/cover no-repeat;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
            z-index: 10;
            transition: opacity 0.5s ease;
        }
        
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(10, 36, 99, 0.7);
            z-index: -1;
        }
        
        .hero-content {
            max-width: 1000px;
            padding: 0 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            width: 100%;
            position: relative;
            z-index: 2;
        }
        
        .hero-text {
            flex: 1;
            text-align: left;
            padding-right: 60px;
        }
        
        .hero-image {
            width: 300px;
            height: 300px;
            border-radius: 50%;
            overflow: hidden;
            border: 8px solid rgba(255, 255, 255, 0.9);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            flex-shrink: 0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .hero-image:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
        }
        
        .hero-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .hero-image:hover img {
            transform: scale(1.1);
        }
        
        .hero-title {
            font-size: 4.5rem;
            margin-bottom: 25px;
            font-weight: 800;
            letter-spacing: 2px;
            text-shadow: 0 4px 8px rgba(0,0,0,0.5);
            line-height: 1.2;
            min-height: 1.2em;
            color: #ffffff;
            position: relative;
        }
        
        .hero-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            width: 80px;
            height: 4px;
            background-color: rgba(255, 255, 255, 0.7);
            border-radius: 2px;
        }
        
        .hero-description {
            font-size: 2rem;
            margin-bottom: 40px;
            opacity: 0.95;
            text-shadow: 0 2px 4px rgba(0,0,0,0.5);
            line-height: 1.5;
            min-height: 1.2em;
            font-weight: 300;
            letter-spacing: 1px;
            color: #ffffff;
        }
        
        .typewriter {
            position: relative;
        }
        
        .typewriter .cursor {
            display: inline-block;
            width: 4px;
            height: 1.2em;
            background-color: white;
            animation: blink 1s infinite;
            vertical-align: text-bottom;
            margin-left: 3px;
        }
        
        @keyframes blink {
            0%, 50% { opacity: 1; }
            51%, 100% { opacity: 0; }
        }
        
        .scroll-indicator {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            flex-direction: column;
            align-items: center;
            opacity: 0.7;
            animation: bounce 2s infinite;
        }
        
        .scroll-indicator span {
            font-size: 0.9rem;
            margin-bottom: 10px;
            font-weight: 500;
            letter-spacing: 1px;
        }
        
        .arrow-down {
            width: 20px;
            height: 20px;
            border-right: 2px solid white;
            border-bottom: 2px solid white;
            transform: rotate(45deg);
        }
        
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateX(-50%) translateY(0); }
            40% { transform: translateX(-50%) translateY(-10px); }
            60% { transform: translateX(-50%) translateY(-5px); }
        }
        
        /* Main Content */
        .main-content {
            position: relative;
            z-index: 5;
            background-color: #f8f9fa;
            padding-top: 100vh;
        }
        
        .section {
            padding: 80px 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .section-title {
            font-size: 2.5rem;
            margin-bottom: 50px;
            text-align: center;
            position: relative;
            padding-bottom: 15px;
            color: #0a2463;
        }
        
        .section-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background-color: #1e88e5;
        }
        
        /* Experience Timeline */
        .timeline {
            position: relative;
            margin: 0 auto;
            max-width: 900px;
            padding: 20px 0;
        }
        
        .timeline:before {
            content: '';
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 4px;
            height: 100%;
            background-color: #ddd;
            z-index: 1;
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 50px;
            width: 45%;
            z-index: 2;
        }
        
        .timeline-item:nth-child(odd) {
            left: 0;
            padding-right: 40px;
            text-align: right;
        }
        
        .timeline-item:nth-child(even) {
            left: 55%;
            padding-left: 40px;
            text-align: left;
        }
        
        .timeline-content {
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
        }
        
        .timeline-header {
            margin-bottom: 15px;
        }
        
        .timeline-header h3 {
            margin: 0 0 5px 0;
            font-size: 1.5rem;
            color: #0a2463;
        }
        
        .timeline-role {
            display: inline-block;
            background-color: #e3f2fd;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 0.9rem;
            color: #0a2463;
        }
        
        .timeline-description {
            color: #555;
            line-height: 1.6;
        }
        
        /* Education Timeline */
        .education-timeline {
            position: relative;
            max-width: 900px;
            margin: 0 auto;
            padding: 20px 0;
        }
        
        .education-timeline:before {
            content: '';
            position: absolute;
            top: 0;
            left: 30px;
            height: 100%;
            width: 4px;
            background-color: #ddd;
            z-index: 1;
        }
        
        .education-item {
            position: relative;
            margin-left: 60px;
            padding-bottom: 30px;
            z-index: 2;
        }
        
        .education-content {
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
        }
        
        .education-content h3 {
            margin: 0 0 10px 0;
            font-size: 1.5rem;
            color: #0a2463;
        }
        
        .education-degree {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 10px;
            color: #1e88e5;
        }
        
        .education-details {
            color: #555;
            line-height: 1.6;
        }
        
        /* Achievements Grid */
        .achievements-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }
        
        .achievement-box {
            background-color: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-top: 4px solid #1e88e5;
        }
        
        .achievement-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
        }
        
        .achievement-box h3 {
            margin: 0 0 15px 0;
            font-size: 1.3rem;
            color: #0a2463;
        }
        
        .achievement-event {
            font-weight: 600;
            margin-bottom: 8px;
            color: #1e88e5;
        }
        
        .achievement-team {
            font-style: italic;
            margin-bottom: 10px;
            color: #6c757d;
        }
        
        .achievement-details {
            color: #555;
            line-height: 1.6;
        }
        
        /* Contact Section */
        .contact-container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
        }
        
        .contact-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            color: #333;
        }
        
        .contact-icon {
            flex-shrink: 0;
            width: 24px;
            height: 24px;
            margin-right: 15px;
        }
        
        .contact-item a {
            color: #1e88e5;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        
        .contact-item a:hover {
            color: #0a2463;
            text-decoration: underline;
        }
        
        /* Responsive Styles */
        @media (max-width: 1024px) {
            .hero-title {
                font-size: 3.5rem;
            }
            
            .hero-description {
                font-size: 1.8rem;
            }
            
            .hero-image {
                width: 250px;
                height: 250px;
            }
            
            .hero-content {
                max-width: 800px;
            }
        }
        
        @media (max-width: 768px) {
            .navbar-menu li {
                margin-left: 15px;
            }
            
            .navbar-menu a {
                font-size: 0.9rem;
            }
            
            .hero-title {
                font-size: 2.8rem;
            }
            
            .hero-description {
                font-size: 1.5rem;
            }
            
            .hero-content {
                flex-direction: column;
                text-align: center;
                max-width: 600px;
            }
            
            .hero-text {
                padding-right: 0;
                margin-bottom: 30px;
                text-align: center;
            }
            
            .hero-image {
                width: 200px;
                height: 200px;
            }
            
            .hero-title::after {
                left: 50%;
                transform: translateX(-50%);
            }
            
            .timeline:before {
                left: 20px;
            }
            
            .timeline-item {
                width: 100%;
                padding-left: 50px !important;
                padding-right: 0 !important;
                left: 0 !important;
                text-align: left !important;
            }
            
            .education-timeline:before {
                left: 15px;
            }
            
            .education-item {
                margin-left: 40px;
            }
            
            .achievements-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
    
    <script>
        // Portfolio JavaScript
        document.addEventListener('DOMContentLoaded', function() {
            // Typing effect for hero section
            const heroTitle = document.getElementById('heroTitle');
            const heroDescription = document.getElementById('heroDescription');
            
            // Get the text content
            const titleText = heroTitle.textContent;
            const descriptionText = heroDescription.textContent;
            
            // Clear the elements
            heroTitle.innerHTML = '';
            heroDescription.innerHTML = '';
            
            // Create spans for typing effect
            const titleSpan = document.createElement('span');
            const titleCursor = document.createElement('span');
            titleCursor.className = 'cursor';
            titleCursor.innerHTML = '&nbsp;';
            
            const descRotating = document.createElement('span');
            descRotating.id = 'descRotating';
            
            const descCursor = document.createElement('span');
            descCursor.className = 'cursor';
            descCursor.innerHTML = '&nbsp;';
            
            // Add the spans to the elements
            heroTitle.appendChild(titleSpan);
            heroTitle.appendChild(titleCursor);
            heroDescription.appendChild(descRotating);
            heroDescription.appendChild(descCursor);
            
            // Function to type text
            function typeText(element, text, speed, callback) {
                let i = 0;
                const timer = setInterval(() => {
                    if (i < text.length) {
                        element.textContent += text.charAt(i);
                        i++;
                    } else {
                        clearInterval(timer);
                        if (callback) callback();
                    }
                }, speed);
            }
            
            // Split the description text by commas to get rotating descriptions
            const rotatingDescriptions = descriptionText.split(',').map(desc => desc.trim());
            let currentRotatingIndex = 0;
            let isDeleting = false;
            let rotatingText = '';
            
            function typeRotatingText() {
                const currentDesc = rotatingDescriptions[currentRotatingIndex];
                
                if (isDeleting) {
                    // Remove a character
                    rotatingText = currentDesc.substring(0, rotatingText.length - 1);
                } else {
                    // Add a character
                    rotatingText = currentDesc.substring(0, rotatingText.length + 1);
                }
                
                descRotating.textContent = rotatingText;
                
                let typeSpeed = isDeleting ? 50 : 100;
                
                if (!isDeleting && rotatingText === currentDesc) {
                    // Wait at the end
                    typeSpeed = 2000; // Pause at the end
                    isDeleting = true;
                } else if (isDeleting && rotatingText === '') {
                    isDeleting = false;
                    currentRotatingIndex = (currentRotatingIndex + 1) % rotatingDescriptions.length;
                }
                
                setTimeout(typeRotatingText, typeSpeed);
            }
            
            // Start typing the title, then the rotating descriptions
            typeText(titleSpan, titleText, 100, () => {
                // After title is done, start rotating descriptions
                typeRotatingText();
            });
            
            // Hero fade effect and navbar show/hide on scroll
            const heroSection = document.getElementById('heroSection');
            const navbar = document.getElementById('navbar');
            
            window.addEventListener('scroll', function() {
                const scrollPosition = window.scrollY;
                const windowHeight = window.innerHeight;
                
                // Calculate opacity based on scroll position
                const opacity = 1 - (scrollPosition / windowHeight);
                
                // Apply opacity to hero section
                if (opacity >= 0) {
                    heroSection.style.opacity = opacity;
                }
                
                // Hide hero section completely when scrolled past it
                if (scrollPosition > windowHeight) {
                    heroSection.style.display = 'none';
                } else {
                    heroSection.style.display = 'flex';
                }
                
                // Show navbar when scrolled past hero section
                if (scrollPosition > 100) {
                    navbar.classList.add('visible');
                } else {
                    navbar.classList.remove('visible');
                }
            });
            
            // Add contact icons
            addContactIcons();
        });
        
        // Function to add contact icons
        function addContactIcons() {
            const contactContainer = document.querySelector('.contact-container');
            if (!contactContainer) {
                console.error('Contact container not found');
                return;
            }
            
            // Get the contact HTML
            const contactHTML = contactContainer.innerHTML;
            
            // Create a temporary div to parse the HTML
            const tempDiv = document.createElement('div');
            tempDiv.innerHTML = contactHTML;
            
            // Get all line breaks
            const lines = tempDiv.innerHTML.split('<br>');
            
            // Build new HTML with icons
            let newHTML = '';
            
            lines.forEach(line => {
                const trimmedLine = line.trim();
                if (trimmedLine !== '') {
                    // Check if it's an email
                    if (trimmedLine.includes('Email:')) {
                        const email = trimmedLine.replace('Email:', '').trim();
                        newHTML += `<div class="contact-item">
                            <svg class="contact-icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M4 4H20C21.1 4 22 4.9 22 6V18C22 19.1 21.1 20 20 20H4C2.9 20 2 4.9 2 18V6C2 4.9 2.9 4 4 4Z" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                <path d="M22 6L12 13L2 6" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                            <span>${email}</span>
                        </div>`;
                    } 
                    // Check if it's a phone
                    else if (trimmedLine.includes('Phone:')) {
                        const phone = trimmedLine.replace('Phone:', '').trim();
                        newHTML += `<div class="contact-item">
                            <svg class="contact-icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M22 16.92V19.92C22.0011 20.1985 21.9441 20.4742 21.8325 20.7293C21.7209 20.9845 21.5573 21.2136 21.3521 21.4019C21.1468 21.5901 20.9046 21.7335 20.6419 21.8227C20.3792 21.9119 20.1015 21.9451 19.825 21.92C16.7428 21.5856 13.787 20.5341 11.185 18.85C8.77383 17.3147 6.72533 15.2662 5.19 12.855C3.5 10.2471 2.44825 7.28265 2.12 4.19C2.09501 3.91447 2.12787 3.63776 2.2165 3.37579C2.30512 3.11382 2.44756 2.87219 2.63476 2.66727C2.82196 2.46235 3.0498 2.29871 3.3038 2.18666C3.5578 2.07462 3.83233 2.01681 4.11 2.017H7.11C7.5953 2.01222 8.06578 2.18398 8.43374 2.50055C8.80169 2.81712 9.04204 3.25609 9.11 3.737C9.23662 4.69811 9.47143 5.64133 9.81 6.55C9.94452 6.89973 9.97366 7.28133 9.89391 7.6469C9.81415 8.01247 9.62886 8.34624 9.36 8.607L8.09 9.877C9.51354 12.4994 11.6706 14.6565 14.293 16.08L15.563 14.81C15.8238 14.5411 16.1575 14.3559 16.5231 14.2761C16.8887 14.1963 17.2703 14.2255 17.62 14.36C18.5287 14.6986 19.4719 14.9334 20.433 15.06C20.9195 15.1285 21.3625 15.3733 21.6795 15.7478C21.9966 16.1223 22.1658 16.6004 22.153 17.09" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                            <span>${phone}</span>
                        </div>`;
                    } 
                    // Check if it's LinkedIn
                    else if (trimmedLine.includes('LinkedIn:')) {
                        // Extract the URL from the anchor tag
                        const linkedinMatch = trimmedLine.match(/<a href=['"]([^'"]*)['"][^>]*>([^<]*)<\/a>/);
                        if (linkedinMatch) {
                            const url = linkedinMatch[1];
                            const text = linkedinMatch[2];
                            newHTML += `<div class="contact-item">
                                <svg class="contact-icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                    <path d="M16 8C17.5913 8 19.1174 8.63214 20.2426 9.75736C21.3679 10.8826 22 12.4087 22 14V21H18V14C18 13.4696 17.7893 12.9609 17.4142 12.5858C17.0391 12.2107 16.5304 12 16 12C15.4696 12 14.9609 12.2107 14.5858 12.5858C14.2107 12.9609 14 13.4696 14 14V21H10V14C10 12.4087 10.6321 10.8826 11.7574 9.75736C12.8826 8.63214 14.4087 8 16 8Z" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                    <path d="M6 9H2V21H6V9Z" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                    <path d="M4 6C5.10457 6 6 5.10457 6 4C6 2.89543 5.10457 2 4 2C2.89543 2 2 2.89543 2 4C2 5.10457 2.89543 6 4 6Z" stroke="#1e88e5" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                                </svg>
                                <a href="${url}" target="_blank">${text}</a>
                            </div>`;
                        } else {
                            // Fallback if parsing fails
                            newHTML += `<div class="contact-item">${trimmedLine}</div>`;
                        }
                    } 
                    // For any other contact info
                    else {
                        newHTML += `<div class="contact-item">${trimmedLine}</div>`;
                    }
                }
            });
            
            // Update the contact container with the new HTML
            contactContainer.innerHTML = newHTML;
        }
    </script>
    
    <!-- Navbar -->
    <nav class="navbar" id="navbar">
        <div class="navbar-container">
            <a href="#" class="navbar-logo">Portfolio</a>
            <ul class="navbar-menu">
                <li><a href="#experience">Experience</a></li>
                <li><a href="#education">Education</a></li>
                <li><a href="#achievements">Achievements</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </div>
    </nav>
    
    <div class="portfolio-container">
        <!-- Hero Section -->
        <div class="hero-section" id="heroSection">
            <div class="hero-content">
                <div class="hero-text">
                    <h1 class="hero-title" id="heroTitle"><asp:Literal ID="litHero" runat="server"></asp:Literal></h1>
                    <p class="hero-description" id="heroDescription"><asp:Literal ID="litDescription" runat="server"></asp:Literal></p>
                </div>
                <div class="hero-image">
                    <img src="dp.jpeg" alt="Profile Picture" />
                </div>
            </div>
            <div class="scroll-indicator">
                <span>Scroll Down</span>
                <div class="arrow-down"></div>
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="main-content">
            <!-- Experience Section -->
            <section class="section experience-section" id="experience">
                <h2 class="section-title">Experience</h2>
                <div class="timeline">
                    <asp:Repeater ID="repExperience" runat="server">
                        <ItemTemplate>
                            <div class="timeline-item">
                                <div class="timeline-content">
                                    <div class="timeline-header">
                                        <h3><%# Eval("Organization") %></h3>
                                        <span class="timeline-role"><%# Eval("Role") %></span>
                                    </div>
                                    <div class="timeline-description">
                                        <%# Eval("Description") %>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </section>
            
            <!-- Education Section -->
            <section class="section education-section" id="education">
                <h2 class="section-title">Education</h2>
                <div class="education-timeline">
                    <asp:Repeater ID="repEducation" runat="server">
                        <ItemTemplate>
                            <div class="education-item">
                                <div class="education-content">
                                    <h3><%# Eval("Institution") %></h3>
                                    <div class="education-degree"><%# Eval("Degree") %></div>
                                    <div class="education-details"><%# Eval("Details") %></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </section>
            
            <!-- Achievements Section -->
            <section class="section achievements-section" id="achievements">
                <h2 class="section-title">Achievements</h2>
                <div class="achievements-grid">
                    <asp:Repeater ID="repAchievements" runat="server">
                        <ItemTemplate>
                            <div class="achievement-box">
                                <h3><%# Eval("Title") %></h3>
                                <%# (!string.IsNullOrEmpty(Eval("Event").ToString()) ? "<div class='achievement-event'>" + Eval("Event") + "</div>" : "") %>
                                <%# (!string.IsNullOrEmpty(Eval("Team").ToString()) ? "<div class='achievement-team'>" + Eval("Team") + "</div>" : "") %>
                                <%# (!string.IsNullOrEmpty(Eval("Details").ToString()) ? "<div class='achievement-details'>" + Eval("Details") + "</div>" : "") %>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </section>
            
            <!-- Contact Section -->
            <section class="section contact-section" id="contact">
                <h2 class="section-title">Contact Me</h2>
                <div class="contact-container">
                    <asp:Literal ID="litContact" runat="server"></asp:Literal>
                </div>
            </section>
        </div>
    </div>
</asp:Content>