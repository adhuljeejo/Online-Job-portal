<%@ Page Title="" Language="C#" MasterPageFile="~/job2.Master" AutoEventWireup="true" CodeBehind="employer.aspx.cs" Inherits="job.jobseeker" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
        }
        .auto-style3 {
            height: 23px;
        }
        .auto-style4 {
            height: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style3">Employer </td>
            <td class="auto-style3"></td>
        </tr>
        <tr>
            <td>Fullname</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="enter the  full name" ValidationExpression="[A-Z a-z]*$" ValidationGroup="submit"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td>Email</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Usertype</td>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server">
                    <asp:ListItem>staff</asp:ListItem>
                    <asp:ListItem>Jobseeker</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
            <tr>
                <td class="auto-style2">profilephoto</td>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                    <asp:Image ID="Image2" runat="server" Height="91px" Width="188px" />
                </td>
            </tr>
      
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style4"></td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="submit" ValidationGroup="submit" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    
 
        </table>

                <asp:Repeater ID="Repeater1" runat="server">
                       <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                            <tr>
                                
                                <th>Fullname</th>
                                <th>Email</th>
                                 <th>Usertype</th>
                                 <th>profilephoto</th>
                                <th>Update</th>
                                <th>Delete</th>

                            </tr>
                                </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr> 
                            <td><%# Eval("fullname")%></td>
                             <td><%# Eval("email") %></td>
                            <td><%# Eval("Usertype") %></td>
                             <td><asp:Image ID="Image1" runat="server" Height="70px" ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("imgbyte"),0,((byte[])Eval("imgbyte")).Length) %>' Width="124px" /></td>
                         <td>  
                                <asp:Button ID="Button1" OnClick="btn_edit_Click" CommandName='<%# Eval("userid") %>' runat="server" Text="Edit"  />
                         </td>
                            <td>
                                <asp:Button ID="btn_delete" OnClick="btn_delete_Click"  CommandName='<%# Eval("userid") %>' runat="server" Text="Delete"  />

                            </td>
                               </tr>  
                    </ItemTemplate>
                    <FooterTemplate>
                        </tbody>
                        </table>
                    </FooterTemplate>
  </asp:Repeater>      
        <script src="datatable/js/code.jquery.com_jquery-3.7.0.js"></script>
        <script src="datatable/js/cdn.datatables.net_1.13.6_js_jquery.dataTables.min.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_dataTables.buttons.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_jszip_3.10.1_jszip.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_pdfmake.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_vfs_fonts.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.html5.min.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.print.min.js"></script>

   <script>
       $(document).ready(function () {
           $('#example').DataTable({
               dom: 'Bfrtip',
               buttons: [
                   'copy', 'csv', 'excel', 'pdf', 'print'
               ]
           });
       });
   </script> 
    </asp:Content>