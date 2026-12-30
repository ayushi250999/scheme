<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="Scheme.Login" %>

<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Maharashtra Online Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="CSS/login.css" rel="stylesheet" />
    <link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
</head>

<body>

    <form id="form1" runat="server">

        <!-- HEADER -->
        <header class="header-wrapper">

            <div class="logo-group">

                <svg class="logo-img"
                    viewBox="0 0 120 100"
                    xmlns="http://www.w3.org/2000/svg">

                    <path d="M50 10 L60 30 L40 30 Z" fill="#f29320" />
                    <rect x="40" y="30" width="40" height="40" fill="#f29320" />
                    <rect x="45" y="35" width="30" height="10" fill="#fff" />
                    <circle cx="60" cy="60" r="5" fill="#fff" />

                    <text x="75"
                        y="60"
                        font-family="Arial, sans-serif"
                        font-weight="bold"
                        font-size="18"
                        fill="#2eab5d">
                    आपले
                </text>

                    <text x="75"
                        y="80"
                        font-family="Arial, sans-serif"
                        font-weight="bold"
                        font-size="18"
                        fill="#f29320">
                    सरकार
                </text>

                </svg>


                <svg class="logo-img"
                    viewBox="0 0 100 100"
                    xmlns="http://www.w3.org/2000/svg">

                    <defs>
                        <radialGradient id="goldGrad"
                            cx="50%"
                            cy="50%"
                            r="50%">

                            <stop offset="0%" stop-color="#ffee58" />
                            <stop offset="100%" stop-color="#f9a825" />

                        </radialGradient>
                    </defs>

                    <circle cx="50"
                        cy="50"
                        r="48"
                        fill="url(#goldGrad)" />

                    <circle cx="50"
                        cy="50"
                        r="40"
                        fill="none"
                        stroke="#f57f17"
                        stroke-width="1" />

                    <path d="M50 25 L58 45 L42 45 Z"
                        fill="#2eab5d" />

                    <rect x="42"
                        y="45"
                        width="16"
                        height="25"
                        fill="#2eab5d" />

                    <circle cx="50"
                        cy="55"
                        r="3"
                        fill="#fff" />

                    <line x1="25"
                        y1="70"
                        x2="75"
                        y2="70"
                        stroke="#2eab5d"
                        stroke-width="3" />

                    <line x1="50"
                        y1="70"
                        x2="50"
                        y2="85"
                        stroke="#2eab5d"
                        stroke-width="2" />

                </svg>

            </div>


            <div class="header-text">

                <div class="line-1">
                    <span class="orange">आपले सरकार</span>
                    <span class="green">सेवा</span>
                </div>

                <div class="line-2">
                    केंद्र
                </div>

            </div>

        </header>


        <!-- MAIN CONTENT -->

        <main class="main-container">

            <div class="grid-wrapper">


                <!-- LOGIN CARD -->

                <div class="card login-card">

                    <div class="card-header">
                        <span>➡️</span>
                        VLE Sign In
                    </div>


                    <div class="login-body">

                        <!-- USER ID -->

                        <div class="form-group">

                            <asp:TextBox
                                ID="txtUserId"
                                runat="server"
                                CssClass="form-control"
                                placeholder="User Name">
                            </asp:TextBox>

                        </div>


                        <!-- PASSWORD -->

                        <div class="form-group">

                            <div class="password-wrapper">
                                <asp:TextBox
                                    ID="txtPassword"
                                    runat="server"
                                    TextMode="Password"
                                    CssClass="form-control password-input"
                                    placeholder="Password">
                                </asp:TextBox>
                                <label class="password-toggle">
                                    <input type="checkbox"  class="password-checkbox" />
          
                                    <i class="fas fa-eye"></i>
                                    <i class="fas fa-eye-slash"></i>
                                </label>
                            </div>

                        </div>


                        <!-- CAPTCHA -->

                        <div class="captcha-row">

                            <asp:Label
                                ID="lblCaptcha"
                                runat="server"
                                CssClass="captcha-text">
                            </asp:Label>


                            <asp:TextBox
                                ID="txtCaptcha"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter Captcha">
                            </asp:TextBox>


                            <div class="captcha-actions">

                                <asp:Button
                                    ID="btnRefreshCaptcha"
                                    runat="server"
                                    Text="Refresh"
                                    CssClass="btn btn-primary"
                                    CausesValidation="false"
                                    OnClick="btnRefreshCaptcha_Click" />

                            </div>

                        </div>


                        <!-- ERROR MESSAGE -->

                        <asp:Label
                            ID="lblMessage"
                            runat="server"
                            CssClass="login-message">
                        </asp:Label>


                        <!-- LOGIN BUTTON -->

                        <asp:Button
                            ID="btnLogin"
                            runat="server"
                            Text="LOGIN" ForeColor="Black"
                            CssClass="btn-login"
                            OnClick="btnLogin_Click" />


                        <!-- FORGOT PASSWORD -->

                        <asp:HyperLink
                            ID="lnkForgotPassword"
                            runat="server" ForeColor="red"
                            NavigateUrl="ForgotPassword.aspx"
                            CssClass="forgot-pass">

                        Forgot Password?

                        </asp:HyperLink>
                        <asp:HyperLink
                            ID="lnkHome"
                            runat="server" ForeColor="#8bc34a"
                            NavigateUrl="Home.aspx"
                            CssClass="forgot-pass">

    ← Go to Home Page

                        </asp:HyperLink>
                    </div>

                </div>


                <!-- RIGHT COLUMN -->

                <div class="right-column-wrapper">


                    <!-- HIGHLIGHTS -->

                    <div class="card highlight-card">

                        <div class="card-header">
                            <span>✔️</span>
                            Highlights
                        </div>


                        <div class="highlight-body">

                            <p>
                                प्रति शनि आपले सरकार सेवा केंद्र बंद राहील.
                            यामध्ये महसूल विभागाची, नागरिकांची, कार्यालयाची वेळ
                            सकाळी १०:०० ते संध्याकाळी ५:४५ व इतर कार्यात
                            ११:०० ते सायं ५:०० अशी असेल.

                            <br />
                                <br />

                                यासाठी सर्व संबंधितांनी जाणीवपूर्वक या बदलांचे
                            पालन करावे. आपल्या सोयीसाठी ही माहिती सादर केली आहे.

                            <br />
                                <br />

                                <a href="https://www.mahaonline.gov.in"
                                    target="_blank"
                                    style="color: #333; text-decoration: underline;">https://www.mahaonline.gov.in

                                </a>

                                वर सर्व सुविधा उपलब्ध आहेत.

                            <br />
                                <br />

                                आपली कोणतीही माहिती आमच्याशी संपर्क साधण्यासाठी
                            वापरली जाऊ शकते. आम्ही वापरकर्त्यांच्या गोपनीयतेचे
                            रक्षण करतो.

                            </p>

                        </div>

                    </div>


                    <!-- COMMON NOTICE -->

                    <div class="card notice-card">

                        <div class="card-header">

                            <span>📄</span>
                            Common Notice

                        </div>

                        <div class="notice-body">
                        </div>

                    </div>


                </div>

            </div>

        </main>


        <!-- FOOTER -->

        <footer class="footer">

            <span>कॉपीराइट © 2021 Maharashtra Information Technology
            Corporation Limited, सर्व हक्क सुरक्षित
            </span>

            <span class="footer-logo">MahaIT
            </span>

        </footer>

    </form>
    <script>
    document.addEventListener("DOMContentLoaded", function () {

        const passwordInput = document.getElementById("<%= txtPassword.ClientID %>");
        const checkbox = document.querySelector(".password-checkbox");
        const eyeIcon = document.querySelector(".fa-eye");
        const eyeSlashIcon = document.querySelector(".fa-eye-slash");

        if (!passwordInput || !checkbox) {
            return;
        }

        checkbox.addEventListener("change", function () {

            if (this.checked) {
                passwordInput.type = "text";

                if (eyeIcon) eyeIcon.style.display = "none";
                if (eyeSlashIcon) eyeSlashIcon.style.display = "inline-block";
            }
            else {
                passwordInput.type = "password";

                if (eyeIcon) eyeIcon.style.display = "inline-block";
                if (eyeSlashIcon) eyeSlashIcon.style.display = "none";
            }
        });

    });
    </script>
</body>
</html>
