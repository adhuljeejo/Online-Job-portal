<%@ Page Title="Applied Job Details" Language="C#" MasterPageFile="~/menu.Master" AutoEventWireup="true" CodeBehind="applydetails.aspx.cs" Inherits="job.applydetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .grid-container {
            max-width: 1000px;
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            font-family: Arial, sans-serif;
        }

        h2 {
            text-align: center;
            color: #1976d2;
            margin-bottom: 20px;
        }

        .styled-gridview {
            width: 100%;
            border-collapse: collapse;
            color: black; /* Make all text black by default */
        }

        .styled-gridview th,
        .styled-gridview td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
            color: black; /* Ensure text color is black in both headers and cells */
        }

        .styled-gridview th {
            background-color: #1976d2;
            color: black; /* You can change this to white if preferred */
        }

        .styled-gridview tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="grid-container">
        <h2>Applied Job Details</h2>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="styled-gridview" GridLines="None">
            <Columns>
                <asp:BoundField DataField="title" HeaderText="Job Title" />
                <asp:BoundField DataField="company" HeaderText="Company" />
                <asp:BoundField DataField="location" HeaderText="Location" />
                <asp:BoundField DataField="qualification" HeaderText="Qualification" />
                <asp:BoundField DataField="experience" HeaderText="Experience" />
                <asp:BoundField DataField="username" HeaderText="Username" />
                <asp:BoundField DataField="applieddate" HeaderText="Applied On" DataFormatString="{0:dd-MM-yyyy}" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
