<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="admin logout.aspx.cs" Inherits="job.admin_logout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        
        .logout-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 40px;
            text-align: center;
            width: 90%;
            max-width: 450px;
            animation: fadeIn 0.5s ease-out;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .logout-icon {
            font-size: 64px;
            color: #ff6b6b;
            margin-bottom: 20px;
        }
        
        h2 {
            color: #333;
            margin-bottom: 15px;
            font-weight: 600;
        }
        
        p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 25px;
        }
        
        .button-container {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 20px;
        }
        
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-logout {
            background: #ff6b6b;
            color: white;
        }
        
        .btn-logout:hover {
            background: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 82, 82, 0.3);
        }
        
        .btn-cancel {
            background: #e9ecef;
            color: #495057;
        }
        
        .btn-cancel:hover {
            background: #dee2e6;
            transform: translateY(-2px);
        }
        
        .countdown {
            margin-top: 20px;
            color: #888;
            font-size: 14px;
        }
        
        .progress-bar {
            height: 5px;
            background: #e9ecef;
            border-radius: 3px;
            margin-top: 10px;
            overflow: hidden;
        }
        
        .progress {
            height: 100%;
            background: #4caf50;
            width: 100%;
            animation: progressAnimation 5s linear forwards;
        }
        
        @keyframes progressAnimation {
            0% { width: 100%; }
            100% { width: 0%; }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="logout-container">
        <div class="logout-icon">👋</div>
        <h2>Logout from Your Account</h2>
        <p>Are you sure you want to logout? You'll need to sign in again to access your account.</p>
        
        
            <div class="button-container">
                <asp:Button ID="btnConfirmLogout" runat="server" Text="Yes, Logout" CssClass="btn btn-logout" OnClick="btnConfirmLogout_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-cancel" OnClick="btnCancel_Click" />
            </div>
       
        
        <div class="countdown" id="countdown">Redirecting in 5 seconds...</div>
        <div class="progress-bar"><div class="progress"></div></div>
    </div>

    <script type="text/javascript">
        // Countdown timer for automatic redirect
        var seconds = 5;
        var countdownElement = document.getElementById('countdown');
        
        function updateCountdown() {
            seconds--;
            if (seconds >= 0) {
                countdownElement.textContent = 'Redirecting in ' + seconds + ' seconds...';
            } else {
                clearInterval(countdownInterval);
                // If user hasn't made a choice, automatically logout
                document.getElementById('<%= btnConfirmLogout.ClientID %>').click();
            }
        }
        
        var countdownInterval = setInterval(updateCountdown, 1000);
        
        // Cancel the automatic redirect if user interacts
        document.getElementById('<%= btnCancel.ClientID %>').addEventListener('click', function() {
            clearInterval(countdownInterval);
            countdownElement.textContent = 'Redirect cancelled';
            document.querySelector('.progress').style.animationPlayState = 'paused';
        });
        
        document.getElementById('<%= btnConfirmLogout.ClientID %>').addEventListener('click', function() {
            clearInterval(countdownInterval);
            countdownElement.textContent = 'Logging out...';
        });
    </script>
</asp:Content>
