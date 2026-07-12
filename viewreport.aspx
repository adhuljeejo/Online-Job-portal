<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="viewreport.aspx.cs" Inherits="job.viewreport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        .page-container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .page-title {
            font-size: 26px;
            font-weight: 600;
            color: #2d2d2d;
            border-bottom: 3px solid #4361ee;
            display: inline-block;
            margin-bottom: 25px;
        }

        .report-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 25px 30px;
            margin-bottom: 40px;
            transition: 0.3s ease;
        }

        .report-card:hover {
            transform: translateY(-2px);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: 500;
            display: block;
            margin-bottom: 8px;
            color: #555;
        }

        .styled-input, .styled-dropdown {
            width: 100%;
            max-width: 300px;
            padding: 10px 14px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .styled-input:focus, .styled-dropdown:focus {
            border-color: #4361ee;
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.2);
            outline: none;
        }

        .styled-button {
            background-color: #4361ee;
            color: white;
            border: none;
            padding: 10px 22px;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .styled-button:hover {
            background-color: #364fc7;
            box-shadow: 0 3px 6px rgba(0,0,0,0.15);
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        }

        .report-table th {
            background-color: #4361ee;
            color: #fff;
            padding: 12px 15px;
            text-align: left;
        }

        .report-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #eaeaea;
        }

        .report-table tr:nth-child(even) {
            background-color: #f8f9fc;
        }

        .report-table tr:hover {
            background-color: #edf2ff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <h2 class="page-title">Reports Dashboard</h2>

        <!-- 🔹 Report by Date -->
        <div class="report-card">
            <h3 style="color:#4361ee; margin-bottom:15px;">Generate Report by Date</h3>
            <div class="form-group">
                <label for="TextBox1">Select Date:</label>
                <asp:TextBox ID="TextBox1" runat="server" TextMode="Date" CssClass="styled-input"></asp:TextBox>
            </div>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Generate Report" CssClass="styled-button" />

            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Category</th>
                                <th>Job Title</th>
                                <th>Company</th>
                                <th>Username</th>
                                <th>Applied On</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("cname") %></td>
                        <td><%# Eval("title") %></td>
                        <td><%# Eval("company") %></td>
                        <td><%# Eval("username") %></td>
                        <td><%# Eval("applieddate") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>

        <!-- 🔹 Report by Category -->
        <div class="report-card">
            <h3 style="color:#4361ee; margin-bottom:15px;">Generate Report by Category</h3>
            <div class="form-group">
                <label for="DropDownList1">Select Category:</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="styled-dropdown"></asp:DropDownList>
            </div>
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Generate Report" CssClass="styled-button" />

            <asp:Repeater ID="Repeater2" runat="server">
                <HeaderTemplate>
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Category</th>
                                <th>Job Title</th>
                                <th>Company</th>
                                <th>Username</th>
                                <th>Applied On</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("cname") %></td>
                        <td><%# Eval("title") %></td>
                        <td><%# Eval("company") %></td>
                        <td><%# Eval("username") %></td>
                        <td><%# Eval("applieddate") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
