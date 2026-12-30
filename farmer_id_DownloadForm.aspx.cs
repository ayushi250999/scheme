using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;

namespace Scheme.Admin
{
    public partial class farmer_id_DownloadForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadCards();
        }

        private void LoadCards()
        {
            string q = FarmerIdHelper.Digits(txtSearch.Text);
            string raw = txtSearch.Text.Trim();

            string sql = @"SELECT TOP 500 c.id, c.fid, c.farmer_id, c.farmer_name, c.mobile_number,
                                  c.village, c.taluka, c.district,
                                  (SELECT COUNT(*) FROM farmer_id_lands l WHERE l.fid = c.fid) AS land_count
                           FROM farmer_id_cards c
                           WHERE 1 = 1";

            if (raw != "")
                sql += @" AND (c.fid LIKE @q OR c.farmer_id LIKE @q OR c.farmer_name LIKE @qName
                               OR c.aadhar_number LIKE @q OR c.mobile_number LIKE @q)";

            sql += " ORDER BY c.id DESC";

            using (SqlConnection con = new SqlConnection(FarmerIdHelper.ConnStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (raw != "")
                {
                    cmd.Parameters.Add("@q", SqlDbType.VarChar, 60).Value = "%" + q + "%";
                    cmd.Parameters.Add("@qName", SqlDbType.NVarChar, 160).Value = "%" + raw + "%";
                }

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvCards.DataSource = dt;
                    gvCards.DataBind();

                    pnlNoData.Visible = dt.Rows.Count == 0;
                    gvCards.Visible = dt.Rows.Count > 0;
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCards();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadCards();
        }

        protected void gvCards_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "DeleteCard") return;

            int id;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            try
            {
                string photo = "";
                int rows;

                using (SqlConnection con = new SqlConnection(FarmerIdHelper.ConnStr))
                {
                    con.Open();

                    using (SqlCommand get = new SqlCommand(
                        "SELECT photo_path FROM farmer_id_cards WHERE id = @id", con))
                    {
                        get.Parameters.Add("@id", SqlDbType.Int).Value = id;
                        object o = get.ExecuteScalar();
                        if (o != null && o != DBNull.Value) photo = o.ToString();
                    }

                    // land rows are removed automatically (ON DELETE CASCADE)
                    using (SqlCommand del = new SqlCommand(
                        "DELETE FROM farmer_id_cards WHERE id = @id", con))
                    {
                        del.Parameters.Add("@id", SqlDbType.Int).Value = id;
                        rows = del.ExecuteNonQuery();
                    }
                }

                if (rows > 0) FarmerIdHelper.DeletePhoto(photo);

                LoadCards();
                Alert(rows > 0 ? "नोंद हटवली." : "नोंद सापडली नाही.");
            }
            catch (Exception ex)
            {
                Alert("हटवताना त्रुटी: " + ex.Message);
            }
        }

        private void Alert(string msg)
        {
            ClientScript.RegisterStartupScript(GetType(), "alert_" + Guid.NewGuid().ToString("N"),
                "alert(" + HttpUtility.JavaScriptStringEncode(msg, true) + ");", true);
        }

        // =====================================================
        // EXPORT TO EXCEL (uses the current search result)
        // =====================================================
        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            LoadCards();

            if (gvCards.Rows.Count == 0)
            {
                Alert("निर्यात करण्यासाठी डेटा उपलब्ध नाही.");
                return;
            }

            // hide the last "कृती" (actions) column
            int last = gvCards.Columns.Count - 1;
            gvCards.HeaderRow.Cells[last].Visible = false;
            foreach (GridViewRow row in gvCards.Rows)
                row.Cells[last].Visible = false;

            string gridHtml;
            using (StringWriter sw = new StringWriter())
            using (HtmlTextWriter hw = new HtmlTextWriter(sw))
            {
                gvCards.RenderControl(hw);
                gridHtml = sw.ToString();
            }

            var sb = new StringBuilder();
            sb.Append("<html xmlns:o='urn:schemas-microsoft-com:office:office' ");
            sb.Append("xmlns:x='urn:schemas-microsoft-com:office:excel' ");
            sb.Append("xmlns='http://www.w3.org/TR/REC-html40'><head>");
            sb.Append("<meta http-equiv='Content-Type' content='text/html; charset=utf-8' />");
            sb.Append("<!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet>");
            sb.Append("<x:Name>FarmerIDCards</x:Name>");
            sb.Append("<x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions>");
            sb.Append("</x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]-->");
            sb.Append("<style>");
            sb.Append("table { border-collapse: collapse; }");
            sb.Append("th { background-color: #18396c; color: #ffffff; font-weight: bold; border: 1px solid #999999; padding: 6px; }");
            // mso-number-format text: keeps FID / Farmer ID / mobile as-is (no 1E+11 or lost zeros)
            sb.Append("td { border: 1px solid #999999; padding: 6px; vertical-align: top; mso-number-format:'\\@'; }");
            sb.Append(".title { font-size: 16px; font-weight: bold; }");
            sb.Append(".subtitle { font-size: 11px; color: #555; }");
            sb.Append("</style></head><body>");
            sb.Append("<div class='title'>शेतकरी आयडी कार्ड - यादी</div>");
            sb.Append("<div class='subtitle'>Exported on: " + DateTime.Now.ToString("dd MMM yyyy HH:mm") + "</div><br />");
            sb.Append(gridHtml);
            sb.Append("</body></html>");

            string fileName = "FarmerIDCards_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ".xls";

            Response.Clear();
            Response.Buffer = true;
            Response.Charset = "utf-8";
            Response.ContentEncoding = Encoding.UTF8;
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
            Response.BinaryWrite(Encoding.UTF8.GetPreamble());   // BOM so Marathi opens correctly
            Response.Write(sb.ToString());
            Response.Flush();
            Response.SuppressContent = true;
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        // Required so gvCards.RenderControl() works outside the normal page render
        public override void VerifyRenderingInServerForm(Control control)
        {
        }


    }
}