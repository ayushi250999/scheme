using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;

namespace Scheme.Admin
{
    public partial class farmer_id_form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            int id;
            if (int.TryParse(Request.QueryString["id"], out id) && id > 0)
                LoadForEdit(id);
        }

        // =====================================================
        // EDIT MODE: fill the form from the database
        // =====================================================
        private void LoadForEdit(int id)
        {
            string fid = null;

            using (SqlConnection con = new SqlConnection(FarmerIdHelper.ConnStr))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT fid, farmer_id, farmer_name, aadhar_number, father_name, village, taluka,
                         district, mobile_number, photo_path
                  FROM farmer_id_cards WHERE id = @id", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        fid = dr["fid"].ToString();
                        txtFarmerId.Text = dr["farmer_id"].ToString();
                        txtName.Text = dr["farmer_name"].ToString();
                        txtAadhar.Text = dr["aadhar_number"].ToString();
                        txtFather.Text = dr["father_name"].ToString();
                        txtVillage.Text = dr["village"].ToString();
                        txtTaluka.Text = dr["taluka"].ToString();
                        txtDistrict.Text = dr["district"].ToString();
                        txtMobile.Text = dr["mobile_number"].ToString();

                        string photo = dr["photo_path"] == DBNull.Value ? "" : dr["photo_path"].ToString();
                        hdnOldPhoto.Value = photo;
                        imgPreview.ImageUrl = FarmerIdHelper.PhotoUrl(photo);
                    }
                }
            }

            if (fid == null)
            {
                ShowPopup("सापडले नाही", "ही नोंद सापडली नाही.", true);
                return;
            }

            hdnEditId.Value = id.ToString();
            lblFid.Text = HttpUtility.HtmlEncode(fid);
            lblHeading.Text = "शेतकरी आयडी कार्ड - दुरुस्ती";
            btnSubmit.Text = "बदल जतन करा";
            hdnLands.Value = FarmerIdHelper.LandsToJson(FarmerIdHelper.LoadLands(fid));
        }

        // =====================================================
        // SAVE (insert or update)
        // =====================================================
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int editId;
            int.TryParse(hdnEditId.Value, out editId);
            bool isEdit = editId > 0;

            string farmerId = txtFarmerId.Text.Trim().ToUpperInvariant();
            string name = txtName.Text.Trim();
            string father = txtFather.Text.Trim();
            string aadhar = FarmerIdHelper.Digits(txtAadhar.Text).Replace(" ", "");
            string mobile = FarmerIdHelper.Digits(txtMobile.Text);
            string village = txtVillage.Text.Trim();
            string taluka = txtTaluka.Text.Trim();
            string district = txtDistrict.Text.Trim();

            // ---------- validation ----------
            if (farmerId == "") { ShowPopup("तपासणी", "शेतकरी आयडी (Farmer ID) आवश्यक आहे.", true); return; }
            if (!Regex.IsMatch(farmerId, @"^[A-Z0-9\-_/\.#]{1,30}$"))
            { ShowPopup("तपासणी", "Farmer ID मध्ये फक्त A-Z, 0-9 आणि - / _ . # चिन्हे चालतात.", true); return; }
            if (name == "") { ShowPopup("तपासणी", "शेतकऱ्याचे नाव आवश्यक आहे.", true); return; }
            if (father == "") { ShowPopup("तपासणी", "वडिलांचे नाव आवश्यक आहे.", true); return; }
            if (!FarmerIdHelper.IsDigits(aadhar, 12)) { ShowPopup("तपासणी", "आधार नंबर 12 अंकी असावा.", true); return; }
            if (!FarmerIdHelper.IsDigits(mobile, 10)) { ShowPopup("तपासणी", "मोबाईल नंबर 10 अंकी असावा.", true); return; }
            if (village == "") { ShowPopup("तपासणी", "गाव आवश्यक आहे.", true); return; }
            if (taluka == "") { ShowPopup("तपासणी", "तालुका आवश्यक आहे.", true); return; }
            if (district == "") { ShowPopup("तपासणी", "जिल्हा आवश्यक आहे.", true); return; }

            if (!isEdit && !fuPhoto.HasFile)
            { ShowPopup("तपासणी", "शेतकऱ्याचा फोटो आवश्यक आहे.", true); return; }

            string landError;
            List<LandRow> lands = FarmerIdHelper.ParseLands(hdnLands.Value, out landError);
            if (landError != null) { ShowPopup("जमिनीची माहिती", landError, true); return; }

            // ---------- photo ----------
            string newPhoto = null;
            try { newPhoto = FarmerIdHelper.SavePhoto(fuPhoto); }
            catch (Exception ex) { ShowPopup("फोटो त्रुटी", ex.Message, true); return; }

            // ---------- database ----------
            int savedId = 0;
            bool committed = false;

            try
            {
                using (SqlConnection con = new SqlConnection(FarmerIdHelper.ConnStr))
                {
                    con.Open();
                    using (SqlTransaction tx = con.BeginTransaction())
                    {
                        // duplicate Aadhar check (ignores this record when editing)
                        using (SqlCommand chk = new SqlCommand(
                            "SELECT COUNT(*) FROM farmer_id_cards WHERE farmer_id = @fi AND id <> @id", con, tx))
                        {
                            chk.Parameters.Add("@fi", SqlDbType.VarChar, 30).Value = farmerId;
                            chk.Parameters.Add("@id", SqlDbType.Int).Value = editId;
                            if (Convert.ToInt32(chk.ExecuteScalar()) > 0)
                            {
                                FarmerIdHelper.DeletePhoto(newPhoto);
                                ShowPopup("Farmer ID आधीच नोंदलेला आहे",
                                    "हा Farmer ID दुसऱ्या शेतकऱ्याच्या नावावर आधीच नोंदलेला आहे.", true);
                                return;   // transaction is rolled back automatically
                            }
                        }

                        using (SqlCommand chk2 = new SqlCommand(
                            "SELECT COUNT(*) FROM farmer_id_cards WHERE aadhar_number = @a AND id <> @id", con, tx))
                        {
                            chk2.Parameters.Add("@a", SqlDbType.VarChar, 12).Value = aadhar;
                            chk2.Parameters.Add("@id", SqlDbType.Int).Value = editId;
                            if (Convert.ToInt32(chk2.ExecuteScalar()) > 0)
                            {
                                FarmerIdHelper.DeletePhoto(newPhoto);
                                ShowPopup("आधार आधीच नोंदलेला आहे",
                                    "हा आधार नंबर दुसऱ्या शेतकऱ्याच्या नावावर आधीच नोंदलेला आहे.", true);
                                return;
                            }
                        }

                        string oldPhoto = hdnOldPhoto.Value;
                        string fid;

                        if (isEdit)
                        {
                            string sql = @"UPDATE farmer_id_cards SET
                                             farmer_id = @fi, farmer_name = @n, father_name = @f, aadhar_number = @a,
                                             mobile_number = @m, village = @v, taluka = @t, district = @d,
                                             updated_at = GETDATE()"
                                       + (newPhoto != null ? ", photo_path = @p" : "")
                                       + " WHERE id = @id";

                            using (SqlCommand cmd = new SqlCommand(sql, con, tx))
                            {
                                AddCardParams(cmd, farmerId, name, father, aadhar, mobile, village, taluka, district);
                                if (newPhoto != null)
                                    cmd.Parameters.Add("@p", SqlDbType.NVarChar, 300).Value = newPhoto;
                                cmd.Parameters.Add("@id", SqlDbType.Int).Value = editId;

                                if (cmd.ExecuteNonQuery() == 0)
                                {
                                    FarmerIdHelper.DeletePhoto(newPhoto);
                                    ShowPopup("सापडले नाही", "ही नोंद सापडली नाही (कदाचित हटवली गेली आहे).", true);
                                    return;
                                }
                            }
                            savedId = editId;
                        }
                        else
                        {
                            using (SqlCommand cmd = new SqlCommand(
                                @"INSERT INTO farmer_id_cards
                                    (farmer_id, farmer_name, father_name, aadhar_number, mobile_number,
                                     village, taluka, district, photo_path, created_at)
                                  VALUES (@fi, @n, @f, @a, @m, @v, @t, @d, @p, GETDATE());
                                  SELECT CAST(SCOPE_IDENTITY() AS INT);", con, tx))
                            {
                                AddCardParams(cmd, farmerId, name, father, aadhar, mobile, village, taluka, district);
                                cmd.Parameters.Add("@p", SqlDbType.NVarChar, 300).Value =
                                    (object)newPhoto ?? DBNull.Value;
                                savedId = Convert.ToInt32(cmd.ExecuteScalar());
                            }
                        }

                        // read the auto-generated Farmer ID
                        using (SqlCommand getFid = new SqlCommand(
                            "SELECT fid FROM farmer_id_cards WHERE id = @id", con, tx))
                        {
                            getFid.Parameters.Add("@id", SqlDbType.Int).Value = savedId;
                            fid = Convert.ToString(getFid.ExecuteScalar());
                        }

                        FarmerIdHelper.SaveLands(con, tx, fid, lands);

                        tx.Commit();
                        committed = true;
                    }
                }

                // remove the replaced photo only after everything is saved
                if (isEdit && newPhoto != null)
                    FarmerIdHelper.DeletePhoto(hdnOldPhoto.Value);
            }
            catch (Exception ex)
            {
                if (!committed) FarmerIdHelper.DeletePhoto(newPhoto);
                ShowPopup("त्रुटी", "काहीतरी चुकले: " + ex.Message, true);
                return;
            }

            // redirect outside try/catch so ThreadAbortException is not swallowed
            Response.Redirect("farmer_id_PrintForm.aspx?id=" + savedId, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private static void AddCardParams(SqlCommand cmd, string farmerId, string name, string father, string aadhar,
            string mobile, string village, string taluka, string district)
        {
            cmd.Parameters.Add("@fi", SqlDbType.VarChar, 30).Value = farmerId;
            cmd.Parameters.Add("@n", SqlDbType.NVarChar, 150).Value = name;
            cmd.Parameters.Add("@f", SqlDbType.NVarChar, 150).Value = father;
            cmd.Parameters.Add("@a", SqlDbType.VarChar, 12).Value = aadhar;
            cmd.Parameters.Add("@m", SqlDbType.VarChar, 10).Value = mobile;
            cmd.Parameters.Add("@v", SqlDbType.NVarChar, 150).Value = village;
            cmd.Parameters.Add("@t", SqlDbType.NVarChar, 100).Value = taluka;
            cmd.Parameters.Add("@d", SqlDbType.NVarChar, 100).Value = district;
        }

        private void ShowPopup(string title, string message, bool isError)
        {
            string script = "showPopup(" + HttpUtility.JavaScriptStringEncode(title, true) + ", "
                          + HttpUtility.JavaScriptStringEncode(message, true) + ", "
                          + (isError ? "true" : "false") + ");";
            ClientScript.RegisterStartupScript(GetType(), "popup_" + Guid.NewGuid().ToString("N"), script, true);
        }


    }
}