using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Text;


namespace Scheme.Admin
{
    public partial class farmer_id_PrintForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            int id;
            if (!int.TryParse(Request.QueryString["id"], out id) || id <= 0)
            {
                ShowError("अर्जाचा क्रमांक चुकीचा आहे किंवा दिलेला नाही.");
                return;
            }

            LoadCard(id);
        }

        private void LoadCard(int id)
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

                        lblFarmerId.Text = Enc(dr["farmer_id"]);
                        lblName.Text = Enc(dr["farmer_name"]);
                        lblAadhar.Text = Enc(dr["aadhar_number"]);
                        lblFather.Text = Enc(dr["father_name"]);
                        lblVillage.Text = Enc(dr["village"]);
                        lblTaluka.Text = Enc(dr["taluka"]);
                        lblDistrict.Text = Enc(dr["district"]);
                        lblMobile.Text = Enc(dr["mobile_number"]);

                        string photo = dr["photo_path"] == DBNull.Value ? "" : dr["photo_path"].ToString();
                        imgPhoto.ImageUrl = FarmerIdHelper.PhotoUrl(photo) + "?t=" + DateTime.Now.Ticks;
                    }
                }
            }

            if (fid == null)
            {
                ShowError("ही नोंद सापडली नाही.");
                return;
            }

            hlEdit.NavigateUrl = "farmer_id_form.aspx?id=" + id;
            litLands.Text = BuildLandsHtml(FarmerIdHelper.LoadLands(fid));
        }

        // Builds the 3 "मालमत्ता" boxes shown on the back of the card
        private string BuildLandsHtml(List<LandRow> lands)
        {
            // Only real lands are shown (no empty boxes). The card has room for 4.
            string[] titles = { "पहिली मालमत्ता", "दुसरी मालमत्ता", "तिसरी मालमत्ता", "चौथी मालमत्ता" };
            int count = Math.Min(lands.Count, 4);
            var sb = new StringBuilder();

            sb.Append("<div class=\"lp lp").Append(count).Append("\">");

            for (int i = 0; i < count; i++)
            {
                LandRow l = lands[i];

                sb.Append("<div class=\"plot p").Append(i + 1).Append("\">");
                sb.Append("<div class=\"pt\"><b>").Append(i + 1).Append("</b><span>")
                  .Append(titles[i]).Append("</span></div>");
                sb.Append("<div class=\"pg\">");

                Cell(sb, "जिल्हा ", l.district);
                Cell(sb, "तालुका ", l.taluka);
                Cell(sb, "गाव", l.village);
                Cell(sb, "खाते क्र.", l.khate);
                Cell(sb, "सर्वे क्र.", l.survey);
                Cell(sb, "हेक्टर", l.hectare);

                sb.Append("</div></div>");
            }

            sb.Append("</div>");
            return sb.ToString();
        }

        private static void Cell(StringBuilder sb, string label, string value)
        {
            sb.Append("<div class=\"fit\"> &nbsp;  <b>")
              .Append(HttpUtility.HtmlEncode(label)).Append("</b> : <b>")
              .Append(string.IsNullOrWhiteSpace(value) ? "—" : HttpUtility.HtmlEncode(value))
              .Append("</b></div>");
        }

        private static string Enc(object value)
        {
            if (value == null || value == DBNull.Value) return "—";
            string s = value.ToString();
            return string.IsNullOrWhiteSpace(s) ? "—" : HttpUtility.HtmlEncode(s);
        }

        private void ShowError(string message)
        {
            pnlCards.Visible = false;
            lblError.Visible = true;
            lblError.Text = HttpUtility.HtmlEncode(message);
        }
    }
}