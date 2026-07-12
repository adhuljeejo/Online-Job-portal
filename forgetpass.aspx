<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="forgetpass.aspx.cs" Inherits="job.WebForm5" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8" />
  <title>Change Password - Job Portal</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: url('https://images.unsplash.com/photo-1521790797524-b2497295b8a0') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .box {
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 12px;
      width: 100%;
      max-width: 400px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
    }

    h2 {
      text-align: center;
      color: #333;
      margin-bottom: 25px;
    }

    label {
      font-weight: bold;
      color: #333;
    }

    input[type="text"], input[type="password"] {
      width: 100%;
      padding: 12px;
      margin: 10px 0;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 15px;
    }

    .btn {
      width: 100%;
      padding: 12px;
      background-color: #007b5e;
      color: #fff;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
      margin-top: 10px;
    }

    .btn:hover {
      background-color: #005f46;
    }

    .message {
      text-align: center;
      color: green;
      margin-top: 10px;
    }

    .error {
      text-align: center;
      color: red;
      margin-top: 10px;
    }

    .links {
      text-align: center;
      margin-top: 20px;
    }

    .links a {
      color: #007b5e;
      text-decoration: none;
    }
  </style>
</head>
<body>
  <form id="form2" runat="server">
    <div class="box">
      <h2>Change Password</h2>

      <label for="txtUsername">Username:</label>
      <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter username"></asp:TextBox>
      <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
          ControlToValidate="txtUsername" ErrorMessage="* Username is required"
          ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>

      <label for="txtOldPassword">Old Password:</label>
      <asp:TextBox ID="txtOldPassword" runat="server" TextMode="Password" placeholder="Enter old password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
          ControlToValidate="txtOldPassword" ErrorMessage="* Old password is required"
          ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>

      <label for="txtNewPassword">New Password:</label>
      <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
          ControlToValidate="txtNewPassword" ErrorMessage="* New password is required"
          ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>

      <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="btn" OnClick="btnChangePassword_Click" />
      
      <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
      <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>

      <div class="links">
        <p><a href="login.aspx">Back to Login</a></p>
      </div>
    </div>
  </form>
</body>
</html>
