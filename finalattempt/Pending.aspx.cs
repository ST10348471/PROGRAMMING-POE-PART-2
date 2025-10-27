using System;
using System.Data.SqlClient;

namespace finalattempt
{
    public partial class Pending : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"].ToString() != "Coordinator")
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                LoadPending();
        }

        private void LoadPending()
        {
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ClaimsDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Claims WHERE Status='Pending'";
                SqlCommand cmd = new SqlCommand(query, conn);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                System.Data.DataTable dt = new System.Data.DataTable();
                da.Fill(dt);

                gvPending.DataSource = dt;
                gvPending.DataBind();
            }
        }

        protected void Approve_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            int claimId = Convert.ToInt32(e.CommandArgument);
            UpdateClaimStatus(claimId, "Approved");
            LoadPending();
        }

        protected void Reject_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            int claimId = Convert.ToInt32(e.CommandArgument);
            UpdateClaimStatus(claimId, "Rejected");
            LoadPending();
        }

        private void UpdateClaimStatus(int claimId, string status)
        {
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ClaimsDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "UPDATE Claims SET Status=@status WHERE Id=@id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@id", claimId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}

