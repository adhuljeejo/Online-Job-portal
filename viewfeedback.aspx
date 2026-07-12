<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="viewfeedback.aspx.cs" Inherits="job.viewfeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        .page-container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .page-title {
            font-size: 26px;
            font-weight: 600;
            color: #2d2d2d;
            border-bottom: 3px solid #4361ee;
            display: inline-block;
            margin-bottom: 25px;
        }

        .feedback-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 25px 30px;
            transition: 0.3s ease;
        }

        .feedback-card:hover {
            transform: translateY(-2px);
        }

        .grid-style {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        }

        .grid-style th {
            background-color: #4361ee;
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
        }

        .grid-style td {
            padding: 12px 15px;
            border-bottom: 1px solid #eaeaea;
            vertical-align: top;
        }

        .grid-style tr:nth-child(even) {
            background-color: #f8f9fc;
        }

        .grid-style tr:hover {
            background-color: #edf2ff;
        }

        /* Rating Highlight */
        .rating {
            font-weight: 600;
            color: #ffb703;
        }

        /* Responsive Table */
        @media (max-width: 768px) {
            .grid-style th, .grid-style td {
                font-size: 14px;
                padding: 8px;
            }
            .page-title {
                font-size: 22px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <h2 class="page-title">User Feedback</h2>

        <div class="feedback-card">
            <asp:GridView ID="GridViewFeedback" runat="server" CssClass="grid-style" AutoGenerateColumns="False" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="feedbackid" HeaderText="Feedback ID" />
                    <asp:BoundField DataField="rating" HeaderText="Rating" ItemStyle-CssClass="rating" />
                    <asp:BoundField DataField="feedback" HeaderText="Feedback" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
