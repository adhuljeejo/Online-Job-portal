using System;
using System.Data.SqlClient;
using System.IO;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace job
{
    public partial class application : System.Web.UI.Page
    {
        SqlConnection sqlcon = new SqlConnection(ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string name = TextBox1.Text.Trim();
                string email = TextBox2.Text.Trim();
                string phone = TextBox3.Text.Trim();
                string gender = DropDownList1.SelectedValue;
                string address = TextBox4.Text.Trim();
                byte[] resumeBytes = null;

                // Convert uploaded file into byte array
                if (FileUpload1.HasFile)
                {
                    HttpPostedFile file = FileUpload1.PostedFile;
                    resumeBytes = new byte[file.ContentLength];
                    file.InputStream.Read(resumeBytes, 0, file.ContentLength);
                }
                string rid = Session["rid"].ToString();
                string cid = Session["cid"].ToString();
                string jobid = Session["jobid"].ToString();

                // Insert into DB
                string query = "INSERT INTO application1 (rid,cid,jobid,fullname, email, phone, gender, address, resume, applieddate,status) " +
                               "VALUES (@rid,@cid,@jobid,@fullname, @email, @phone, @gender, @address, @resume, GETDATE(),1)";

                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    cmd.Parameters.AddWithValue("@rid", rid);
                    cmd.Parameters.AddWithValue("@cid", cid);
                    cmd.Parameters.AddWithValue("@jobid", jobid);
                    cmd.Parameters.AddWithValue("@fullname", name);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@phone", phone);
                    cmd.Parameters.AddWithValue("@gender", gender);
                    cmd.Parameters.AddWithValue("@address", address);
                    cmd.Parameters.AddWithValue("@resume", (object)resumeBytes ?? DBNull.Value);

                    sqlcon.Open();
                    cmd.ExecuteNonQuery();
                    sqlcon.Close();
                }

                Label1.Text = "✔ Submitted successfully!";
                Label1.ForeColor = System.Drawing.Color.Green;
                Label1.Visible = true;
                HyperLink1.Visible = true;
            }
            catch (Exception ex)
            {
                Label1.Text = "❌ Error: " + ex.Message;
                Label1.ForeColor = System.Drawing.Color.Red;
                Label1.Visible = true;
            }

        }
    }
}
