<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="job.contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .contact-container {
            max-width: 700px;
            margin: 30px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .contact-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }
        .contact-info {
            margin-bottom: 20px;
            line-height: 1.8;
        }
        label {
            font-weight: 600;
            color: #333;
            display: block;
            margin-top: 10px;
        }
        .form-input {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-top: 5px;
        }
        .btn {
            margin-top: 15px;
            background-color: #007acc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #005fa3;
        }
        .success-msg {
            margin-top: 15px;
            color: green;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="contact-container">
        <h2>Contact Us</h2>

        <div class="contact-info">
            <p><strong>Job Portal Pvt Ltd</strong></p>
            <p>123, Business Street, Kochi, Kerala - 682001</p>
            <p>Email: support@jobportal.com</p>
            <p>Phone: +91 98765 43210</p>
        </div>

        <h3>Send us a message</h3>
        <label for="txtName">Your Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-input"></asp:TextBox>

        <label for="txtEmail">Your Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>

        <label for="txtMessage">Message</label>
        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-input" TextMode="MultiLine" Rows="5"></asp:TextBox>

        <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn" OnClick="btnSend_Click" />

        <asp:Label ID="lblStatus" runat="server" CssClass="success-msg" Visible="false"></asp:Label>
    </div>
</asp:Content>
