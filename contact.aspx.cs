using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Configuration;

namespace job
{
    public partial class contact : System.Web.UI.Page
    {
        SqlConnection sqlcon = new SqlConnection(ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string message = txtMessage.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(message))
            {
                lblStatus.Text = "❌ Please fill in all fields.";
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Visible = true;
                return;
            }

            try
            {
                string query = "INSERT INTO ContactMessages (Name, Email, Message, SentDate) " +
                               "VALUES (@Name, @Email, @Message, GETDATE())";

                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Message", message);

                    sqlcon.Open();
                    cmd.ExecuteNonQuery();
                    sqlcon.Close();
                }

                // Show alert and redirect to Home
                string script = "alert('✅ Your message has been sent successfully!'); window.location='home.aspx';";
                ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            }
            catch (Exception ex)
            {
                lblStatus.Text = "❌ Error: " + ex.Message;
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Visible = true;
            }
        }

    }
}
