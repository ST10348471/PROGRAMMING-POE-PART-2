using System;
using System.Data.SqlClient;

namespace finalattempt
{
    public partial class Details : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                LoadDetails();
        }

        private void LoadDetails()
        {
            int claimId = Convert.ToInt32(Request.QueryString["id"]);
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ClaimsDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Claims WHERE Id=@id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", claimId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    litDetails.Text = $"<b>Lecturer:</b> {reader["LecturerName"]}<br />" +
                                      $"<b>Hours:</b> {reader["HoursWorked"]}<br />" +
                                      $"<b>Rate:</b> {reader["HourlyRate"]:C}<br />" +
                                      $"<b>Total:</b> {reader["Total"]:C}<br />" +
                                      $"<b>Status:</b> {reader["Status"]}<br />" +
                                      $"<b>Notes:</b> {reader["Notes"]}<br />";

                    if (reader["UploadedFileName"] != DBNull.Value)
                    {
                        string file = reader["UploadedFileName"].ToString();
                        litDetails.Text += $"<b>File:</b> <a href='Uploads/{file}' target='_blank'>Download</a><br />";
                    }
                }
            }
        }
    }
}

