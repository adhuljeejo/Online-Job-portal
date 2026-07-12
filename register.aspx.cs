using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            MainClass r1 = new MainClass();
            string email = TextBox2.Text.Trim(); // Example: your email textbox
            string phone = TextBox3.Text.Trim();
            string username = TextBox4.Text;
            // 🔹 Check if email already exists
            if (r1.CheckEmailExists(email))
            {
                // Email exists — show alert or label
                Response.Write("<script>alert('Email already exists. Please use a different email.');</script>");
                return;
            }
            else if (r1.CheckEmailPhone(phone))
            {
                // Email exists — show alert or label
                Response.Write("<script>alert('Phone already exists. Please use a different phone.');</script>");
                return;
            }
            else if (r1.CheckEmailUsername(username))
            {
                // Email exists — show alert or label
                Response.Write("<script>alert('Username already exists. Please use a different username.');</script>");
                return;
            }
            else
            {
                r1.insertregister(TextBox4.Text, TextBox5.Text, TextBox2.Text, TextBox3.Text);
                Response.Redirect("login.aspx");
            }
        }   
    }
}