using System;
using System.Web.UI;

namespace job
{
    public partial class feedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Populate dropdown with 1 to 10
                ddlRating.Items.Add("-- Select Rating --");
                for (int i = 1; i <= 10; i++)
                {
                    ddlRating.Items.Add(i.ToString());
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string rating = ddlRating.SelectedValue;
            string feedbackText = txtFeedback.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(rating) || string.IsNullOrEmpty(feedbackText) || rating == "-- Select Rating --")
            {
                ShowMessageAndRedirect("Please fill in all fields.", "feedback.aspx");
                return;
            }

            try
            {
                MainClass cls = new MainClass();
                cls.InsertFeedback(rating, feedbackText, email);  // Your DB insert method

                txtEmail.Text = "";
                ddlRating.SelectedIndex = 0;
                txtFeedback.Text = "";

                // Show success message and redirect to Home
                ShowMessageAndRedirect("Thank you! Your feedback has been submitted.", "home.aspx");
            }
            catch (Exception ex)
            {
                ShowMessageAndRedirect("Error: " + ex.Message, "feedback.aspx");
            }
        }

        private void ShowMessageAndRedirect(string message, string redirectUrl)
        {
            string script = $"alert('{message}'); window.location='{redirectUrl}';";
            ScriptManager.RegisterStartupScript(this, GetType(), "alertRedirect", script, true);
        }
    }
}
