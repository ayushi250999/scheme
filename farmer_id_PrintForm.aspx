<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="farmer_id_PrintForm.aspx.cs" Inherits="Scheme.Admin.farmer_id_PrintForm" %>


<!DOCTYPE html>
<html lang="mr">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>शेतकरी आयडी कार्ड</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0;
            -webkit-print-color-adjust: exact; print-color-adjust: exact; }

        body { background: #f3f4f6; padding: 20px;
               font-family: 'Mangal', 'Nirmala UI', 'Noto Sans Devanagari', 'Segoe UI', Arial, sans-serif; }

        /* ---------- screen preview: enlarge the tiny card ---------- */
        .cardbox { width: max-content; margin: 0 auto 26px; }
        .cap { font-size: 14px; font-weight: 700; color: #374151; margin-bottom: 6px; }
        @media screen { .zoomer { zoom: 3; } }

        /* ---------- CARD (real size: 85 x 54 mm) ---------- */
        .card { position: relative; width: 85mm; height: 54mm; overflow: hidden;
                border-radius: 2.5mm; border: 0.3mm solid #14532d; background: #fff;
                color: #111; page-break-inside: avoid; }

        /* =============== FRONT =============== */
        .front {
            background:
                url('Images/farmer-front-bg.jpg') center / cover no-repeat,
                linear-gradient(180deg, #bfe3ff 0%, #e4f4cf 36%, #6db84d 70%, #3f8f34 100%);
        }
        .f-hdr { position: absolute; top: 0; left: 12mm; width: 61mm; height: 9.6mm;
                 background: #14532d; border-radius: 0 0 6mm 6mm; text-align: center; color: #fff; padding-top: 0.6mm; }
        .f-hdr .t1 { font-size: 10pt; font-weight: 800; line-height: 1.05; letter-spacing: 0.1mm; }
        .f-hdr .t1 span { color: #facc15; }
        .f-hdr .t2 { font-size: 5pt; font-weight: 700; color: #fde68a; line-height: 1.2; }

        .f-photo { position: absolute; left: 2mm; top: 10.5mm; width: 17.6mm; height: 23.5mm;
                   border: 0.5mm solid #fff; border-radius: 1.2mm; overflow: hidden; background: #2f80ed; }
        .f-photo img { width: 100%; height: 100%; object-fit: cover; display: block; }

        .f-info { position: absolute; left: 21.2mm; top: 10.5mm; width: 45mm; height: 23.5mm;
                  background: rgba(255,255,255,0.94); border-radius: 1.4mm; padding: 0.3mm 1.2mm; }
        .f-info table { width: 100%; height: 100%; table-layout: fixed; border-collapse: collapse; }
        .f-info td { font-size: 5pt; line-height: 1.05; vertical-align: middle; overflow: hidden;
                     white-space: nowrap; border-bottom: 0.1mm solid #e5e7eb; padding: 0 0.3mm; }
        .f-info tr:last-child td { border-bottom: none; }
        .f-info td.l { width: 15.5mm; font-weight: 600; }
        .f-info td.c { width: 2mm; text-align: center; }
        .f-info td.v { font-weight: 700; }
        .f-info tr.hl td { background: #fef3c7; font-size: 6pt; font-weight: 800; }
        .fit { display: block; width: 100%; overflow: hidden; white-space: nowrap; text-overflow: ellipsis; }

        .f-man { position: absolute; left: 67.2mm; top: 10.5mm; width: 16.3mm; height: 23.5mm; object-fit: cover;
                 object-position: 50% 15%; border: 0.4mm solid #fff; border-radius: 1.4mm; background: #8fce6a; }
        .f-tag { position: absolute; left: 30mm; top: 34.8mm; width: 53mm; height: 4.4mm;
                 background: #14532d; border-radius: 2.2mm; color: #fff; text-align: center;
                 font-size: 6pt; font-weight: 800; line-height: 4.4mm; }
        .f-tag b { color: #facc15; }

        .f-tiles { position: absolute; left: 2mm; top: 40.6mm; width: 81mm; height: 11.6mm;
                   display: flex; gap: 0.8mm; }
        .tile { flex: 1; border-radius: 1mm; color: #fff; text-align: center; overflow: hidden;
                display: flex; flex-direction: column; align-items: center; justify-content: center;
                border: 0.2mm solid rgba(255,255,255,0.7); }
        .tile i { font-style: normal; font-size: 6.5pt; line-height: 1.1; }
        .tile b { font-size: 3.5pt; line-height: 1.1; font-weight: 700; padding: 0 0.3mm; }

        /* =============== BACK =============== */
        .back {
            background:
                url('Images/farmer-back-bg.jpg') center / cover no-repeat,
                linear-gradient(180deg, #b7e08a 0%, #7cc35b 55%, #3f9b3a 100%);
        }
        .b-hdr { position: absolute; top: 0; left: 0; width: 100%; height: 6.4mm; background: #14532d;
                 color: #fff; text-align: center; line-height: 6.4mm; white-space: nowrap; }
        .b-hdr .x { font-size: 8pt; font-weight: 800; }
        .b-hdr .x em { font-style: normal; color: #facc15; }
        .b-hdr .y { font-size: 5.4pt; font-weight: 700; color: #fde68a; margin-left: 1.5mm; }

        .b-tbl { position: absolute; left: 1.5mm; top: 7.2mm; width: 53mm; height: 37.5mm;
                 table-layout: fixed; border-collapse: collapse; background: #fff; }
      .b-tbl th { background: #14532d; color: #fff; font-size: 4.4pt; font-weight: 700; height: 2.5mm; }
.b-tbl td { font-size: 4.3pt; line-height: 1.15; height: 2.5mm; overflow: hidden; white-space: nowrap;
            text-overflow: ellipsis; padding: 0 0.4mm; border-bottom: 0.1mm solid #e5e7eb; }
.b-tbl td.n { font-size: 4.4pt; }   /* the row numbers */
        .b-tbl tr:nth-child(odd) td.s, .b-tbl tr:nth-child(odd) td.u { background: #ede9fe; }
        .b-tbl tr:nth-child(even) td.s, .b-tbl tr:nth-child(even) td.u { background: #fce7f3; }
        .b-tbl td.s { font-weight: 700; }
        .b-tbl td.n { text-align: center; color: #fff; font-weight: 800; padding: 0; }
        .n.r { background: #dc2626; } .n.g { background: #15803d; } .n.b { background: #1d4ed8; }
        .n.p { background: #6d28d9; } .n.o { background: #ea580c; } .n.m { background: #c026d3; }

        .b-land { position: absolute; left: 56mm; top: 7.2mm; width: 27.5mm; height: 37.5mm; }
        .b-land .lh { height: 3.2mm; background: #14532d; color: #fff; border-radius: 1mm;
                      font-size: 4.6pt; font-weight: 800; text-align: center; line-height: 3.2mm; }
        /* 1-3 lands: roomy boxes. 4 lands: compact boxes so all four fit. */
      /* ---- land boxes (default = 3 lands) ---- */
.plot { height: 10.4mm; margin-top: 0.5mm; background: #f0fdf4; border: 0.2mm solid #16a34a;
        border-radius: 1mm; overflow: hidden; }
.pt { height: 3mm; background: #fef3c7; display: flex; align-items: center; gap: 0.6mm; padding-left: 0.4mm; }
.pt b { width: 2.4mm; height: 2.4mm; border-radius: 0.6mm; color: #fff; font-size: 4.2pt;
        text-align: center; line-height: 2.4mm; }
.pt span { font-size: 4.6pt; font-weight: 800; }
.p1 .pt b { background: #dc2626; } .p1 .pt span { color: #dc2626; }
.p2 .pt b { background: #15803d; } .p2 .pt span { color: #15803d; }
.p3 .pt b { background: #1d4ed8; } .p3 .pt span { color: #1d4ed8; }
.p4 .pt b { background: #ea580c; } .p4 .pt span { color: #ea580c; }
.pg { display: grid; grid-template-columns: 1fr 1fr; grid-auto-rows: 2.4mm; padding: 0 0.5mm; }
.pg .fit { font-size: 5pt; line-height: 2.4mm; font-weight: 500; }   /* was 4.0pt */
.pg .fit b { font-weight: 800; }

/* ---- 1 land: lots of room, big text ---- */
.lp1 .plot { height: 20mm; margin-top: 1mm; }
.lp1 .pt { height: 4mm; }
.lp1 .pt b { width: 3.2mm; height: 3.2mm; line-height: 3.2mm; font-size: 6pt; }
.lp1 .pt span { font-size: 6.5pt; }
.lp1 .pg { grid-auto-rows: 5.3mm; }
.lp1 .pg .fit { font-size: 5pt; line-height: 5.3mm; }

/* ---- 2 lands: medium text ---- */
.lp2 .plot { height: 15.5mm; margin-top: 0.8mm; }
.lp2 .pt { height: 3.6mm; }
.lp2 .pt span { font-size: 5.5pt; }
.lp2 .pg { grid-auto-rows: 3.9mm; }
.lp2 .pg .fit { font-size: 5pt; line-height: 3.9mm; }

/* ---- 4 lands: compact (was 3.4pt) ---- */
.lp4 .plot { height: 8mm; margin-top: 0.4mm; }
.lp4 .pt { height: 2.2mm; }
.lp4 .pt b { width: 1.8mm; height: 1.8mm; line-height: 1.8mm; font-size: 3.4pt; }
.lp4 .pt span { font-size: 4pt; }
.lp4 .pg { grid-auto-rows: 1.9mm; }
.lp4 .pg .fit { line-height: 1.9mm; font-size: 4.2pt; }   /* was 3.4pt */

        .b-note { position: absolute; left: 1.5mm; top: 45.5mm; width: 82mm; height: 7.4mm;
                  background: rgba(255,255,255,0.95); border-radius: 3.7mm; display: flex; align-items: center; }
      .b-note .nb { flex: 0 0 15mm; height: 6mm; margin-left: 0.7mm; background: #dc2626; color: #fff;
              border-radius: 3mm; font-size: 5pt; font-weight: 800; text-align: center; line-height: 6mm; }
 
        .b-note ul { flex: 1; min-width: 0; margin: 0 1mm 0 0.8mm; padding-left: 2.4mm; }
     .b-note li { font-size: 4.1pt; line-height: 1.45; font-weight: 600; } 

        /* ---------- buttons ---------- */
        .no-print { text-align: center; margin: 24px 0; }
        .btn { display: inline-block; padding: 10px 28px; margin: 0 6px; border: none; border-radius: 25px;
               font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none;
               background: #e5e7eb; color: #374151; }
        .btn-print { background: #16a34a; color: #fff; }
        .err { text-align: center; color: #b91c1c; font-size: 16px; margin: 30px 0; }

        /* ---------- print ---------- */
        @page { size: A4 portrait; margin: 10mm; }
        @media print {
            body { background: #fff; padding: 0; }
            .no-print, .cap { display: none !important; }
            .zoomer { zoom: 1; }
            .cardbox { margin: 0 0 6mm 0; }
        }

        .btn-pdf { background: #dc2626; color: #fff; }
        .btn-jpg { background: #1d4ed8; color: #fff; }
        .btn[disabled] { opacity: .6; cursor: wait; }

    </style>
</head>
<body>
<form id="form1" runat="server">

    <asp:Label ID="lblError" runat="server" CssClass="err" Visible="false" />

    <asp:Panel ID="pnlCards" runat="server">

        <!-- ================= FRONT ================= -->
        <div class="cardbox">
            <div class="cap"></div>
            <div class="zoomer">
                <div class="card front">

                    <div class="f-hdr">
                        <div class="t1">FARMER <span>ID</span> CARD</div>
                        <div class="t2">शेतकरी डिजिटल माहिती व सेवा कार्ड</div>
                    </div>

                    <div class="f-photo"><asp:Image ID="imgPhoto" runat="server" AlternateText="फोटो" /></div>

                    <div class="f-info">
                        <table>
                            <tr><td class="l">शेतकयांचे नाव</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblName" runat="server" /></div></td></tr>
                            <tr class="hl"><td class="l">FARMER ID</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblFarmerId" runat="server" /></div></td></tr>
                            <tr><td class="l">आधार नंबर</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblAadhar" runat="server" /></div></td></tr>
                            <tr><td class="l">वडिलांचे नाव</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblFather" runat="server" /></div></td></tr>
                            <tr><td class="l">गाव</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblVillage" runat="server" /></div></td></tr>
                            <tr><td class="l">तालुका</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblTaluka" runat="server" /></div></td></tr>
                            <tr><td class="l">जिल्हा</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblDistrict" runat="server" /></div></td></tr>
                            <tr><td class="l">मोबाईल नं.</td><td class="c">:</td>
                                <td class="v"><div class="fit"><asp:Label ID="lblMobile" runat="server" /></div></td></tr>
                        </table>
                    </div>

                  <img class="f-man" src="Images/farmer-couple.png" alt="" onerror="this.style.display='none'" />

                    <div class="f-tag">शेतकरी समृद्ध &nbsp; <b>देश समृद्ध</b></div>

                    <div class="f-tiles">
                        <div class="tile" style="background:#dc2626"><i>📄</i><b>कृषी योजना</b></div>
                        <div class="tile" style="background:#15803d"><i>🌱</i><b>पीक नोंदणी</b></div>
                        <div class="tile" style="background:#1d4ed8"><i>🚜</i><b>कृषी अनुदान</b></div>
                        <div class="tile" style="background:#f97316"><i>💧</i><b>सिंचन योजना</b></div>
                        <div class="tile" style="background:#c026d3"><i>⚙️</i><b>कृषी यंत्रसामग्री</b></div>
                        <div class="tile" style="background:#92400e"><i>🌿</i><b>फळोत्पादन</b></div>
                        <div class="tile" style="background:#1e3a8a"><i>👥</i><b>FPO</b></div>
                        <div class="tile" style="background:#6d28d9"><i>📈</i><b>कृषी बाजार</b></div>
                        <div class="tile" style="background:#0e7490"><i>📱</i><b>डिजिटल सेवा</b></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= BACK ================= -->
        <div class="cardbox">
            <div class="cap"></div>
            <div class="zoomer">
                <div class="card back">

                    <div class="b-hdr">
                        <span class="x">FARMER <em>ID</em> CARD</span><span class="y">चा उपयोग होणाऱ्या प्रमुख 14 योजना व सेवा</span>
                    </div>

                    <table class="b-tbl">
                        <colgroup><col style="width:3.4mm" /><col style="width:18.6mm" /><col style="width:31mm" /></colgroup>
                        <tr><th>क्र.</th><th>योजना / सेवा</th><th>Farmer ID चा उपयोग</th></tr>
                       <tr><td class="n r">1</td><td class="s">MahaDBT Farmer</td><td class="u">कृषी योजना अर्ज / शेतकरी ओळख</td></tr>
<tr><td class="n g">2</td><td class="s">PM-KISAN</td><td class="u">शेतकरी नोंदणी व लाभार्थी पडताळणी</td></tr>
<tr><td class="n b">3</td><td class="s">PM Fasal Bima Yojana</td><td class="u">पीक विमा नोंदी व प्रक्रिया</td></tr>
<tr><td class="n p">4</td><td class="s">कृषी तळे/जलसंचारण</td><td class="u">कृषी योजनांमध्ये लाभार्थी ओळख</td></tr>
<tr><td class="n o">5</td><td class="s">सौर कृषी पंप योजना</td><td class="u">पात्रता/अर्ज प्रक्रियेत कृषी नोंदी</td></tr>
<tr><td class="n g">6</td><td class="s">शेतकरी उत्पादक संस्था (FPO)</td><td class="u">शेतकरी ओळख व कृषी डेटा कामे</td></tr>
<tr><td class="n g">7</td><td class="s">Farmer Registry / AgriStack</td><td class="u">शेतकरी व कृषी नोंदी डिजिटल जोडणी</td></tr>
<tr><td class="n m">8</td><td class="s">पीक नोंदणी</td><td class="u">शेतकरी/जमीन/पीक माहितीशी जोडणी</td></tr>
<tr><td class="n p">9</td><td class="s">कृषी विभागाच्या डिजिटल सेवा</td><td class="u">शेतकरी पडताळणी व सेवा वितरण</td></tr>
<tr><td class="n r">10</td><td class="s">कृषी कर्जांशी संबंधित सेवा</td><td class="u">डिजिटल कृषी प्रक्रियांत ओळख</td></tr>
<tr><td class="n b">11</td><td class="s">कृषी बाजारपेठ सेवा</td><td class="u">कृषी उत्पादन डिजिटल सेवांमध्ये</td></tr>
<tr><td class="n b">12</td><td class="s">कृषी सल्ला/डिजिटल सेवा</td><td class="u">शेतकऱ्यांची माहिती जोडण्यासाठी</td></tr>
<tr><td class="n g">13</td><td class="s">शासकीय कृषी लाभ योजना</td><td class="u">पात्रता व लाभार्थी डेटाबेसमध्ये</td></tr>
<tr><td class="n o">14</td><td class="s">भविष्यातील कृषी डिजिटल सेवा</td><td class="u">एकाच Farmer ID वर विविध सेवा जोडणे</td></tr>
                    </table>

                   <div class="b-land">
                        <div class="lh">जमिनीची माहिती</div>
                        <asp:Literal ID="litLands" runat="server" />
                    </div>

                    <div class="b-note">
                        <div class="nb">महत्वाची सूचना :</div>
                        <ul>
                            <li><div class="fit">हे कार्ड केवळ माहिती/सेवा सुलभ करण्यासाठी तयार केलेले DEMO/खासगी सेवा कार्ड आहे.</div></li>
                            <li><div class="fit">हे भारत सरकार, महाराष्ट्र शासन किंवा कोणत्याही शासकीय विभागाचे अधिकृत ओळखपत्र नाही.</div></li>
                            <li><div class="fit">Farmer ID चा प्रत्यक्ष वापर संबंधित शासकीय पोर्टलच्या नियम व पात्रतेनुसार होईल.</div></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="no-print">
                       <button type="button" class="btn btn-print" onclick="window.print();">🖨️ प्रिंट</button>
            <button type="button" id="btnPdf" class="btn btn-pdf" onclick="downloadCard('pdf');">📄 PDF डाउनलोड</button>
            <button type="button" id="btnJpg" class="btn btn-jpg" onclick="downloadCard('jpg');">🖼️ JPG डाउनलोड</button>
            <asp:HyperLink ID="hlEdit" runat="server" CssClass="btn" Text="✏️ दुरुस्ती" />
            <a href="farmer_id_DownloadForm.aspx" class="btn">← यादीकडे परत</a>
            <a href="farmer_id_form.aspx" class="btn">➕ नवीन नोंदणी</a>
        </div>

    </asp:Panel>
</form>

<script>
    // Shrinks text that is too long for its box so nothing gets cut off on the card
    function fitAll() {
        var els = document.querySelectorAll('.fit, .b-tbl td.s, .b-tbl td.u');
        for (var i = 0; i < els.length; i++) {
            var el = els[i];
            el.style.fontSize = '';
            var start = parseFloat(window.getComputedStyle(el).fontSize);
            var s = start, guard = 0;
            var minScale = el.closest('.pg, .b-tbl, .b-note') ? 0.85 : 0.6;   // back-side text may shrink only 15%
            while (el.scrollWidth > el.clientWidth + 0.5 && s > start * minScale && guard++ < 80) {
                s -= 0.2;
                el.style.fontSize = s + 'px';
            }
        }
    }
    window.addEventListener('load', fitAll);
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(fitAll);
    window.addEventListener('beforeprint', fitAll);
    window.addEventListener('afterprint', fitAll);
</script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script>
    // Front + back are captured at real card size (zoom is reset temporarily),
    // then combined into ONE JPG or ONE PDF page.
    async function downloadCard(type) {
        var btns = [document.getElementById('btnPdf'), document.getElementById('btnJpg')];
        var zoomers = document.querySelectorAll('.zoomer');
        var oldZoom = [], oldY = window.scrollY;

        btns.forEach(function (b) { b.disabled = true; });
        try {
            // 1) reset zoom so html2canvas captures accurately
            for (var i = 0; i < zoomers.length; i++) { oldZoom[i] = zoomers[i].style.zoom; zoomers[i].style.zoom = '1'; }
            window.scrollTo(0, 0);
            if (document.fonts && document.fonts.ready) await document.fonts.ready;
            fitAll();
            await new Promise(function (r) { setTimeout(r, 150); });

            // 2) capture front and back
            var opts = { scale: 6, useCORS: true, backgroundColor: '#ffffff', logging: false, scrollX: 0, scrollY: 0 };
            var front = await html2canvas(document.querySelector('.card.front'), opts);
            var back = await html2canvas(document.querySelector('.card.back'), opts);

            var idEl = document.getElementById('<%= lblFarmerId.ClientID %>');
            var name = ((idEl && idEl.textContent) || 'card').replace(/[^\w\-]+/g, '_');

            if (type === 'jpg') {
                // 3a) combine both sides into a single image
                var pad = Math.round(front.width * 0.05);
                var c = document.createElement('canvas');
                c.width = front.width + pad * 2;
                c.height = front.height + back.height + pad * 3;
                var ctx = c.getContext('2d');
                ctx.fillStyle = '#ffffff';
                ctx.fillRect(0, 0, c.width, c.height);
                ctx.drawImage(front, pad, pad);
                ctx.drawImage(back, pad, pad * 2 + front.height);

                var a = document.createElement('a');
                a.href = c.toDataURL('image/jpeg', 0.95);
                a.download = 'Farmer_ID_' + name + '.jpg';
                document.body.appendChild(a); a.click(); document.body.removeChild(a);
            } else {
                // 3b) one A4 page, both sides at real size (85 x 54 mm)
                var pdf = new window.jspdf.jsPDF({ orientation: 'p', unit: 'mm', format: 'a4' });
                var x = (210 - 85) / 2;
                pdf.addImage(front.toDataURL('image/jpeg', 0.95), 'JPEG', x, 15, 85, 54);
                pdf.addImage(back.toDataURL('image/jpeg', 0.95), 'JPEG', x, 15 + 54 + 10, 85, 54);
                pdf.save('Farmer_ID_' + name + '.pdf');
            }
        } catch (err) {
            alert('डाउनलोड करताना अडचण आली: ' + err.message);
        } finally {
            // 4) restore the screen zoom
            for (var j = 0; j < zoomers.length; j++) zoomers[j].style.zoom = oldZoom[j];
            window.scrollTo(0, oldY);
            fitAll();
            btns.forEach(function (b) { b.disabled = false; });
        }
    }
</script>
</body>
</html>
