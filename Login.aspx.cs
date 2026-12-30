using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Scheme
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCaptcha();
            }
        }

        // Generate Captcha
        private void GenerateCaptcha()
        {
            Random random = new Random();

            string captcha = random.Next(1000, 9999).ToString();

            Session["Captcha"] = captcha;

            lblCaptcha.Text = captcha;
        }

        // Refresh Captcha
        protected void btnRefreshCaptcha_Click(object sender, EventArgs e)
        {
            GenerateCaptcha();

            txtCaptcha.Text = "";
            lblMessage.Text = "";
        }

        // Login
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";

            string username = txtUserId.Text.Trim();
            string password = txtPassword.Text.Trim();
            string enteredCaptcha = txtCaptcha.Text.Trim();

            // Validate username
            if (string.IsNullOrEmpty(username))
            {
                lblMessage.Text = "Please enter User ID.";
                return;
            }

            // Validate password
            if (string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter Password.";
                return;
            }

            // Validate captcha
            if (string.IsNullOrEmpty(enteredCaptcha))
            {
                lblMessage.Text = "Please enter Captcha.";
                return;
            }

            if (Session["Captcha"] == null)
            {
                lblMessage.Text = "Captcha expired. Please refresh.";
                GenerateCaptcha();
                return;
            }

            string captcha = Session["Captcha"].ToString();

            if (!string.Equals(
                enteredCaptcha,
                captcha,
                StringComparison.OrdinalIgnoreCase))
            {
                lblMessage.Text = "Invalid Captcha.";

                GenerateCaptcha();

                txtCaptcha.Text = "";

                return;
            }

            // Get connection string
            string connectionString =
                ConfigurationManager
                .ConnectionStrings["scheme"]
                .ConnectionString;

            using (SqlConnection con =
                   new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT id, username, photo, lastlogin
                    FROM Login
                    WHERE username = @username
                    AND password = @password";

                using (SqlCommand cmd =
                       new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@username",
                        username);

                    cmd.Parameters.AddWithValue(
                        "@password",
                        password);

                    con.Open();

                    using (SqlDataReader reader =
                           cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // Store login information in Session

                            Session["LoginId"] =
                                reader["id"].ToString();

                            Session["Username"] =
                                reader["username"].ToString();

                            Session["Photo"] =
                                reader["photo"] == DBNull.Value
                                    ? ""
                                    : reader["photo"].ToString();

                            // Login successful
                            Session.Remove("Captcha");

                            Response.Redirect("~/Admin/Dashboard.aspx");
                            return;
                        }
                        else
                        {
                            lblMessage.Text =
                                "Invalid User ID or Password.";

                            GenerateCaptcha();

                            txtCaptcha.Text = "";
                        }
                    }
                }
            }
        }
    }
}