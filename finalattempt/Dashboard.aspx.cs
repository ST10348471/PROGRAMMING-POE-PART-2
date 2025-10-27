using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace finalattempt
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadDashboard();
                LoadUserInfo();
            }
        }

        private void LoadDashboard()
        {
            string role = Session["Role"].ToString();
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ClaimsDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (role == "Coordinator")
                {
                    cmd.CommandText = "SELECT * FROM Claims WHERE Status='Pending'";
                }
                else
                {
                    cmd.CommandText = "SELECT * FROM Claims WHERE UserId=@userId";
                    cmd.Parameters.AddWithValue("@userId", Session["UserId"]);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvClaims.DataSource = dt;
                gvClaims.DataBind();

                // Optional: show summary numbers
                lblTotalClaims.Text = dt.Rows.Count.ToString();
                lblPending.Text = dt.Select("Status = 'Pending'").Length.ToString();
                lblApproved.Text = dt.Select("Status = 'Approved'").Length.ToString();
            }
        }

        private void LoadUserInfo()
        {
            lblUser.Text = Session["Username"] != null ? Session["Username"].ToString() : "User";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
