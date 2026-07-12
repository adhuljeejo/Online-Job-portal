using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class company : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass cs = new MainClass();
            {
                if (!IsPostBack)
                {
                    Repeater1.DataSource = cs.company();
                    Repeater1.DataBind();
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
         
            MainClass j3 = new MainClass();
            byte[] cimage = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                cimage = new Byte[File.ContentLength];
                File.InputStream.Read(cimage, 0, File.ContentLength);

            }
            if (Button1.CommandName == "")
            {
                j3.insertcompany(TextBox3.Text, cimage, TextBox1.Text,TextBox4.Text);
            }
            else
            {

                if (cimage != null)
                {
                    j3.updatecompany(TextBox3.Text, cimage, TextBox1.Text, TextBox4.Text, Button1.CommandName);
                }
                else
                {
                    j3.updatecompany(TextBox3.Text, cimage, TextBox1.Text, TextBox4.Text, Button1.CommandName);
                }
            }
        }
        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            DataTable Dt = new DataTable();
            Dt = cls.getcompanydetails(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                TextBox3.Text = Dt.Rows[0]["name"].ToString();
                Image3.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["cimage"], 0, ((byte[])Dt.Rows[0]["cimage"]).Length);
                TextBox1.Text = Dt.Rows[0]["location"].ToString();
                TextBox4.Text = Dt.Rows[0]["email"].ToString();
                Button1.CommandName = Dt.Rows[0]["companyid"].ToString();
            }
        }

        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            cls.deletecompany(bt.CommandName);

        }
    }
}