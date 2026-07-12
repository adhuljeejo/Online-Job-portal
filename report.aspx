<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="job.report" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Applied Jobs Report</title>
    <style>
        /* Container */
        .report-container {
            max-width: 900px;
            margin: 30px auto;
            padding: 20px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            font-family: Arial, sans-serif;
        }

        /* Input and Button */
        .report-container input[type="text"] {
            padding: 10px;
            width: 250px;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin-right: 10px;
        }

        .report-container input[type="submit"] {
            padding: 10px 15px;
            background: #007bff;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            transition: 0.3s;
        }

        .report-container input[type="submit"]:hover {
            background: #0056b3;
        }

        /* Table */
        .report-container table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .report-container th,
        .report-container td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .report-container th {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
        }

        .report-container tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="report-container">
            <h2>Applied Jobs Report</h2>

            <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter date (yyyy-mm-dd)" TextMode="DateTime" />
            <asp:Button ID="Button1" runat="server" Text="Filter" OnClick="Button1_Click1" />

            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table>
                        <tr>
                            <th>Category</th>
                            <th>Job Title</th>
                            <th>Location</th>
                            <th>Company</th>
                            <th>Applied Date</th>
                        </tr>
                </HeaderTemplate>
                <ItemTemplate>
                        <tr>
                            <td><%# Eval("CategoryName") %></td>
                            <td><%# Eval("JobTitle") %></td>
                            <td><%# Eval("JobLocation") %></td>
                            <td><%# Eval("CompanyName") %></td>
                            <td><%# Eval("AppliedDate", "{0:yyyy-MM-dd}") %></td>
                        </tr>
                </ItemTemplate>
                <FooterTemplate>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>
