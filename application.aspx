<%@ Page Title="Application Form" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="application.aspx.cs" Inherits="job.application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .form-container {
            max-width: 600px;
            margin: 30px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            font-weight: 600;
            color: #333;
            display: block;
            margin-bottom: 6px;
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
            font-size: 14px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #005fa3;
        }
        .form-footer {
            text-align: center;
            margin-top: 20px;
        }
        .error {
            color: red;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <h2>Application Form</h2>

        <!-- Full Name -->
        <div class="form-group">
            <label for="txtName">Full Name</label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="TextBox1"
                ErrorMessage="Full name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revName" runat="server" ControlToValidate="TextBox1"
                ErrorMessage="Full name must contain only letters." CssClass="error" Display="Dynamic"
                ValidationExpression="^[A-Za-z\s]+$"></asp:RegularExpressionValidator>
        </div>

        <!-- Email -->
        <div class="form-group">
            <label for="txtEmail">Email</label>
            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="TextBox2"
                ErrorMessage="Email is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="TextBox2"
                ErrorMessage="Invalid email format." CssClass="error" Display="Dynamic"
                ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"></asp:RegularExpressionValidator>
        </div>

        <!-- Phone -->
        <div class="form-group">
            <label for="txtPhone">Phone</label>
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-input" MaxLength="10"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="TextBox3"
                ErrorMessage="Phone number is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="TextBox3"
                ErrorMessage="Enter a valid 10-digit phone number." CssClass="error" Display="Dynamic"
                ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
        </div>

        <!-- Gender -->
        <div class="form-group">
            <label for="ddlGender">Gender</label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-input">
                <asp:ListItem Text="--Select--" Value=""></asp:ListItem>
                <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="DropDownList1"
                InitialValue="" ErrorMessage="Please select gender." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <!-- Address -->
        <div class="form-group">
            <label for="txtAddress">Address</label>
            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-input" TextMode="MultiLine"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="TextBox4"
                ErrorMessage="Address is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <!-- Resume Upload -->
        <div class="form-group">
            <label for="fuResume">Upload Resume</label>
            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-input" />
            <asp:RequiredFieldValidator ID="rfvResume" runat="server" ControlToValidate="FileUpload1"
                InitialValue="" ErrorMessage="Please upload your resume." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <!-- Submit -->
        <div class="form-footer">
            <asp:Button ID="btnSubmit" runat="server" Text="Submit Application" CssClass="btn" OnClick="btnSubmit_Click" />
        </div>

        <!-- Success Message -->
        <div class="form-footer">
            <asp:Label ID="Label1" runat="server" Text="Submitted successfully!"
                ForeColor="Green" Font-Bold="true" Font-Size="Large" Visible="false"></asp:Label>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="home.aspx" 
                Text="Back to Home" Visible="false" Font-Size="Medium" Font-Bold="true"></asp:HyperLink>
        </div>

        <!-- Validation Summary -->
        <div class="form-footer">
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="error"
                HeaderText="Please fix the following errors:" DisplayMode="BulletList" />
        </div>
    </div>
</asp:Content>
