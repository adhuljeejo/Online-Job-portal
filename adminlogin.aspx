<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminlogin.aspx.cs" Inherits="job.login3" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8">
  <title>Job Portal Login</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    /* --- same CSS as yours --- */
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body, html { height: 100%; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
    body {
      background: url('https://images.unsplash.com/photo-1519389950473-47ba0277781c') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
    }
    .login-box {
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 12px;
      width: 100%;
      max-width: 400px;
      box-shadow: 0 0 20px rgba(0,0,0,0.2);
    }
    .login-box h2 { text-align: center; margin-bottom: 25px; color: #333; }
    .login-box input[type="text"], .login-box input[type="password"] {
      width: 100%; padding: 12px 15px; margin: 10px 0;
      border: 1px solid #ccc; border-radius: 8px; font-size: 15px;
    }
    .loginbtn {
      margin-left: 110px; margin-top:40px; margin-bottom:40px;
      background-color: #4CAF50; border: none; color: white;
      padding: 12px 28px; font-size: 16px; border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
      cursor: pointer; transition: background-color 0.3s, transform 0.2s;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .loginbtn:hover { background-color: #45a049; transform: scale(1.05); }
    .login-box .links { text-align: center; margin-top: 15px; font-size: 14px; }
    .login-box .links a { color: #007b5e; text-decoration: none; }
    .error { color: red; font-size: 13px; display: block; margin-top: -5px; }
    @media (max-width: 500px) {
      .login-box { padding: 30px 20px; border-radius: 10px; }
    }
  </style>
</head>
<body>
  <form id="form2" runat="server">
    <div class="login-box">
      <h2>Job Portal Login</h2> 

      <!-- Username -->
      <asp:Label ID="Label1" runat="server" Text="Username" Font-Bold="True"></asp:Label>
      <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
          ControlToValidate="TextBox1" ErrorMessage="Username is required." 
          CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>

      <!-- Password -->
      <asp:Label ID="Label2" runat="server" Text="Password" Font-Bold="True"></asp:Label>
      <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
          ControlToValidate="TextBox2" ErrorMessage="Password is required." 
          CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>

      <!-- Login Button -->
      <asp:Button ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" CssClass="loginbtn" />

      <!-- Validation Summary -->
     

      <!-- Extra Links -->
      <div class="links">
        <p><a href="#">Forgot password?</a></p>
      </div>
    </div>
  </form>
</body>
</html>
