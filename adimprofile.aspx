<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="adimprofile.aspx.cs" Inherits="job.adimprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 600px;
            margin: 30px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .profile-container h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        .profile-item {
            margin-bottom: 15px;
        }
        label {
            font-weight: bold;
            color: #333;
        }
        .form-input {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .btn {
            background-color: #007acc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #005fa3;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        <h2>Admin Profile</h2>

        <div class="profile-item">
            <label>Full Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-input"></asp:TextBox>
        </div>

        <div class="profile-item">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>
        </div>

        <div class="profile-item">
            <label>Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input" TextMode="Number"></asp:TextBox>
        </div>

        <div class="profile-item">
            <label>Role</label>
            <asp:TextBox ID="txtRole" runat="server" CssClass="form-input" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="profile-item">
            <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn" OnClick="btnUpdate_Click" />
        </div>

        <div class="profile-item">
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Font-Bold="true"></asp:Label>
        </div>
    </div>
         
</asp:Content>