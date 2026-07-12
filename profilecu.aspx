<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="profilecu.aspx.cs" Inherits="job.profilecu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            margin: 0;
            padding: 0;
        }
        .mainclass {
            display: flex;
            justify-content: center;
            padding: 40px 20px;
        }
        .edit-form {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
            padding: 40px;
            max-width: 500px;
            width: 100%;
            animation: fadeInUp 0.8s ease forwards;
            opacity: 0;
            transform: translateY(30px);
        }
        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        h2 { text-align: center; color: #2e7d32; margin-bottom: 25px; }
        .form-group { margin-bottom: 20px; }
        label { font-weight: 600; display: block; margin-bottom: 6px; color: #2e7d32; }
        input[type="text"], input[type="password"] {
            width: 100%; padding: 12px; border-radius: 10px; border: 2px solid #ccc; font-size: 14px; transition: 0.3s;
        }
        input:focus { border-color: #4caf50; outline: none; box-shadow: 0 0 6px #4caf50; }
        .btn {
            width: 100%; padding: 14px; border: none; border-radius: 25px;
            background: linear-gradient(90deg, #43cea2, #185a9d);
            color: #fff; font-weight: 700; font-size: 16px; cursor: pointer; transition: 0.3s; margin-top: 15px;
        }
        .btn:hover { background: linear-gradient(90deg, #2abf84, #0e3d66); }
        .link-btn {
            background: none; border: none; color: #185a9d; font-weight: 600;
            text-decoration: underline; cursor: pointer; margin-top: 10px;
        }
        .message { text-align: center; margin-top: 10px; font-weight: bold; color: red; }
        .profile-img { width: 120px; height: 120px; border-radius: 50%; object-fit: cover; margin: 0 auto 20px; display: block; border: 3px solid #4caf50; }
        .error { color: red; font-size: 13px; display: block; margin-top: 5px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mainclass">
        <div class="edit-form">
            <h2>Edit Profile</h2>
            <asp:Label ID="lblMessage" runat="server" CssClass="message" />

            <!-- Name -->
            <div class="form-group">
                <label for="txtName">Name</label>
                <asp:Label ID="Label1" runat="server" Text="Label" ForeColor="#003300"></asp:Label>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="lblEmail">Email</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="TextBox1"
                    ErrorMessage="Email is required."
                    CssClass="error"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="TextBox1"
                    ErrorMessage="Please enter a valid email address."
                    CssClass="error"
                    Display="Dynamic"
                    ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"></asp:RegularExpressionValidator>
            </div>

            <!-- Contact Number -->
            <div class="form-group">
                <label for="txtContact">Contact Number</label>
                <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" MaxLength="10"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                    ControlToValidate="txtContact"
                    ErrorMessage="Contact number is required."
                    CssClass="error"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revPhone" runat="server"
                    ControlToValidate="txtContact"
                    ErrorMessage="Enter a valid 10-digit phone number."
                    CssClass="error"
                    Display="Dynamic"
                    ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
            </div>

            <!-- Forgot / Change Password -->
            <asp:Button 
                ID="btnTogglePassword" 
                runat="server" 
                Text="Forgot / Change Password" 
                CssClass="link-btn" 
                OnClick="btnTogglePassword_Click" />

            <!-- Update Button -->
            <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn" OnClick="btnUpdate_Click" />

            <!-- Validation Summary -->
            <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                CssClass="error" HeaderText="Please fix the following errors:"
                DisplayMode="BulletList" />
        </div>
    </div>
</asp:Content>
