using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class job_post : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass po = new MainClass();
            {
                if (!IsPostBack)
                {
                    DataTable dt = po.category();
                    DropDownList5.DataSource = dt;
                    DropDownList5.DataTextField = "cname";  // 👈 column name to show in dropdown
                    DropDownList5.DataValueField = "cid";   // 👈 column name for value
                    DropDownList5.DataBind();
                    Repeater1.DataSource = po.jobpost1();
                    Repeater1.DataBind();
                }
            }
        }
           

        protected void Button1_Click(object sender, EventArgs e)
        {
            MainClass j1 = new MainClass();
            if (Button1.CommandName == "")
            {
                j1.insertjobpost(TextBox1.Text, TextBox6.Text,DropDownList2.SelectedValue,DropDownList3.SelectedValue, DropDownList1.SelectedValue, DropDownList4.SelectedValue,DropDownList5.SelectedValue ,TextBox8.Text, TextBox10.Text, Convert.ToDateTime(TextBox5.Text).ToString("yyyy-MM-dd"), Convert.ToDateTime(TextBox11.Text).ToString("yyyy-MM-dd"));
            }
            else
            {
              
           
                j1.updatejobpost(TextBox1.Text, TextBox6.Text,DropDownList2.SelectedValue,DropDownList3.SelectedValue, DropDownList1.SelectedValue, DropDownList4.SelectedValue, DropDownList5.SelectedValue, TextBox8.Text, TextBox10.Text, Convert.ToDateTime(TextBox5.Text).ToString("yyyy-MM-dd"), Convert.ToDateTime(TextBox11.Text).ToString("yyyy-MM-dd"),Button1.CommandName);
            }
            Session["title"] = TextBox1.Text;
            Session["company"] = DropDownList2.SelectedValue;
            Repeater1.DataSource = j1.jobpost1();
            Repeater1.DataBind();
        }

        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            DataTable  dt = new DataTable();
            dt = cls.getdetails(bt.CommandName);
            if (dt.Rows.Count > 0)
            {
                TextBox1.Text = dt.Rows[0]["title"].ToString();
                TextBox6.Text = dt.Rows[0]["description"].ToString();
                DropDownList2.SelectedValue=dt.Rows[0]["company"].ToString();
                DropDownList3.SelectedValue = dt.Rows[0]["location"].ToString();
                DropDownList1.SelectedValue = dt.Rows[0]["qualification"].ToString();
                DropDownList4.SelectedValue = dt.Rows[0]["jobtype"].ToString();
                TextBox8.Text = dt.Rows[0]["salary"].ToString();
                TextBox10.Text = dt.Rows[0]["experience"].ToString();
                TextBox5.Text = Convert.ToDateTime(dt.Rows[0]["postedate"].ToString()).ToString("yyyy-MM-dd");
                TextBox11.Text = Convert.ToDateTime(dt.Rows[0]["deadline"].ToString()).ToString("yyyy-MM-dd");
                Repeater1.DataSource = cls.jobpost1();
                Repeater1.DataBind();
                Button1.CommandName = dt.Rows[0]["jobid"].ToString();
            }
            Repeater1.DataSource = cls.jobpost1();
            Repeater1.DataBind();
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            cls.deletejobpost1(bt.CommandName);
            Repeater1.DataSource = cls.jobpost1();
            Repeater1.DataBind();
        }


        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void TextBox6_TextChanged(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {

        }
    }
}