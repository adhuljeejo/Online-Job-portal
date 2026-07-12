<%@ Page Title="" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="datereport.aspx.cs" Inherits="job.datereport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: black;
            margin: 0;
            padding: 0;
        }

        .auto-style1 {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 15px;
        }

        .auto-style2, .auto-style3 {
            padding: 12px 15px;
            text-align: right;
            vertical-align: top;
            width: 122px;
        }

        .auto-style4 {
            padding: 12px 15px;
            vertical-align: top;
        }
        /* Fix for white text labels (Date, Category) */
        .auto-style2, .auto-style3, .auto-style4, label, span, td {
            color: black !important;
        }
        /* Make Date and Category labels white, but keep table content black */
.auto-style2, .auto-style3 {
    color: white !important;
}

/* Keep Repeater table content black */
.report-table th, 
.report-table td {
    color: black !important;
}


        .styled-input, .styled-dropdown {
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            width: 250px;
            font-size: 16px;
            transition: all 0.3s;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);
        }

        .styled-input:focus, .styled-dropdown:focus {
            border-color: #4361ee;
            outline: none;
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.2);
        }

        .styled-button {
            background-color: #4361ee;
            color: black;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .styled-button:hover {
            background-color: #3a56d4;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        /* ✅ Responsive Report Table */
        .report-container {
            width: 100%;
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
            margin-top: 15px;
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        .report-table thead {
            background-color: #4361ee;
            color: white;
        }

        .report-table th, .report-table td {
            padding: 12px 15px;
            text-align: left;
            font-size: 15px;
        }

        .report-table tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .report-table tbody tr:hover {
            background-color: #e9f0ff;
            transition: background 0.3s;
        }

        .report-table th {
            font-weight: 600;
            text-transform: capitalize;
        }

        .section-divider {
            height: 1px;
            margin: 30px 0;
        }

        .section-title {
            color: black;
            font-weight: 600;
            margin-bottom: 15px;
            padding-bottom: 5px;
            border-bottom: 2px solid #4895ef;
            display: inline-block;
        }

        /* 📱 Mobile adjustments */
        @media (max-width: 768px) {
            .styled-input, .styled-dropdown {
                width: 100%;
            }
            .auto-style3, .auto-style2 {
                text-align: left;
                width: auto;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4"><span class="section-title">Reports</span></td>
        </tr>

        <tr>
            <td class="auto-style3">Date</td>
            <td class="auto-style4">
                <asp:TextBox ID="TextBox1" runat="server" TextMode="Date" CssClass="styled-input"></asp:TextBox>
            </td>
        </tr>

        <tr>
            <td></td>
            <td class="auto-style4">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Generate Report" CssClass="styled-button" />
            </td>
        </tr>

        <tr>
            <td></td>
            <td class="auto-style4">
                <div class="report-container">
                    <asp:Repeater ID="Repeater1" runat="server">
                        <HeaderTemplate>
                            <table class="report-table">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>Job Title</th>
                                        <th>Company</th>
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
                                <td><%# Eval("applieddate") %></td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                </tbody>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </div>
            </td>
        </tr>

        <tr>
            <td colspan="2" class="section-divider"></td>
        </tr>

        <tr>
            <td class="auto-style3">Category</td>
            <td class="auto-style4">
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="styled-dropdown"></asp:DropDownList>
            </td>
        </tr>

        <tr>
            <td></td>
            <td class="auto-style4">
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Generate Report" CssClass="styled-button" />
            </td>
        </tr>

        <tr>
            <td></td>
            <td class="auto-style4">
                <div class="report-container">
                    <asp:Repeater ID="Repeater2" runat="server">
                        <HeaderTemplate>
                            <table class="report-table">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>Job Title</th>
                                        <th>Company</th>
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
                                <td><%# Eval("applieddate") %></td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                </tbody>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </div>
            </td>
        </tr>
    </table>
</asp:Content>