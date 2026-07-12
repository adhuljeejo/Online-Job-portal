using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class admin_logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnConfirmLogout_Click(object sender, EventArgs e)
        {
            // Clear session
            Session.Clear();
            Session.Abandon();

            // Clear authentication cookie if exists
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
            }

            // Redirect to login page
            Response.Redirect("adminlogin.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Redirect back to home or previous page
            if (Request.UrlReferrer != null)
            {
                Response.Redirect("jobpost.aspx");
            }
            else
            {
                Response.Redirect("adminlogin.aspx");
            }
        }
    }
    }
