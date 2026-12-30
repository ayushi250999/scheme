<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ForgotPassword.aspx.cs"
    Inherits="Scheme.ForgotPassword" %>

<!DOCTYPE html>

<html lang="en">

<head runat="server">

    <meta charset="UTF-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0" />

    <title>Forgot Password - Maharashtra Online Portal</title>

    <link href="CSS/forgotpassword.css" rel="stylesheet" />
        <link href="CSS/login.css" rel="stylesheet" />


</head>

<body>

<form id="form1" runat="server">

    <!-- HEADER -->

    <header class="header-wrapper">

        <div class="logo-group">

            <svg class="logo-img"
                 viewBox="0 0 120 100"
                 xmlns="http://www.w3.org/2000/svg">

                <path d="M50 10 L60 30 L40 30 Z"
                      fill="#f29320" />

                <rect x="40"
                      y="30"
                      width="40"
                      height="40"
                      fill="#f29320" />

                <rect x="45"
                      y="35"
                      width="30"
                      height="10"
                      fill="#fff" />

                <circle cx="60"
                        cy="60"
                        r="5"
                        fill="#fff" />

                <text x="75"
                      y="60"
                      font-family="Arial"
                      font-weight="bold"
                      font-size="18"
                      fill="#2eab5d">
                    आपले
                </text>

                <text x="75"
                      y="80"
                      font-family="Arial"
                      font-weight="bold"
                      font-size="18"
                      fill="#f29320">
                    सरकार
                </text>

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


    <!-- FORGOT PASSWORD -->

    <main class="forgot-container">

        <div class="forgot-card">

            <div class="forgot-header">

                🔐 Forgot Password

            </div>


            <div class="forgot-body">

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="message">
                </asp:Label>


                <!-- USERNAME -->

                <div class="form-group">

                    <asp:Label
                        ID="lblUsername"
                        runat="server"
                        Text="Username"
                        CssClass="form-label">
                    </asp:Label>

                    <asp:TextBox
                        ID="txtUsername"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter your User Name">
                    </asp:TextBox>

                </div>


                <!-- NEW PASSWORD -->

                <div class="form-group">

                    <asp:Label
                        ID="lblNewPassword"
                        runat="server"
                        Text="New Password"
                        CssClass="form-label">
                    </asp:Label>

                    <asp:TextBox
                        ID="txtNewPassword"
                        runat="server"
                        TextMode="Password"
                        CssClass="form-control"
                        placeholder="Enter new password">
                    </asp:TextBox>

                </div>


                <!-- CONFIRM PASSWORD -->

                <div class="form-group">

                    <asp:Label
                        ID="lblConfirmPassword"
                        runat="server"
                        Text="Confirm New Password"
                        CssClass="form-label">
                    </asp:Label>

                    <asp:TextBox
                        ID="txtConfirmPassword"
                        runat="server"
                        TextMode="Password"
                        CssClass="form-control"
                        placeholder="Confirm new password">
                    </asp:TextBox>

                </div>


                <!-- RESET -->

                <asp:Button
                    ID="btnResetPassword"
                    runat="server"
                    Text="RESET PASSWORD"
                    CssClass="btn-reset"
                    OnClick="btnResetPassword_Click" />


                <!-- BACK -->

                <asp:HyperLink
                    ID="lnkBack"
                    runat="server"
                    NavigateUrl="Login.aspx"
                    CssClass="btn-back">

                    ← Back to Login

                </asp:HyperLink>

            </div>

        </div>

    </main>


    <!-- FOOTER -->

    <footer class="footer">

        <span>
            कॉपीराइट © 2021 Maharashtra Information Technology
            Corporation Limited, सर्व हक्क सुरक्षित
        </span>

        <span class="footer-logo">
            MahaIT
        </span>

    </footer>

</form>

</body>

</html>