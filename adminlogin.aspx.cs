using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class login3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            MainClass ma = new MainClass();
            /*int ad = ma.getuserad(TextBox1.Text, TextBox2.Text);
            if (ad == 1)
            {
                Session["username"] = TextBox1.Text;
                Response.Redirect("jobpost.aspx");
            }
            else
            {
            }*/
            if(TextBox1.Text=="Admin" && TextBox2.Text=="admin")
            {
                Response.Redirect("jobpost.aspx");
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Incorrect username and password!');", true);
            }

        }
    }
}
    
