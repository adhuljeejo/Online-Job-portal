<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="view.aspx.cs" Inherits="job.Application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            background: url('your-background.jpg') no-repeat center center/cover;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        .menu-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            padding: 20px;
        }

        .menu-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(8px);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            transition: transform 0.3s ease, background 0.3s ease;
            text-align: center;
            color: white;
            padding: 15px;
        }

        .menu-card:hover {
            transform: scale(1.05);
            background: rgba(255, 255, 255, 0.2);
        }

        .menu-card img {
            width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 10px;
        }

        .menu-card h3 {
            margin: 10px 0 5px;
            font-size: 18px;
        }

        .menu-card p {
            margin: 5px 0 15px;
            font-size: 14px;
            color: #ddd;
        }

        /* Button design + animation */
        .aspNet-LinkButton {
            display: inline-block;
            background: green;
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            margin-bottom: 15px;
            cursor: pointer;
            transition: transform 0.2s ease, background 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .aspNet-LinkButton:hover {
            background: darkgreen;
        }

        .aspNet-LinkButton:active {
            transform: scale(0.95);
        }

        .aspNet-LinkButton::after {
            content: "";
            position: absolute;
            width: 10px;
            height: 10px;
            background: rgba(255, 255, 255, 0.5);
            border-radius: 50%;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%) scale(0);
            transition: transform 0.4s ease-out;
        }

        .aspNet-LinkButton:active::after {
            transform: translate(-50%, -50%) scale(15);
            opacity: 0;
        }
    </style>

    <script>
        // Delay redirect to show animation
        function animateAndRedirect(link, url) {
            link.classList.add("clicked");
            setTimeout(function () {
                window.location.href = url;
            }, 400); // 0.4s delay for animation
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="menu-container">
        <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" CellPadding="5" CellSpacing="20" BorderStyle="None" GridLines="None" Width="100%">
            <ItemTemplate>
                <div class="menu-card">
                    <asp:Image ID="Image1" runat="server" 
                        ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("imgbyte")) %>'
                        AlternateText="Image not available" />

                    <h3><%# Eval("cname") %></h3>
                    <p><%# Eval("description") %></p>

                    <asp:LinkButton ID="LinkButton1" runat="server"
                        CssClass="aspNet-LinkButton"
                         CommandArgument='<%# Eval("cid") %>' OnClick="LinkButton1_Click">
                        View
                    </asp:LinkButton>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
