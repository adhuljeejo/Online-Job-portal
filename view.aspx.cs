using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace job
{
    public partial class Application : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass m = new MainClass();
            DataList1.DataSource = m.viewcatitem();
            DataList1.DataBind();
            MainClass mc = new MainClass();
            DataTable dt = new DataTable();
            dt = mc.getrid(Session["username"]?.ToString());
            string rid = dt.Rows[0]["rid"].ToString();
            Session["rid"] = rid;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            String b = ((LinkButton)(sender)).CommandArgument.ToString();
            Session["cid"] = b;
            Response.Redirect("apply.aspx?cid=" + b);
        }
    }
}