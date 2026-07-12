using System;
using System.Data;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class applydetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string cid = Request.QueryString["jobid"];
                if (!string.IsNullOrEmpty(cid))
                {
                    MainClass m = new MainClass();
                    DataTable dt = m.LoadJobDetails(cid);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }
    }
}