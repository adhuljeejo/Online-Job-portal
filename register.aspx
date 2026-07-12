<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="job.WebForm2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8" />
  <title>Register Form</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', sans-serif;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.6)),
                  url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1920&q=80') 
                  no-repeat center center fixed;
      background-size: cover;
    }

    .page-title {
      font-size: 28px;
      font-weight: 700;
      color: #fff;
      margin-bottom: 15px;
      text-shadow: 1px 1px 6px rgba(0,0,0,0.6);
    }

    .form-container {
      background: rgba(255, 255, 255, 0.95);
      padding: 30px;
      border-radius: 12px;
      width: 100%;
      max-width: 400px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.25);
      animation: fadeIn 0.6s ease-in-out;
    }

    h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #333;
    }

    label {
      font-weight: 500;
      display: block;
      margin-top: 10px;
      color: #444;
      font-size: 14px;
    }

    .input-control {
      width: 100%;
      padding: 10px;
      margin-top: 5px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 14px;
    }

    .gender-options {
      margin-top: 6px;
      display: flex;
      gap: 10px;
      font-size: 14px;
    }

    .btn {
      background: #2575fc;
      color: #fff;
      padding: 12px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      width: 100%;
      margin-top: 20px;
      font-size: 15px;
      font-weight: 600;
      transition: background 0.3s ease;
    }

    .btn:hover {
      background: #6a11cb;
    }

    .error {
      color: red;
      font-size: 12px;
      display: block;
      margin-top: 2px;
    }
  </style>
</head>
<body>
  <div class="page-title">Job Portal - Register</div>

  <div class="form-container">
    <h2>Create Your Account</h2>
    <form id="form1" runat="server">

     <!-- Full Name -->
<label>Full Name</label>
<asp:TextBox ID="TextBox1" runat="server" CssClass="input-control" placeholder="Enter your full name"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="TextBox1"
    ErrorMessage="* Full Name is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator ID="revName" runat="server" ControlToValidate="TextBox1"
    ErrorMessage="* Full Name must contain only letters and spaces" CssClass="error" Display="Dynamic"
    ValidationExpression="^[a-zA-Z\s]+$"></asp:RegularExpressionValidator>


      <!-- Email -->
      <label>Email</label>
      <asp:TextBox ID="TextBox2" runat="server" CssClass="input-control" TextMode="Email" placeholder="Enter your email"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="TextBox2"
        ErrorMessage="* Email is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="TextBox2"
        ErrorMessage="* Invalid email format" CssClass="error" Display="Dynamic"
        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"></asp:RegularExpressionValidator>

      <!-- Phone -->
      <label>Phone</label>
      <asp:TextBox ID="TextBox3" runat="server" CssClass="input-control" placeholder="Enter phone number"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="TextBox3"
        ErrorMessage="* Phone number is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="TextBox3"
        ErrorMessage="* Invalid phone number" CssClass="error" Display="Dynamic"
        ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>

      <!-- Gender -->
      <label>Gender</label>
      <div class="gender-options">
        <asp:RadioButton ID="RadioButton1" runat="server" GroupName="gender" Text="Male" />
        <asp:RadioButton ID="RadioButton2" runat="server" GroupName="gender" Text="Female" />
        <asp:RadioButton ID="RadioButton3" runat="server" GroupName="gender" Text="Other" />
      </div>

      <!-- Username -->
      <label>Username</label>
      <asp:TextBox ID="TextBox4" runat="server" CssClass="input-control" placeholder="Choose a username"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="TextBox4"
        ErrorMessage="* Username is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>

      <!-- Password -->
      <label>Password</label>
      <asp:TextBox ID="TextBox5" runat="server" CssClass="input-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="TextBox5"
        ErrorMessage="* Password is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="TextBox5"
        ErrorMessage="* Password must be at least 6 chars, contain 1 digit" CssClass="error" Display="Dynamic"
        ValidationExpression="^(?=.*\d).{6,}$"></asp:RegularExpressionValidator>

      <!-- Confirm Password -->
      <label>Confirm Password</label>
      <asp:TextBox ID="TextBox6" runat="server" CssClass="input-control" TextMode="Password" placeholder="Re-enter password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="TextBox6"
        ErrorMessage="* Confirm Password is required" CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
      <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="TextBox6" ControlToCompare="TextBox5"
        ErrorMessage="* Passwords do not match" CssClass="error" Display="Dynamic"></asp:CompareValidator>

    

      <!-- Button -->
      <asp:Button ID="Button1" runat="server" Text="Register Now" CssClass="btn" OnClick="Button1_Click" />
        <p style="text-align:center; margin-top:10px;">
    Already have an account? 
    <a href="login.aspx" style="color:#2575fc; text-decoration:none; font-weight:600;">
        Login here
    </a>
</p>


    </form>
  </div>
</body>
</html>
