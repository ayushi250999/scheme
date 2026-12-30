<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.Master" AutoEventWireup="true" CodeBehind="farmer_id_form.aspx.cs" Inherits="Scheme.Admin.farmer_id_form" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    शेतकरी आयडी कार्ड
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="CSS/master.css" rel="stylesheet" />
    <link href="CSS/form.css" rel="stylesheet" />
    <style>
        .fid-wrap { max-width: 900px; margin: 0 auto; }
        .fid-row { display: flex; gap: 16px; margin-bottom: 14px; flex-wrap: wrap; }
        .fid-col { flex: 1; min-width: 220px; }
        .fid-col-full { flex: 100%; }
        .fid-label { display: block; font-size: 13px; font-weight: 600; color: #374151; margin-bottom: 5px; }
        .fid-label .req { color: #dc2626; }
        .fid-input { width: 100%; padding: 9px 11px; font-size: 14px; border: 1px solid #cfd8dc;
                     border-radius: 6px; background: #fafafa; box-sizing: border-box; }
        .fid-input:focus { outline: none; border-color: #16a34a; background: #fff; }
        .fid-hint { font-size: 12px; color: #6b7280; margin-top: 4px; }
        .fid-fidbox { padding: 10px 14px; background: #fef9c3; border: 1px solid #facc15;
                      border-radius: 6px; font-weight: 700; font-size: 15px; }

        .photo-box { display: flex; align-items: center; gap: 22px; padding: 14px;
                     border: 1px dashed #d1d5db; border-radius: 10px; background: #f9fafb; }
        .photo-prev { width: 120px; height: 150px; border: 2px solid #e5e7eb; border-radius: 8px;
                      overflow: hidden; background: #fff; flex-shrink: 0; }
        .photo-prev img { width: 100%; height: 100%; object-fit: cover; }
        .photo-ctl { display: flex; flex-direction: column; gap: 8px; }

        .land-title-bar { display: flex; justify-content: space-between; align-items: center; margin: 22px 0 8px; }
        .land-title-bar h3 { margin: 0; font-size: 17px; color: #14532d; }
        .btn-add-land { padding: 8px 18px; background: #16a34a; color: #fff; border: none;
                        border-radius: 20px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .btn-add-land:hover { background: #15803d; }
        .land-row { border: 1px solid #d1d5db; border-radius: 10px; padding: 12px 14px;
                    margin-bottom: 12px; background: #f8fafc; }
        .land-head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px; }
        .land-title { color: #1e3a8a; font-size: 14px; }
        .land-remove { background: #fff; color: #dc2626; border: 1px solid #dc2626; border-radius: 16px;
                       padding: 4px 12px; font-size: 12px; font-weight: 600; cursor: pointer; }
        .land-remove:hover { background: #dc2626; color: #fff; }
        .land-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px 14px; }
        .land-grid label { display: block; font-size: 12px; font-weight: 600; color: #374151; margin-bottom: 3px; }
        @media (max-width: 700px) { .land-grid { grid-template-columns: 1fr; } }

        .fid-submit { text-align: center; margin: 26px 0 10px; }
        .fid-btn { padding: 12px 40px; background: #16a34a; color: #fff; border: none; border-radius: 26px;
                   font-size: 15px; font-weight: 700; cursor: pointer; }
        .fid-btn:hover { background: #15803d; }

        .popup-overlay { position: fixed; top: 0; left: 0; width: 100%; height: 100%;
                         background: rgba(0,0,0,0.55); align-items: center; justify-content: center; z-index: 9999; }
        .popup-box { background: #fff; border-radius: 14px; padding: 28px 32px; max-width: 430px; width: 90%;
                     text-align: center; box-shadow: 0 15px 50px rgba(0,0,0,0.35); }
        .popup-icon { font-size: 44px; margin-bottom: 8px; }
        .popup-box h3 { margin: 0 0 10px; font-size: 19px; color: #991b1b; }
        .popup-box p { font-size: 14px; color: #4b5563; margin: 0 0 20px; line-height: 1.5; }
        .popup-btn { padding: 10px 34px; background: #16a34a; color: #fff; border: none;
                     border-radius: 24px; font-size: 14px; font-weight: 600; cursor: pointer; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="fid-wrap">

        <h2><asp:Label ID="lblHeading" runat="server" Text="शेतकरी आयडी कार्ड - नवीन नोंदणी" /></h2>
        <p class="fid-hint" style="margin-bottom:16px;">* चिन्हांकित माहिती भरणे आवश्यक आहे. माहिती मराठीत भरा.</p>

        <asp:HiddenField ID="hdnEditId" runat="server" Value="0" />
        <asp:HiddenField ID="hdnOldPhoto" runat="server" />
        <asp:HiddenField ID="hdnLands" runat="server" />

        <!-- Farmer ID (auto) -->
        <div class="fid-row">
            <div class="fid-col fid-col-full">
                <label class="fid-label">FID (आपोआप तयार होतो)</label>
                <div class="fid-fidbox"><asp:Label ID="lblFid" runat="server" Text="जतन केल्यावर आपोआप तयार होईल" /></div>
            </div>
        </div>

        <!-- Farmer ID (typed by user) -->
        <div class="fid-row">
            <div class="fid-col fid-col-full">
                <label class="fid-label">शेतकरी आयडी (Farmer ID) <span class="req">*</span></label>
                <asp:TextBox ID="txtFarmerId" runat="server" CssClass="fid-input" MaxLength="30"
                    placeholder="उदा. MH26FR00123456" autocomplete="off" />
                <div class="fid-hint">फक्त A-Z, 0-9 आणि - / _ . # चिन्हे चालतात. हा आयडी कार्डवर छापला जातो.</div>
            </div>
        </div>

        <!-- Photo -->
        <div class="fid-row">
            <div class="fid-col fid-col-full">
                <label class="fid-label">शेतकयांचा फोटो <span class="req">*</span>
                    <span style="font-weight:400;color:#6b7280;">(कमाल 2 MB, JPG / JPEG / PNG)</span></label>
                <div class="photo-box">
                    <div class="photo-prev">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="~/FORMPHOTO/default-user.png" AlternateText="फोटो" />
                    </div>
                    <div class="photo-ctl">
                        <asp:FileUpload ID="fuPhoto" runat="server" accept="image/jpeg,image/png" onchange="previewPhoto(this);" />
                        <div class="fid-hint">पासपोर्ट आकाराचा (उभा) फोटो निवडा.</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Name | Father -->
        <div class="fid-row">
            <div class="fid-col">
                <label class="fid-label">शेतकयांचे नाव <span class="req">*</span></label>
                <asp:TextBox ID="txtName" runat="server" CssClass="fid-input" MaxLength="150" placeholder="पूर्ण नाव" />
            </div>
            <div class="fid-col">
                <label class="fid-label">वडिलांचे नाव <span class="req">*</span></label>
                <asp:TextBox ID="txtFather" runat="server" CssClass="fid-input" MaxLength="150" placeholder="वडिलांचे पूर्ण नाव" />
            </div>
        </div>

        <!-- Aadhar | Mobile -->
        <div class="fid-row">
            <div class="fid-col">
                <label class="fid-label">आधार नंबर <span class="req">*</span></label>
                <asp:TextBox ID="txtAadhar" runat="server" CssClass="fid-input" MaxLength="12"
                    placeholder="12 अंकी आधार नंबर" autocomplete="off" />
            </div>
            <div class="fid-col">
                <label class="fid-label">मोबाईल नं. <span class="req">*</span></label>
                <asp:TextBox ID="txtMobile" runat="server" CssClass="fid-input" MaxLength="10" placeholder="10 अंकी मोबाईल नंबर" />
            </div>
        </div>

        <!-- Village | Taluka | District -->
        <div class="fid-row">
            <div class="fid-col">
                <label class="fid-label">गाव <span class="req">*</span></label>
                <asp:TextBox ID="txtVillage" runat="server" CssClass="fid-input" MaxLength="150" />
            </div>
            <div class="fid-col">
                <label class="fid-label">तालुका <span class="req">*</span></label>
                <asp:TextBox ID="txtTaluka" runat="server" CssClass="fid-input" MaxLength="100" />
            </div>
            <div class="fid-col">
                <label class="fid-label">जिल्हा <span class="req">*</span></label>
                <asp:TextBox ID="txtDistrict" runat="server" CssClass="fid-input" MaxLength="100" />
            </div>
        </div>

        <!-- LAND INFO -->
        <div class="land-title-bar">
            <h3>जमिनीची माहिती</h3>
            <button type="button" class="btn-add-land" onclick="addLandRow(null, true);">+ जमीन जोडा</button>
        </div>
        <div class="fid-hint" style="margin-bottom:10px;">
            सर्व जमिनींची नोंद जतन होते. कार्डवर पहिल्या 4 जमिनी छापल्या जातात.
        </div>
        <div id="landRows"></div>

        <div class="fid-submit">
            <asp:Button ID="btnSubmit" runat="server" Text="जतन करा" CssClass="fid-btn"
                OnClientClick="return prepareLands();" OnClick="btnSubmit_Click" />
        </div>
    </div>

    <!-- POPUP -->
    <div id="popupModal" class="popup-overlay" style="display:none;">
        <div class="popup-box">
            <div class="popup-icon" id="popupIcon">⚠️</div>
            <h3 id="popupTitle">सूचना</h3>
            <p id="popupMsg"></p>
            <button type="button" onclick="closePopup()" class="popup-btn">ठीक आहे</button>
        </div>
    </div>

    <script>
        function showPopup(title, msg, isError) {
            document.getElementById('popupTitle').innerText = title;
            document.getElementById('popupMsg').innerText = msg;
            document.getElementById('popupIcon').innerText = isError ? '⚠️' : '✅';
            document.getElementById('popupModal').style.display = 'flex';
        }
        function closePopup() {
            document.getElementById('popupModal').style.display = 'none';
        }

        /* ---------- PHOTO PREVIEW ---------- */
        function previewPhoto(input) {
            if (!input.files || !input.files[0]) return;
            var file = input.files[0];
            if (file.size > 2 * 1024 * 1024) {
                showPopup('फोटो मोठा आहे', 'कृपया 2 MB पेक्षा लहान फोटो निवडा.', true);
                input.value = '';
                return;
            }
            if (['image/jpeg', 'image/jpg', 'image/png'].indexOf(file.type) === -1) {
                showPopup('चुकीचा प्रकार', 'फक्त JPG, JPEG किंवा PNG फोटो चालतो.', true);
                input.value = '';
                return;
            }
            var reader = new FileReader();
            reader.onload = function (e) {
                document.getElementById('<%= imgPreview.ClientID %>').src = e.target.result;
            };
            reader.readAsDataURL(file);
        }

        /* ---------- LAND ROWS ---------- */
        var LAND_FIELDS = ['district', 'taluka', 'village', 'khate', 'survey', 'hectare'];
        var LAND_LABELS = {
            district: 'जिल्हा', taluka: 'तालुका', village: 'गाव',
            khate: 'खाते क्रमांक', survey: 'सर्वे क्रमांक', hectare: 'हेक्टर'
        };
        var LAND_MAX = { district: 100, taluka: 100, village: 150, khate: 50, survey: 50, hectare: 12 };

        function renumberLands() {
            var rows = document.getElementById('landRows').children;
            for (var i = 0; i < rows.length; i++) {
                rows[i].querySelector('.land-title').textContent = 'जमीन क्र. ' + (i + 1);
            }
        }

        function farmerValue(id) {
            var el = document.getElementById(id);
            return el ? el.value.trim() : '';
        }

        // fromFarmer = true when the user clicks "+": pre-fills district/taluka/village from the farmer's address
        function addLandRow(d, fromFarmer) {
            d = d || {};
            if (fromFarmer) {
                d.district = farmerValue('<%= txtDistrict.ClientID %>');
                d.taluka = farmerValue('<%= txtTaluka.ClientID %>');
                d.village = farmerValue('<%= txtVillage.ClientID %>');
            }
            var box = document.getElementById('landRows');
            if (box.children.length >= 20) {
                showPopup('मर्यादा', 'जास्तीत जास्त 20 जमिनी जोडता येतात.', true);
                return;
            }

            var row = document.createElement('div');
            row.className = 'land-row';

            var head = document.createElement('div');
            head.className = 'land-head';
            var title = document.createElement('strong');
            title.className = 'land-title';
            var rm = document.createElement('button');
            rm.type = 'button';
            rm.className = 'land-remove';
            rm.textContent = '✖ काढा';
            rm.onclick = function () {
                if (box.children.length <= 1) {
                    showPopup('सूचना', 'किमान एक जमीन आवश्यक आहे.', true);
                    return;
                }
                box.removeChild(row);
                renumberLands();
            };
            head.appendChild(title);
            head.appendChild(rm);
            row.appendChild(head);

            var grid = document.createElement('div');
            grid.className = 'land-grid';
            LAND_FIELDS.forEach(function (f) {
                var cell = document.createElement('div');
                var lb = document.createElement('label');
                lb.textContent = LAND_LABELS[f] + ' *';
                var inp = document.createElement('input');
                inp.type = 'text';
                inp.className = 'fid-input land-' + f;
                inp.maxLength = LAND_MAX[f];
                inp.value = d[f] || '';
                cell.appendChild(lb);
                cell.appendChild(inp);
                grid.appendChild(cell);
            });
            row.appendChild(grid);

            box.appendChild(row);
            renumberLands();
        }

        function collectLands() {
            var list = [];
            var rows = document.getElementById('landRows').children;
            for (var i = 0; i < rows.length; i++) {
                var o = {};
                LAND_FIELDS.forEach(function (f) {
                    o[f] = rows[i].querySelector('.land-' + f).value;
                });
                list.push(o);
            }
            return list;
        }

        // Runs just before the form posts back
        function prepareLands() {
            document.getElementById('<%= hdnLands.ClientID %>').value = JSON.stringify(collectLands());
            return true;
        }

        document.addEventListener('DOMContentLoaded', function () {
            var saved = [];
            try {
                var raw = document.getElementById('<%= hdnLands.ClientID %>').value;
                if (raw) saved = JSON.parse(raw);
            } catch (e) { saved = []; }

            if (saved && saved.length > 0) {
                saved.forEach(function (d) { addLandRow(d, false); });
            } else {
                addLandRow(null, false);
            }
        });
    </script>
</asp:Content>
