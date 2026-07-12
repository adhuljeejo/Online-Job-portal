<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="job.category" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="https://cdn.datatables.net/buttons/2.4.1/css/buttons.dataTables.min.css" rel="stylesheet" />

    <style>
        .page-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 40px;
        }

        .card {
            background-color: #ffffff;
            width: 600px;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .card h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            font-weight: 500;
            color: #333;
            display: block;
            margin-bottom: 6px;
        }

        .input-box {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .viewbtn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .viewbtn:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        .error {
            color: red;
            font-size: 12px;
        }

        .table-container {
            margin-top: 40px;
            width: 90%;
            margin-left: auto;
            margin-right: auto;
        }

        table.dataTable {
            width: 100% !important;
            border-radius: 8px;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="page-container">
        <div class="card">
            <h2>📁 Add New Category</h2>

            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />

            <div class="form-group">
                <label>Category Name</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="input-box"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox1" ErrorMessage="Category name is required"
                    CssClass="error" ValidationGroup="SubmitGroup"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Description</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="input-box"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="TextBox2" ErrorMessage="Description is required"
                    CssClass="error" ValidationGroup="SubmitGroup"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Upload Image</label>
                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="input-box" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                    ControlToValidate="FileUpload1" InitialValue=""
                    ErrorMessage="Please upload an image"
                    CssClass="error" ValidationGroup="SubmitGroup"></asp:RequiredFieldValidator>
                <br />
                <asp:Image ID="Image2" runat="server" Width="150px" Height="100px" />
            </div>

            <div class="form-group" style="text-align:center;">
                <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="viewbtn"
                    OnClick="Button1_Click" ValidationGroup="SubmitGroup" />
            </div>
        </div>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table id="example" class="display nowrap">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Description</th>
                                <th>Image</th>
                                <th>Update</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>

                <ItemTemplate>
                    <tr>
                        <td><%# Eval("cname") %></td>
                        <td><%# Eval("description") %></td>
                        <td>
                            <asp:Image ID="Image1" runat="server" Height="70px" Width="120px"
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("imgbyte")) %>' />
                        </td>
                        <td>
                            <asp:Button ID="btn_edit" runat="server" Text="Edit"
                                CommandName='<%# Eval("cid") %>' OnClick="btn_edit_Click"
                                CssClass="viewbtn" CausesValidation="false" />
                        </td>
                        <td>
                            <asp:Button ID="btn_delete" runat="server" Text="Delete"
                                CommandName='<%# Eval("cid") %>' OnClick="btn_delete_Click"
                                CssClass="viewbtn" CausesValidation="false" />
                        </td>
                    </tr>
                </ItemTemplate>

                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- ✅ DataTable Scripts -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/dataTables.buttons.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.html5.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.print.min.js"></script>

    <script>
        $(document).ready(function () {
            $('#example').DataTable({
                dom: 'Bfrtip',
                buttons: ['copy', 'csv', 'excel', 'pdf', 'print'],
                responsive: true
            });
        });
    </script>

</asp:Content>
