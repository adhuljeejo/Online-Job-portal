using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass m = new MainClass();
            string username = Session["username"]?.ToString();

            // Redirect to login page if user is NOT logged in
            if (!string.IsNullOrEmpty(username))
            {
                DataTable dt = m.getrid(username);
                if (dt.Rows.Count > 0)
                {
                    string rid = dt.Rows[0]["rid"].ToString();
                    Session["rid"] = rid;
                }
            }
            else { }

            // Get rid for the logged-in user
           

            // dt = m.getcid(Session["cname"]?.ToString());
            //string cid= dt.Rows[0]["cid"].ToString();
            //Session["cid"] = cid;

            //string title = Session["title"]?.ToString();
            //string company = Session["company"]?.ToString();

            //dt = m.getjobid(title, company);
            //string jobid = dt.Rows[0]["jobid"].ToString();
            //Session["jobid"] = jobid;
        }


    }
}