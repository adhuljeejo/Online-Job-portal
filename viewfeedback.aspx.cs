using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace job
{
    public partial class viewfeedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedback();
            }
        }

        private void LoadFeedback()
        {
            // Use the connection string from Web.config named "projectConnectionString"
            string connStr = ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();
                    string query = "SELECT feedbackid, rating, feedback, email FROM Feedback ORDER BY feedbackid DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    GridViewFeedback.DataSource = dt;
                    GridViewFeedback.DataBind();
                }
                catch (Exception ex)
                {
                    // Optional: Log error or display friendly message
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }
}