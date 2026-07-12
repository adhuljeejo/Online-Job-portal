<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="admincompany.aspx.cs" Inherits="job.company" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- ✅ Include Bootstrap (if not already included in master page) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-container {
            max-width: 950px;
            margin: 30px auto;
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        .form-title {
            text-align: center;
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 25px;
            color: #333;
        }
        .form-label {
            font-weight: 500;
            color: #444;
        }
        .btn-primary {
            border-radius: 25px;
            padding: 8px 30px;
        }
        .table-container {
            margin-top: 40px;
        }
        .table th {
            background-color: #212529;
            color: #fff;
            text-align: center;
        }
        .table td {
            vertical-align: middle;
            text-align: center;
        }
        .action-btn {
            border-radius: 20px;
            padding: 5px 15px;
        }
        .validation-error {
            font-size: 0.9em;
            color: red;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <h2 class="form-title">Manage Companies</h2>

        <div class="row g-3">
            <!-- Company Name -->
            <div class="col-md-6">
                <label class="form-label">Company Name</label>
                <asp:TextBox ID="TextBox3" CssClass="form-control" runat="server" ValidationGroup="submit"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox3"
                    CssClass="validation-error"
                    ErrorMessage="* Company name is required"
                    ValidationGroup="submit"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegexCompanyName" runat="server"
                    ControlToValidate="TextBox3"
                    CssClass="validation-error"
                    ErrorMessage="* Only letters are allowed"
                    ValidationExpression="^[A-Za-z\s]+$"
                    ValidationGroup="submit"></asp:RegularExpressionValidator>
            </div>

            <!-- Company Image -->
            <div class="col-md-6">
                <label class="form-label">Company Image</label>
                <asp:FileUpload ID="FileUpload1" CssClass="form-control" runat="server" ValidationGroup="submit" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="FileUpload1"
                    CssClass="validation-error"
                    ErrorMessage="* Please upload an image"
                    ValidationGroup="submit"></asp:RequiredFieldValidator>
                <div class="mt-2">
                    <asp:Image ID="Image3" runat="server" Height="100px" Width="100px" CssClass="border rounded" />
                </div>
            </div>

            <!-- Location -->
            <div class="col-md-6">
                <label class="form-label">Company Location</label>
                <asp:TextBox ID="TextBox1" CssClass="form-control" runat="server" ValidationGroup="submit"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                    ControlToValidate="TextBox1"
                    CssClass="validation-error"
                    ErrorMessage="* Location is required"
                    ValidationGroup="submit"></asp:RequiredFieldValidator>
            </div>

            <!-- Email -->
            <div class="col-md-6">
                <label class="form-label">Company Email</label>
                <asp:TextBox ID="TextBox4" CssClass="form-control" runat="server" TextMode="Email" ValidationGroup="submit"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                    ControlToValidate="TextBox4"
                    CssClass="validation-error"
                    ErrorMessage="* Email is required"
                    ValidationGroup="submit"></asp:RequiredFieldValidator>
            </div>

            <!-- Submit Button -->
            <div class="col-12 text-center mt-3">
                <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn btn-primary"
                    OnClick="Button1_Click" ValidationGroup="submit" />
            </div>
        </div>

        <!-- Company List -->
        <div class="table-container">
            <h4 class="mb-3">Company Details</h4>

            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table id="example" class="table table-striped table-bordered align-middle">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Image</th>
                                <th>Location</th>
                                <th>Email</th>
                                <th>Update</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>

                <ItemTemplate>
                    <tr>
                        <td><%# Eval("name") %></td>
                        <td>
                            <asp:Image ID="Image2" runat="server" Height="60px" Width="90px"
                                ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("cimage")) %>'
                                CssClass="rounded" />
                        </td>
                        <td><%# Eval("location") %></td>
                        <td><%# Eval("email") %></td>
                        <td>
                            <asp:Button ID="btn_edit" runat="server" Text="Edit"
                                CssClass="btn btn-warning btn-sm action-btn"
                                OnClick="btn_edit_Click"
                                CommandName='<%# Eval("companyid") %>'
                                CausesValidation="False" />
                        </td>
                        <td>
                            <asp:Button ID="btn_delete" runat="server" Text="Delete"
                                CssClass="btn btn-danger btn-sm action-btn"
                                OnClick="btn_delete_Click"
                                CommandName='<%# Eval("companyid") %>'
                                CausesValidation="False" />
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

    <!-- ✅ DataTables -->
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
                buttons: ['copy', 'csv', 'excel', 'pdf', 'print']
            });
        });
    </script>
</asp:Content>
