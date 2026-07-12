
using System;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI;

namespace job
{
    public partial class profilecu : System.Web.UI.Page
    {
        MainClass obj = new MainClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["username"] != null)
                    LoadUserProfile();
                else
                    Response.Redirect("Login.aspx");
            }
        }

        private void LoadUserProfile()
        {
            string username = Session["username"].ToString();
            DataTable dt = obj.GetUserByusername(username);
            if (dt.Rows.Count > 0)
            {
                Label1.Text = dt.Rows[0]["username"].ToString();
                TextBox1.Text = dt.Rows[0]["email"].ToString();
                txtContact.Text = dt.Rows[0]["phone"].ToString();

               
            }
        }

        protected void btnTogglePassword_Click(object sender, EventArgs e)
        {
            Response.Redirect("forgetpass.aspx");

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {

            string username = Session["username"]?.ToString();
            if (string.IsNullOrEmpty(username))
            {
                lblMessage.Text = "Session expired. Please log in again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            bool updated = obj.updateprofile(username, TextBox1.Text, txtContact.Text);

            if (updated)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Profile updated successfully!";
                LoadUserProfile();
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Profile update failed.";
            }
        }


    }
}

