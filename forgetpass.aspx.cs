using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace job
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString);

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string oldPassword = txtOldPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();

            if (username == "" || oldPassword == "" || newPassword == "")
            {
                lblError.Text = "Please fill all fields.";
                return;
            }

            // ✅ Check if old password is correct
            SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM register2 WHERE username=@u AND password=@p", con);
            cmdCheck.Parameters.AddWithValue("@u", username);
            cmdCheck.Parameters.AddWithValue("@p", oldPassword);
            con.Open();
            int count = (int)cmdCheck.ExecuteScalar();
            con.Close();

            if (count == 1)
            {
                // ✅ Update new password
                SqlCommand cmdUpdate = new SqlCommand("UPDATE register2 SET password=@newpass WHERE username=@u", con);
                cmdUpdate.Parameters.AddWithValue("@newpass", newPassword);
                cmdUpdate.Parameters.AddWithValue("@u", username);
                con.Open();
                cmdUpdate.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "Password changed successfully!";
                lblError.Text = "";
            }
            else
            {
                lblError.Text = "Incorrect username or old password!";
                lblMessage.Text = "";
            }
        }
    }
}
