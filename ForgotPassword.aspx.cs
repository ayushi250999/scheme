using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Scheme
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnResetPassword_Click(
            object sender,
            EventArgs e)
        {
            lblMessage.Text = "";
            lblMessage.CssClass = "message";

            string username =
                txtUsername.Text.Trim();

            string newPassword =
                txtNewPassword.Text.Trim();

            string confirmPassword =
                txtConfirmPassword.Text.Trim();


            // -----------------------------
            // USERNAME VALIDATION
            // -----------------------------

            if (string.IsNullOrEmpty(username))
            {
                ShowError("Please enter User ID.");
                return;
            }


            // -----------------------------
            // PASSWORD VALIDATION
            // -----------------------------

            if (string.IsNullOrEmpty(newPassword))
            {
                ShowError("Please enter new password.");
                return;
            }


            // -----------------------------
            // CONFIRM PASSWORD
            // -----------------------------

            if (string.IsNullOrEmpty(confirmPassword))
            {
                ShowError("Please confirm your new password.");
                return;
            }


            if (newPassword != confirmPassword)
            {
                ShowError("New password and confirm password do not match.");
                return;
            }


            // -----------------------------
            // DATABASE CONNECTION
            // -----------------------------

            string connectionString =
                ConfigurationManager
                .ConnectionStrings["scheme"]
                .ConnectionString;


            using (SqlConnection con =
                   new SqlConnection(connectionString))
            {

                // First check whether username exists

                string checkQuery = @"
                    SELECT COUNT(*)
                    FROM [Login]
                    WHERE username = @username";


                using (SqlCommand checkCmd =
                       new SqlCommand(checkQuery, con))
                {

                    checkCmd.Parameters.AddWithValue(
                        "@username",
                        username);


                    con.Open();


                    int count =
                        Convert.ToInt32(
                            checkCmd.ExecuteScalar());


                    if (count == 0)
                    {
                        ShowError(
                            "User ID not found.");
                        return;
                    }
                }


                // -----------------------------
                // UPDATE PASSWORD
                // -----------------------------

                string updateQuery = @"
                    UPDATE [Login]
                    SET password = @password
                    WHERE username = @username";


                using (SqlCommand updateCmd =
                       new SqlCommand(updateQuery, con))
                {

                    updateCmd.Parameters.AddWithValue(
                        "@password",
                        newPassword);

                    updateCmd.Parameters.AddWithValue(
                        "@username",
                        username);


                    int result =
                        updateCmd.ExecuteNonQuery();


                    if (result > 0)
                    {
                        ShowSuccess(
                            "Password reset successfully. Please login.");

                        txtUsername.Text = "";
                        txtNewPassword.Text = "";
                        txtConfirmPassword.Text = "";
                    }
                    else
                    {
                        ShowError(
                            "Unable to reset password.");
                    }
                }
            }
        }


        private void ShowError(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass =
                "message error";
        }


        private void ShowSuccess(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass =
                "message success";
        }
    }
}