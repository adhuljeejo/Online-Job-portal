<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="job.home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        /* Banner */
        .banner {
            background: url('images/job-banner.jpg') center/cover no-repeat;
            color: white;
            text-align: center;
            padding: 100px 20px;
            position: relative;
        }

        .banner::before {
            content: '';
            background: rgba(0, 0, 0, 0.5);
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            z-index: 0;
        }

        .banner h1,
        .banner p {
            position: relative;
            z-index: 1;
        }

        .banner h1 {
            font-size: 50px;
            margin-bottom: 15px;
            color: white;
        }

        /* ✅ Blue bordered background style for tagline */
        .banner p {
            display: inline-block;
            font-size: 20px;
            color: white;
            background-color: rgba(0, 123, 255, 0.9); /* blue background */
            border: 2px solid #ffffff; /* white border */
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: bold;
            box-shadow: 0 0 10px rgba(0, 123, 255, 0.6);
        }

        /* Hero Section */
        .hero {
            text-align: center;
            background-color: #007bff;
            color: white;
            padding: 60px 20px;
        }

        .hero h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .hero p {
            font-size: 18px;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.6);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            padding: 30px 20px;
            margin: 15px;
            width: 280px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            transition: transform 0.2s;
        }

        .feature-card:hover {
            transform: translateY(-5px);
        }

        .feature-card img {
            width: 80px;
            margin-bottom: 15px;
        }

        .feature-card h3 {
            margin-bottom: 10px;
            font-size: 20px;
        }

        .feature-card p {
            font-size: 14px;
            color: #333;
        }

        /* About Section */
        .about {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
            padding: 50px 20px;
            background: #f9f9f9;
        }

        .about-text {
            flex: 1;
            min-width: 300px;
            padding: 20px;
        }

        .about-text h2 {
            font-size: 28px;
            margin-bottom: 15px;
        }

        .about-text p {
            font-size: 16px;
            color: #555;
        }

        .about-image {
            flex: 1;
            min-width: 300px;
            padding: 20px;
        }

        .about-image img {
            width: 100%;
            border-radius: 8px;
        }

        @media (max-width: 768px) {
            .about,
            .features {
                flex-direction: column;
                align-items: center;
            }

            .hero h1 {
                font-size: 32px;
            }

            .banner h1 {
                font-size: 36px;
            }

            .banner p,
            .hero p {
                font-size: 16px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Banner -->
    <div class="banner">
        <h1>Welcome to Job Portal</h1>
        <p>Find your dream job or hire the right candidate</p> <!-- ✅ Blue background + border -->
    </div>

    <!-- Hero Section -->
    <section class="hero">
        <h1>Find Your Dream Job</h1>
        <p>Explore top companies and career opportunities today</p>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="feature-card">
            <img src="https://img.icons8.com/fluency/96/job.png" alt="Jobs" />
            <h3>Browse Jobs</h3>
            <p>Thousands of job listings in various fields at your fingertips.</p>
        </div>
        <div class="feature-card">
            <img src="https://img.icons8.com/fluency/96/company.png" alt="Companies" />
            <h3>Top Companies</h3>
            <p>Connect with the best employers and showcase your profile.</p>
        </div>
        <div class="feature-card">
            <img src="https://img.icons8.com/fluency/96/report-card.png" alt="Reports" />
            <h3>Reports</h3>
            <p>Track job trends, applications, and company growth easily.</p>
        </div>
    </section>

    <!-- About Section -->
    <div class="about">
        <div class="about-text">
            <h2>About Our Portal</h2>
            <p>
                Our Job Portal connects job seekers with top employers. Whether you are a fresher 
                or an experienced professional, you can register, upload your resume, and apply 
                for jobs instantly.
            </p>
            <p>
                Employers can also post jobs and find the best candidates quickly.
            </p>
        </div>
        <div class="about-image">
            <img src="images/about-job.jpg" alt="Job Opportunities" />
        </div>
    </div>
</asp:Content>
