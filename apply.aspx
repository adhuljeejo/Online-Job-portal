<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="apply.aspx.cs" Inherits="job.apply" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }

        /* Hero section */
        .hero {
            background: linear-gradient(135deg, #1976d2, #0d47a1);
            color: white;
            padding: 40px;
            text-align: center;
            border-radius: 0 0 20px 20px;
            margin-bottom: 30px;
        }
        .hero h1 {
            font-size: 2rem;
            margin: 0;
        }
        .hero p {
            margin-top: 10px;
            font-size: 1.1rem;
        }

        /* Job cards container */
        .job-container {
            display: flex;
            flex-direction: row;
            gap: 25px;
            margin: 20px auto;
            max-width: 1200px;
            flex-wrap: nowrap;
            overflow-x: auto;
            padding-bottom: 10px;
        }

        .job-container::-webkit-scrollbar {
            height: 8px;
        }
        .job-container::-webkit-scrollbar-thumb {
            background-color: rgba(25, 118, 210, 0.5);
            border-radius: 4px;
        }
        .job-container::-webkit-scrollbar-track {
            background: transparent;
        }

        .job-card {
            background: #ffffff;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-width: 350px;
            flex-shrink: 0;
        }

        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .job-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        .job-logo {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: #e0e0e0;
            margin-right: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: #1976d2;
        }
        .job-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: #1976d2;
        }
        .job-company {
            font-size: 0.9rem;
            color: #666;
        }

        .job-description {
            font-size: 0.95rem;
            color: #333;
            margin: 12px 0;
            line-height: 1.4em;
        }

        .job-info {
            font-size: 0.9rem;
            margin: 4px 0;
            color: #444;
        }

        .apply-btn {
            align-self: flex-start;
            background-color: #1976d2;
            color: #fff !important;
            padding: 10px 18px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s ease;
            margin-top: 12px;
            border: none;
            cursor: pointer;
        }

        .apply-btn:hover {
            background-color: #0d47a1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Hero Banner -->
    <div class="hero">
        <h1>Find Your Dream Job</h1>
        <p>Browse the latest opportunities and apply instantly</p>
    </div>

    <!-- Job Listings -->
    <div class="job-container">
        <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow">
            <ItemTemplate>
                <div class="job-card">
                    <div>
                        <div class="job-header">
                            <div class="job-logo">
                                <i class="fa fa-briefcase"></i>
                            </div>
                            <div>
                                <div class="job-title"><%# Eval("title") %></div>
                                <div class="job-company"><%# Eval("company") %> - <%# Eval("location") %></div>
                            </div>
                        </div>

                        <div class="job-description">
                            <%# Eval("description") %>
                        </div>

                        <div class="job-info"><b>Qualification:</b> <%# Eval("qualification") %></div>
                        <div class="job-info"><b>Experience:</b> <%# Eval("experience") %></div>
                        <div class="job-info"><b>Salary:</b> ₹ <%# Eval("salary") %></div>
                        <div class="job-info"><b>Posted on:</b> <%# String.Format("{0:dd-MMM-yyyy}", Eval("postedate")) %></div>
                        <div class="job-info"><b>Deadline:</b> <%# String.Format("{0:dd-MMM-yyyy}", Eval("deadline")) %></div>
                    </div>

                    <asp:LinkButton ID="LinkButton1" runat="server" CssClass="apply-btn" 
                        CommandArgument='<%# Eval("jobid") %>' 
                        OnClick="LinkButton1_Click">Apply Now</asp:LinkButton>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
