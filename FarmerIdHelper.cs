using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;

namespace Scheme.Admin
{
    /// <summary>One land record. Property names match the JSON sent from the form.</summary>
    public class LandRow
    {
        public string district { get; set; }
        public string taluka { get; set; }
        public string village { get; set; }
        public string khate { get; set; }
        public string survey { get; set; }
        public string hectare { get; set; }
    }

    public static class FarmerIdHelper
    {
        public const string PhotoFolder = "~/Uploads/FarmerIdPhotos/";
        public const string DefaultPhoto = "~/FORMPHOTO/default-user.png";
        public const int MaxPhotoBytes = 2 * 1024 * 1024;

        public static string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["scheme"].ConnectionString; }
        }

        // ---------------------------------------------------------
        // Turns Marathi digits (०१२३४५६७८९) into 0-9 and trims
        // ---------------------------------------------------------
        public static string Digits(string s)
        {
            if (s == null) return "";
            var sb = new StringBuilder(s.Length);
            foreach (char c in s.Trim())
            {
                if (c >= '\u0966' && c <= '\u096F') sb.Append((char)('0' + (c - '\u0966')));
                else sb.Append(c);
            }
            return sb.ToString();
        }

        public static bool IsDigits(string s, int length)
        {
            if (s == null || s.Length != length) return false;
            foreach (char c in s)
                if (c < '0' || c > '9') return false;
            return true;
        }

        // ---------------------------------------------------------
        // LAND ROWS (JSON <-> list)
        // ---------------------------------------------------------
        public static string LandsToJson(List<LandRow> lands)
        {
            return new JavaScriptSerializer().Serialize(lands ?? new List<LandRow>());
        }

        /// <summary>
        /// Reads the JSON from the form, skips fully empty rows, validates the rest.
        /// error is null when everything is fine.
        /// </summary>
        public static List<LandRow> ParseLands(string json, out string error)
        {
            error = null;
            var result = new List<LandRow>();
            List<LandRow> raw;

            try
            {
                raw = new JavaScriptSerializer().Deserialize<List<LandRow>>(
                    string.IsNullOrWhiteSpace(json) ? "[]" : json);
            }
            catch
            {
                error = "जमिनीची माहिती वाचता आली नाही. कृपया पुन्हा प्रयत्न करा.";
                return result;
            }

            if (raw == null) raw = new List<LandRow>();

            int n = 0;
            foreach (var r in raw)
            {
                n++;
                if (r == null) continue;

                r.district = (r.district ?? "").Trim();
                r.taluka = (r.taluka ?? "").Trim();
                r.village = (r.village ?? "").Trim();
                r.khate = (r.khate ?? "").Trim();
                r.survey = (r.survey ?? "").Trim();
                r.hectare = Digits(r.hectare).Replace(',', '.');

                bool allEmpty = r.district == "" && r.taluka == "" && r.village == ""
                             && r.khate == "" && r.survey == "" && r.hectare == "";
                if (allEmpty) continue;

                if (r.district == "" || r.taluka == "" || r.village == ""
                    || r.khate == "" || r.survey == "" || r.hectare == "")
                {
                    error = "जमीन क्र. " + n + " मधील सर्व माहिती भरा.";
                    return result;
                }

                if (r.district.Length > 100 || r.taluka.Length > 100 || r.village.Length > 150
                    || r.khate.Length > 50 || r.survey.Length > 50)
                {
                    error = "जमीन क्र. " + n + " मधील माहिती खूप मोठी आहे.";
                    return result;
                }

                decimal h;
                if (!decimal.TryParse(r.hectare, NumberStyles.AllowDecimalPoint,
                        CultureInfo.InvariantCulture, out h) || h <= 0 || h > 99999999m)
                {
                    error = "जमीन क्र. " + n + " मधील हेक्टर योग्य नाही (उदा. 1.22).";
                    return result;
                }
                r.hectare = h.ToString("0.00", CultureInfo.InvariantCulture);

                result.Add(r);
            }

            if (result.Count == 0) error = "किमान एक जमिनीची माहिती भरा.";
            else if (result.Count > 20) error = "जास्तीत जास्त 20 जमिनी जोडता येतात.";

            return result;
        }

        public static void SaveLands(SqlConnection con, SqlTransaction tx, string fid, List<LandRow> lands)
        {
            using (var del = new SqlCommand("DELETE FROM farmer_id_lands WHERE fid = @fid", con, tx))
            {
                del.Parameters.Add("@fid", SqlDbType.VarChar, 14).Value = fid;
                del.ExecuteNonQuery();
            }

            int no = 0;
            foreach (var l in lands)
            {
                no++;
                using (var cmd = new SqlCommand(
                    @"INSERT INTO farmer_id_lands
                        (fid, land_no, district, taluka, village, khate_no, survey_no, hectare)
                      VALUES (@fid, @no, @d, @t, @v, @k, @s, @h)", con, tx))
                {
                    cmd.Parameters.Add("@fid", SqlDbType.VarChar, 14).Value = fid;
                    cmd.Parameters.Add("@no", SqlDbType.Int).Value = no;
                    cmd.Parameters.Add("@d", SqlDbType.NVarChar, 100).Value = l.district;
                    cmd.Parameters.Add("@t", SqlDbType.NVarChar, 100).Value = l.taluka;
                    cmd.Parameters.Add("@v", SqlDbType.NVarChar, 150).Value = l.village;
                    cmd.Parameters.Add("@k", SqlDbType.NVarChar, 50).Value = l.khate;
                    cmd.Parameters.Add("@s", SqlDbType.NVarChar, 50).Value = l.survey;

                    var ph = cmd.Parameters.Add("@h", SqlDbType.Decimal);
                    ph.Precision = 10;
                    ph.Scale = 2;
                    ph.Value = decimal.Parse(l.hectare, CultureInfo.InvariantCulture);

                    cmd.ExecuteNonQuery();
                }
            }
        }

        public static List<LandRow> LoadLands(string fid)
        {
            var list = new List<LandRow>();
            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(
                @"SELECT district, taluka, village, khate_no, survey_no, hectare
                  FROM farmer_id_lands WHERE fid = @fid ORDER BY land_no", con))
            {
                cmd.Parameters.Add("@fid", SqlDbType.VarChar, 14).Value = fid;
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        list.Add(new LandRow
                        {
                            district = dr["district"].ToString(),
                            taluka = dr["taluka"].ToString(),
                            village = dr["village"].ToString(),
                            khate = dr["khate_no"].ToString(),
                            survey = dr["survey_no"].ToString(),
                            hectare = Convert.ToDecimal(dr["hectare"]).ToString("0.00", CultureInfo.InvariantCulture)
                        });
                    }
                }
            }
            return list;
        }

        // ---------------------------------------------------------
        // PHOTO
        // ---------------------------------------------------------
        /// <summary>Saves the upload and returns a path like Uploads/FarmerIdPhotos/xxxx.jpg. Null if nothing uploaded.</summary>
        public static string SavePhoto(FileUpload fu)
        {
            if (fu == null || !fu.HasFile) return null;

            if (fu.PostedFile.ContentLength > MaxPhotoBytes)
                throw new Exception("फोटो 2 MB पेक्षा मोठा नसावा.");

            string ext = Path.GetExtension(fu.FileName).ToLowerInvariant();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
                throw new Exception("फक्त JPG, JPEG किंवा PNG फोटो चालतो.");

            byte[] bytes = fu.FileBytes;
            bool isJpg = bytes.Length > 3 && bytes[0] == 0xFF && bytes[1] == 0xD8;
            bool isPng = bytes.Length > 4 && bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47;
            if (!isJpg && !isPng)
                throw new Exception("ही फाईल योग्य फोटो नाही.");

            ext = isPng ? ".png" : ".jpg";

            string folder = HttpContext.Current.Server.MapPath(PhotoFolder);
            Directory.CreateDirectory(folder);

            string name = Guid.NewGuid().ToString("N") + ext;
            File.WriteAllBytes(Path.Combine(folder, name), bytes);

            return "Uploads/FarmerIdPhotos/" + name;
        }

        public static void DeletePhoto(string relativePath)
        {
            if (string.IsNullOrWhiteSpace(relativePath)) return;
            try
            {
                string physical = HttpContext.Current.Server.MapPath("~/" + relativePath.TrimStart('~', '/'));
                if (File.Exists(physical)) File.Delete(physical);
            }
            catch { /* ignore */ }
        }

        /// <summary>Returns a virtual URL for the photo, or the default image if the file is missing.</summary>
        public static string PhotoUrl(string relativePath)
        {
            if (string.IsNullOrWhiteSpace(relativePath)) return DefaultPhoto;
            try
            {
                string rel = relativePath.Replace("\\", "/").TrimStart('~', '/');
                string physical = HttpContext.Current.Server.MapPath("~/" + rel);
                if (File.Exists(physical)) return "~/" + rel;
            }
            catch { }
            return DefaultPhoto;
        }
    }
}
