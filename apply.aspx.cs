using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class apply : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass m = new MainClass();
            String cid = Request.QueryString["cid"]?.ToString();
            // string ab = Session["language"].ToString();
            DataList1.DataSource = m.viewapplyitem(cid);
            DataList1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {

            string jobid = ((LinkButton)sender).CommandArgument;
            Session["jobid"]=jobid;
            int rid = Convert.ToInt32(Session["rid"]);  // User ID from session
            string status = "Pending";

            MainClass m = new MainClass();

            // Optional: Check if already applied
            bool success = m.InsertAppliedJob(rid, Convert.ToInt32(jobid), status);

            if (success)
            {
                // Redirect to details
                Response.Redirect("application.aspx?jobid=" + jobid);
            }
            else
            {
                // Show an error message (optional)
                Response.Write("<script>alert('You have already applied to this job.');</script>");
            }
        }
    }
}