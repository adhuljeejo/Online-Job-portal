<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="job.feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f7fb;
        }
        .feedback-container {
            max-width: 500px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.15);
        }
        .feedback-container h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
        }
        .form-input, .feedback-box {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            transition: border 0.3s ease;
            font-size: 14px;
        }
        .form-input:focus, .feedback-box:focus {
            border-color: #007acc;
            outline: none;
        }
        .feedback-box {
            height: 120px;
            resize: vertical;
        }
        .btn {
            background-color: #007acc;
            color: #fff;
            border: none;
            padding: 12px 20px;
            border-radius: 6px;
            font-size: 15px;
            width: 100%;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background-color: #005fa3;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">
        <h2>Share Your Feedback</h2>

        <div class="form-group">
            <label for="txtEmail">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email" />
        </div>

        <div class="form-group">
            <label for="ddlRating">Rating (1 to 10)</label>
            <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-input" />
        </div>

        <div class="form-group">
            <label for="txtFeedback">Feedback</label>
            <asp:TextBox ID="txtFeedback" runat="server" CssClass="feedback-box" TextMode="MultiLine" />
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" CssClass="btn" OnClick="btnSubmit_Click" />
    </div>
</asp:Content>
