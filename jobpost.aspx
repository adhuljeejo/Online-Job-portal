<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="jobpost.aspx.cs" Inherits="job.job_post" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- ✅ Bootstrap 5 (if not already in master page) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-container {
            max-width: 1000px;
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
        .validation-error {
            font-size: 0.9em;
            color: red;
        }
        .table th {
            background-color: #212529;
            color: #fff;
            text-align: center;
        }
        .table td {
            text-align: center;
            vertical-align: middle;
        }
        .action-btn {
            border-radius: 20px;
            padding: 5px 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <h2 class="form-title">Post a New Job</h2>

        <div class="row g-3">
            <!-- Title -->
            <div class="col-md-6">
                <label class="form-label">Title</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" Placeholder="Enter job title"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="TextBox1"
                    ErrorMessage="* Title is required" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revTitle" runat="server" ControlToValidate="TextBox1"
                    ValidationExpression="^[A-Za-z\s]+$"
                    ErrorMessage="* Title can contain only letters and spaces" CssClass="validation-error"></asp:RegularExpressionValidator>
            </div>

            <!-- Company -->
            <div class="col-md-6">
                <label class="form-label">Company</label>
                <asp:DropDownList ID="DropDownList2" CssClass="form-select" runat="server">
                    <asp:ListItem Text="Select" Value="" />
                    <asp:ListItem>Amazon</asp:ListItem>
                    <asp:ListItem>Flipkart</asp:ListItem>
                    <asp:ListItem>Meesho</asp:ListItem>
                    <asp:ListItem>Aster Medcity</asp:ListItem>
                    <asp:ListItem>Rajagiri</asp:ListItem>
                    <asp:ListItem>Muthoot Fincorp</asp:ListItem>
                    <asp:ListItem>South Indian Bank</asp:ListItem>
                    <asp:ListItem>HDFC</asp:ListItem>
                    <asp:ListItem>MES College</asp:ListItem>
                    <asp:ListItem>Horizon Public School</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCompany" runat="server" ControlToValidate="DropDownList2" InitialValue=""
                    ErrorMessage="* Select a company" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Description -->
            <div class="col-md-12">
                <label class="form-label">Description</label>
                <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" Placeholder="Job description..."></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="TextBox6"
                    ErrorMessage="* Description is required" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Location -->
            <div class="col-md-6">
                <label class="form-label">Location</label>
                <asp:DropDownList ID="DropDownList3" CssClass="form-select" runat="server">
                    <asp:ListItem Text="Select" Value="" />
                    <asp:ListItem>Delhi</asp:ListItem>
                    <asp:ListItem>Mumbai</asp:ListItem>
                    <asp:ListItem>Kochi</asp:ListItem>
                    <asp:ListItem>Chennai</asp:ListItem>
                    <asp:ListItem>Kozhikode</asp:ListItem>
                    <asp:ListItem>Malappuram</asp:ListItem>
                    <asp:ListItem>Lucknow</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="DropDownList3" InitialValue=""
                    ErrorMessage="* Select a location" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Qualification -->
            <div class="col-md-6">
                <label class="form-label">Qualification</label>
                <asp:DropDownList ID="DropDownList1" CssClass="form-select" runat="server">
                    <asp:ListItem Text="Select" Value="" />
                    <asp:ListItem>Plustwo</asp:ListItem>
                    <asp:ListItem>Degree</asp:ListItem>
                    <asp:ListItem>Diploma</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvQualification" runat="server" ControlToValidate="DropDownList1" InitialValue=""
                    ErrorMessage="* Select qualification" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Job Type -->
            <div class="col-md-6">
                <label class="form-label">Job Type</label>
                <asp:DropDownList ID="DropDownList4" CssClass="form-select" runat="server">
                    <asp:ListItem Text="Select" Value="" />
                    <asp:ListItem>Fulltime</asp:ListItem>
                    <asp:ListItem>Parttime</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvJobType" runat="server" ControlToValidate="DropDownList4" InitialValue=""
                    ErrorMessage="* Select job type" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Category -->
            <div class="col-md-6">
                <label class="form-label">Category</label>
                <asp:DropDownList ID="DropDownList5" CssClass="form-select" runat="server"></asp:DropDownList>
            </div>

            <!-- Salary -->
            <div class="col-md-6">
                <label class="form-label">Min. Salary</label>
                <asp:TextBox ID="TextBox8" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvSalary" runat="server" ControlToValidate="TextBox8"
                    ErrorMessage="* Salary required" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revSalary" runat="server" ControlToValidate="TextBox8"
                    ValidationExpression="^\d+$" ErrorMessage="* Salary must be numeric" CssClass="validation-error"></asp:RegularExpressionValidator>
            </div>

            <!-- Experience -->
            <div class="col-md-6">
                <label class="form-label">Experience</label>
                <asp:TextBox ID="TextBox10" runat="server" CssClass="form-control" Placeholder="e.g., 1yrs, 2yrs-5yrs, Freshers"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvExperience" runat="server" ControlToValidate="TextBox10"
                    ErrorMessage="* Experience required" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revExperiencePattern" runat="server" ControlToValidate="TextBox10"
                    ValidationExpression="^(Freshers|[1-9]\d*yrs(-[1-9]\d*yrs)?)$"
                    ErrorMessage="* Enter valid experience (e.g., 1yrs, 2yrs-5yrs, Freshers)" CssClass="validation-error"></asp:RegularExpressionValidator>
            </div>

            <!-- PostedAt -->
            <div class="col-md-6">
                <label class="form-label">Posted Date</label>
                <asp:TextBox ID="TextBox5" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPostedAt" runat="server" ControlToValidate="TextBox5"
                    ErrorMessage="* Posted date required" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>

            <!-- Deadline -->
            <div class="col-md-6">
                <label class="form-label">Deadline</label>
                <asp:TextBox ID="TextBox11" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDeadline" runat="server" ControlToValidate="TextBox11"
                    ErrorMessage="* Deadline required" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvDates" runat="server" ControlToValidate="TextBox11"
                    ControlToCompare="TextBox5" Operator="GreaterThanEqual" Type="Date"
                    ErrorMessage="* Deadline must be after PostedAt" CssClass="validation-error"></asp:CompareValidator>
            </div>

            <!-- Submit -->
            <div class="col-12 text-center mt-3">
                <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn btn-primary" OnClick="Button1_Click" />
            </div>
        </div>

        <!-- Repeater for Job List -->
        <div class="mt-5">
            <h4>Job Listings</h4>
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table id="example" class="table table-striped table-bordered mt-3 align-middle">
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Description</th>
                                <th>Company</th>
                                <th>Location</th>
                                <th>Qualification</th>
                                <th>Job Type</th>
                                <th>Category</th>
                                <th>Salary</th>
                                <th>Experience</th>
                                <th>Posted Date</th>
                                <th>Deadline</th>
                                <th>Update</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>

                <ItemTemplate>
                    <tr>
                        <td><%# Eval("title") %></td>
                        <td><%# Eval("description") %></td>
                        <td><%# Eval("company") %></td>
                        <td><%# Eval("location") %></td>
                        <td><%# Eval("qualification") %></td>
                        <td><%# Eval("jobtype") %></td>
                        <td><%# Eval("cid") %></td>
                        <td><%# Eval("salary") %></td>
                        <td><%# Eval("experience") %></td>
                        <td><%# Eval("postedate") %></td>
                        <td><%# Eval("deadline") %></td>
                        <td>
                            <asp:Button ID="btn_edit" runat="server" Text="Edit" CssClass="btn btn-warning btn-sm action-btn"
                                OnClick="btn_edit_Click" CommandName='<%# Eval("jobid") %>' CausesValidation="false" />
                        </td>
                        <td>
                            <asp:Button ID="btn_delete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm action-btn"
                                OnClick="btn_delete_Click" CommandName='<%# Eval("jobid") %>' CausesValidation="false" />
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
