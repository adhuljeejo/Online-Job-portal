using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace job
{
    public partial class viewreport : System.Web.UI.Page
    {
        SqlConnection sqlcon = new SqlConnection(ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        // 🔹 Load categories into dropdown
        private void LoadCategories()
        {
            string query = "SELECT cid, cname FROM category";
            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            DataTable dt = new DataTable();
            adpt.Fill(dt);

            DropDownList1.DataSource = dt;
            DropDownList1.DataTextField = "cname";
            DropDownList1.DataValueField = "cid";
            DropDownList1.DataBind();

            DropDownList1.Items.Insert(0, "-- Select Category --");
        }

        // 🔹 Date-wise report
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(TextBox1.Text))
            {
                DateTime appliedDate;
                if (DateTime.TryParse(TextBox1.Text, out appliedDate))
                {
                    // Get the actual connection string from config
                    string connectionString = ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString;

                    using (SqlConnection sqlcon = new SqlConnection(connectionString))
                    {
                        sqlcon.Open();

                        string query = @"
                    SELECT c.cname, j.title, j.company, r.username, a.applieddate
                    FROM application1 a
                    JOIN jobpost j ON a.jobid = j.jobid
                    JOIN category c ON a.cid = c.cid
                    JOIN register2 r ON a.rid = r.rid
                    WHERE CONVERT(date, a.applieddate) = @date
                    ORDER BY a.applieddate DESC";

                        using (SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon))
                        {
                            adpt.SelectCommand.Parameters.Add("@date", SqlDbType.Date).Value = appliedDate.Date;
                            DataTable dt = new DataTable();
                            adpt.Fill(dt);

                            Repeater1.DataSource = dt;
                            Repeater1.DataBind();
                        }
                    }
                }
                // else invalid date — do nothing or handle accordingly
            }
            // else empty textbox — do nothing or handle accordingly
        }


        // 🔹 Category-wise report
        protected void Button2_Click(object sender, EventArgs e)
        {
            if (DropDownList1.SelectedIndex > 0)
            {
                string query = @"
                    SELECT DISTINCT c.cname, j.title, j.company, r.username, a.applieddate
                    FROM application1 a
                    JOIN jobpost j ON a.jobid = j.jobid
                    JOIN category c ON a.cid = c.cid
                    JOIN register2 r ON a.rid = r.rid
                    WHERE c.cid = @cid
                    ORDER BY a.applieddate DESC";

                SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
                adpt.SelectCommand.Parameters.AddWithValue("@cid", DropDownList1.SelectedValue);
                DataTable dt = new DataTable();
                adpt.Fill(dt);

                Repeater2.DataSource = dt;
                Repeater2.DataBind();
            }
        }
    }
}
