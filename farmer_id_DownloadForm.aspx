<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.Master" AutoEventWireup="true" CodeBehind="farmer_id_DownloadForm.aspx.cs" Inherits="Scheme.Admin.farmer_id_DownloadForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    शेतकरी आयडी कार्ड - यादी
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="CSS/master.css" rel="stylesheet" />
    <link href="CSS/downloadform.css" rel="stylesheet" />
    <style>
        .df-table-scroll { max-height: 520px; overflow: auto; border: 1px solid #e5e7eb;
                           border-radius: 8px; background: #fff; }
        .df-table-scroll .df-table { margin: 0; min-width: 100%; border-collapse: separate; border-spacing: 0; }
        .df-table-scroll .df-table th { position: sticky; top: 0; z-index: 3; background: #18396c; color: #fff; }
        .btn-delete { background: #fff; color: #dc2626; border: 1px solid #dc2626; }
        .btn-delete:hover { background: #dc2626; color: #fff; }
    </style>

    
        <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <style>
        .df-btn-export-excel { background: #15803d !important; color: #fff !important; }
        .df-btn-export-excel:hover { background: #166534 !important; }
        .df-btn-export-pdf { background: #b91c1c !important; color: #fff !important; }
        .df-btn-export-pdf:hover { background: #991b1b !important; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="df-wrapper">

        <div class="df-header">
            <h2>📥 शेतकरी आयडी कार्ड - यादी</h2>
            <p>FID, Farmer ID, नाव, आधार किंवा मोबाईल नंबरने शोधा. नंतर दुरुस्त करा, प्रिंट करा किंवा हटवा.</p>
        </div>

        <div class="df-search-box">
            <div class="df-field">
                <label>शोधा</label>
                <asp:TextBox ID="txtSearch" runat="server" placeholder="FID / Farmer ID / नाव / आधार / मोबाईल" />
            </div>
            <asp:Button ID="btnSearch" runat="server" Text="🔍 शोधा" CssClass="df-btn" OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server" Text="रीसेट" CssClass="df-btn df-btn-reset" OnClick="btnReset_Click" />
            <a href="farmer_id_form.aspx" class="df-btn" style="text-decoration:none;display:inline-block;">➕ नवीन नोंदणी</a>
                   <asp:Button ID="btnExportExcel" runat="server" Text="📊 Export Excel"
                CssClass="df-btn df-btn-export-excel" OnClick="btnExportExcel_Click" />
            <asp:Button ID="btnExportPdf" runat="server" Text="📄 Export PDF"
                CssClass="df-btn df-btn-export-pdf"
                OnClientClick="exportGridToPdf(); return false;" />
            </div>

        <asp:Panel ID="pnlNoData" runat="server" Visible="false">
            <div class="no-data">कोणतीही नोंद सापडली नाही.</div>
        </asp:Panel>

        <div class="df-table-scroll">
            <asp:GridView ID="gvCards" runat="server" AutoGenerateColumns="false"
                CssClass="df-table" GridLines="None" OnRowCommand="gvCards_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="अ. क्र.">
                        <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="fid" HeaderText="FID" />
                    <asp:BoundField DataField="farmer_id" HeaderText="Farmer ID" />
                    <asp:BoundField DataField="farmer_name" HeaderText="नाव" />
                    <asp:BoundField DataField="mobile_number" HeaderText="मोबाईल" />
                    <asp:BoundField DataField="village" HeaderText="गाव" />
                    <asp:BoundField DataField="taluka" HeaderText="तालुका" />
                    <asp:BoundField DataField="district" HeaderText="जिल्हा" />
                    <asp:BoundField DataField="land_count" HeaderText="जमिनी" />
                    <asp:TemplateField HeaderText="कृती">
                        <ItemTemplate>
                            <a href='farmer_id_form.aspx?id=<%# Eval("id") %>' class="btn-action btn-edit">✏️ दुरुस्ती</a>
                            <a href='farmer_id_PrintForm.aspx?id=<%# Eval("id") %>' target="_blank" class="btn-action btn-print">🖨️ प्रिंट</a>
                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn-action btn-delete"
                                CommandName="DeleteCard" CommandArgument='<%# Eval("id") %>'
                                OnClientClick="return confirm('ही नोंद कायमची हटवायची का?');"
                                Text="🗑️ हटवा" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

        <script>
        async function exportGridToPdf() {
            var grid = document.getElementById('<%= gvCards.ClientID %>');
            if (!grid) { alert('निर्यात करण्यासाठी डेटा उपलब्ध नाही.'); return; }

            // ---- read header (skip last "कृती" column) ----
            var ths = grid.querySelectorAll('tr:first-child th');
            var head = [];
            for (var i = 0; i < ths.length - 1; i++) head.push((ths[i].innerText || '').trim());

            // ---- read body rows (skip last "कृती" column) ----
            var body = [];
            var trs = grid.querySelectorAll('tr');
            for (var r = 1; r < trs.length; r++) {
                var tds = trs[r].querySelectorAll('td');
                if (tds.length < 2) continue;
                var row = [];
                for (var c = 0; c < tds.length - 1; c++) row.push((tds[c].innerText || '').trim());
                body.push(row);
            }
            if (body.length === 0) { alert('निर्यात करण्यासाठी डेटा उपलब्ध नाही.'); return; }

            var btn = document.getElementById('<%= btnExportPdf.ClientID %>');
            var oldText = btn.value; btn.disabled = true; btn.value = 'PDF तयार होत आहे...';

            var holder = document.createElement('div');
            holder.style.cssText = 'position:fixed;left:-10000px;top:0;';
            document.body.appendChild(holder);

            try {
                if (document.fonts && document.fonts.ready) await document.fonts.ready;

                var doc = new window.jspdf.jsPDF({ orientation: 'landscape', unit: 'mm', format: 'a4' });
                var pageW = 297, pageH = 210, margin = 10;
                var maxW = pageW - margin * 2, maxH = pageH - margin * 2;
                var perPage = 15;
                var pages = Math.ceil(body.length / perPage);

                for (var p = 0; p < pages; p++) {
                    var chunk = body.slice(p * perPage, (p + 1) * perPage);

                    var html = '<div style="width:1100px;background:#fff;padding:10px;color:#111;' +
                        'font-family:Mangal,\'Nirmala UI\',\'Noto Sans Devanagari\',Arial,sans-serif;">' +
                        '<div style="font-size:20px;font-weight:700;">शेतकरी आयडी कार्ड - यादी</div>' +
                        '<div style="font-size:12px;color:#555;margin-bottom:8px;">Generated on: ' +
                        new Date().toLocaleString() + ' &nbsp;|&nbsp; Page ' + (p + 1) + ' / ' + pages + '</div>' +
                        '<table style="width:100%;border-collapse:collapse;font-size:13px;"><thead><tr>';
                    head.forEach(function (h) {
                        html += '<th style="background:#18396c;color:#fff;border:1px solid #999;padding:6px;text-align:left;">' + esc(h) + '</th>';
                    });
                    html += '</tr></thead><tbody>';
                    chunk.forEach(function (row, ri) {
                        html += '<tr style="background:' + (ri % 2 ? '#f5f7fa' : '#fff') + ';">';
                        row.forEach(function (v) {
                            html += '<td style="border:1px solid #bbb;padding:5px 6px;">' + esc(v) + '</td>';
                        });
                        html += '</tr>';
                    });
                    html += '</tbody></table></div>';

                    holder.innerHTML = html;
                    var canvas = await html2canvas(holder.firstChild, { scale: 2, backgroundColor: '#ffffff', logging: false });

                    var w = maxW, h = canvas.height * w / canvas.width;
                    if (h > maxH) { h = maxH; w = canvas.width * h / canvas.height; }

                    if (p > 0) doc.addPage();
                    doc.addImage(canvas.toDataURL('image/jpeg', 0.95), 'JPEG', margin, margin, w, h);
                }

                doc.save('FarmerIDCards_' + getDateStamp() + '.pdf');
            } catch (err) {
                alert('PDF तयार करताना अडचण आली: ' + err.message);
            } finally {
                document.body.removeChild(holder);
                btn.disabled = false; btn.value = oldText;
            }
        }

        function esc(s) {
            return String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
        }

        function getDateStamp() {
            var d = new Date(), z = function (n) { return String(n).padStart(2, '0'); };
            return d.getFullYear() + z(d.getMonth() + 1) + z(d.getDate()) + '_' + z(d.getHours()) + z(d.getMinutes());
        }
                </script>

</asp:Content>
