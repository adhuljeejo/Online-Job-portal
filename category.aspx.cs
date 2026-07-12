using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace job
{
    public partial class category : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            MainClass js = new MainClass();
            {
                if (!IsPostBack)
                {
                    Repeater1.DataSource = js.category();
                    Repeater1.DataBind();
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            {
                MainClass j3 = new MainClass();
                byte[] imgByte = null;
                HttpPostedFile File = FileUpload1.PostedFile;
                if (File.ContentLength > 0)
                {
                    imgByte = new Byte[File.ContentLength];
                    File.InputStream.Read(imgByte, 0, File.ContentLength);
                }
                if (Button1.CommandName == "")
                {
                    j3.insertcategory(TextBox1.Text, TextBox2.Text, imgByte);
                    Session["cname"] = TextBox1.Text;
                }
                else
                {

                    if (imgByte != null)
                    {
                        j3.updatecategory(TextBox1.Text, TextBox2.Text, imgByte, Button1.CommandName);
                    }
                    else
                    {
                        j3.updatecategory(TextBox1.Text, TextBox2.Text,imgByte, Button1.CommandName);
                    }
                }
               
            }

          
        }
        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            DataTable Dt = new DataTable();
            Dt = cls.getcategory(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                TextBox1.Text = Dt.Rows[0]["cname"].ToString();
                TextBox2.Text = Dt.Rows[0]["description"].ToString();
                Image2.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["imgbyte"], 0, ((byte[])Dt.Rows[0]["imgbyte"]).Length);
                Button1.CommandName = Dt.Rows[0]["cid"].ToString();
            }
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            MainClass cls = new MainClass();
            cls.deletecategory(bt.CommandName);

        }
    }
}