<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="viewcompany.aspx.cs" Inherits="job.company1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 20px;
        }

        .company-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .company-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            text-align: center;
            padding: 15px;
            transition: transform 0.3s ease, background 0.3s ease;
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }

        .company-card:hover {
            transform: scale(1.05);
            background: #f9f9f9;
        }

        .company-card img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 10px;
        }

        .company-card h3 {
            margin: 10px 0;
            font-size: 18px;
            color: #333;
        }

        /* View button style */
        .company-btn {
            display: inline-block;
            background: green;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s ease;
            position: relative;
            overflow: hidden;
        }

        .company-btn:hover {
            background: darkgreen;
        }

        /* Ripple animation for button */
        .company-btn:active {
            transform: scale(0.95);
        }

        .company-btn::after {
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

        .company-btn:active::after {
            transform: translate(-50%, -50%) scale(15);
            opacity: 0;
        }
    </style>

    <script>
        // Delay redirect so animation is visible
        function animateAndRedirect(button, url) {
            button.classList.add("clicked");
            setTimeout(function () {
                window.location.href = url;
            }, 400); // 0.4s delay for animation
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:imca22ConnectionString %>" 
        SelectCommand="SELECT [cimage], [name] FROM [company2]"></asp:SqlDataSource>

    <div class="company-container">
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" RepeatDirection="Horizontal" RepeatColumns="4">
            <ItemTemplate>
                <div class="company-card">
                    <asp:Image ID="Image1" runat="server" 
                        ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("cimage")) %>' 
                        AlternateText="Company Logo" />

                    <h3><%# Eval("name") %></h3>

                    <asp:Button ID="Button1" runat="server" Text="View" CssClass="company-btn"
                        OnClientClick='<%# "animateAndRedirect(this, \"viewcompany.aspx?name=" + Eval("name") + "\"); return false;" %>' />
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
