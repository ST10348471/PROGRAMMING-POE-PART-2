using System;
using System.Data.SqlClient;
using System.IO;

namespace finalattempt
{
    public partial class Submit : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
                Response.Redirect("Login.aspx");
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string lecturerName = txtName.Text.Trim();
            int hoursWorked = int.Parse(txtHours.Text.Trim());
            decimal hourlyRate = decimal.Parse(txtRate.Text.Trim());
            string notes = txtNotes.Text.Trim();
            string uploadedFile = null;

            if (fuUpload.HasFile)
            {
                string filename = Path.GetFileName(fuUpload.FileName);
                string savePath = Server.MapPath("~/Uploads/" + filename);
                fuUpload.SaveAs(savePath);
                uploadedFile = filename;
            }

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ClaimsDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Claims (UserId, LecturerName, HoursWorked, HourlyRate, Notes, UploadedFileName, Status)
                                 VALUES (@userId, @lecturer, @hours, @rate, @notes, @file, 'Pending')";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@userId", Session["UserId"]);
                cmd.Parameters.AddWithValue("@lecturer", lecturerName);
                cmd.Parameters.AddWithValue("@hours", hoursWorked);
                cmd.Parameters.AddWithValue("@rate", hourlyRate);
                cmd.Parameters.AddWithValue("@notes", notes);
                cmd.Parameters.AddWithValue("@file", (object)uploadedFile ?? DBNull.Value);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "Claim submitted successfully!";
            txtName.Text = txtHours.Text = txtRate.Text = txtNotes.Text = "";
        }
    }
}

