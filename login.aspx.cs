using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            MainClass mc = new MainClass();
            int a = mc.getuser(TextBox1.Text, TextBox2.Text);
            if (a == 1)
            {
                Session["username"] = TextBox1.Text;
                Response.Redirect("home.aspx");
            }
            else
            {
                Session["username"] = TextBox1.Text;
               
            }
            
        }

        protected void ButtonHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("home.aspx");
        }
    }
}