<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="welcomeFriendbook.aspx.cs" Inherits="prjWebCsFriendsBook.welcomeFriendBook" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Friendbook.com</title>
    <link href="myStyles/Style.css" rel="stylesheet" type="text/css" />
    <script src="js/bootstrap.min.js"></script>
    <style>
        .btnExtraSignup {
            float: right;
        }
        .androidHomeBtn {
            margin-right: 40px;
        }
        .btnSignupBottom {
            margin:20px auto 0;
        }
        .footerExtra {
            display:inline;
            padding:30px 20px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="home-header">
            <asp:Image ID="imgLogo" runat="server" ImageUrl="myImages/logo.png" />
        </div>
        <section class="container container-full split">
            <div class="row home-page-top split">
                <div class="col-sm-12 col-md-5 ll-voice-plug">
                    <asp:Image ID="imgCircleIcon" CssClass="hidden-sm hidden-xs" runat="server" ImageUrl="myImages/circleIcon.png" />
                    <h1 class="stylin">MEET FUN <br /> SINGLES !</h1>
                </div>
                <div class="col-sm-12 col-md-7 signup-home">
                    <asp:Image ID="imgRegisterHeader" CssClass="main-img" runat="server" ImageUrl="myImages/registerHeader.png" />
                    <p>
                        <span>
                            Lavalife wants to put the excitement back in dating. We match your interests to help you break the ice and give you online dating 
                            tips along the way to make sure you have the best experience possible. Get started today.
                        </span>
                    </p>
                    <div class="col-md-12 signup-login-holder">
                        <div class="col-md-1 col-sm-1 col-xs-1"></div>
                        <div class="col-md-5 col-sm-5 col-xs-6">
                            <asp:Button ID="btnRegisterHome" runat="server" Text="Sign Up" CssClass="signup-home-btn btnExtraSignup" OnClick="btnRegisterHome_Click"/>
                        </div>
                        <div class="col-md-5 col-sm-5 col-xs-6">
                            <asp:Button ID="btnLoginHome" runat="server" Text="Login" CssClass="login-home-btn" OnClick="btnLoginHome_Click"/>
                        </div>
                        <div class="col-md-1 col-sm-1 col-xs-1"></div>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </div>
            <div class="clearfix"></div>
        </section>
        <section class="section-two">
            <div class="overlay">
                <h1 class="light">Meet more people, spark more conversations and have more fun !</h1>
                <h3>SIGN UP NOW FOR YOUR 7-DAY FREE TRIAL.</h3>
            </div>
        </section>
        <section class="section-three">
            <div class="col-md-2 col-sm-2"></div>
            <div class="col-md-8 col-sm-8">
                <h1 class="light">How Lavalife Works</h1>
                <h2>
                    Since 2001, Lavalife.com has been committed to helping its members find dates, relationships and even soul mates. It's all in our:
                </h2>
                <div class="col-md-12">
                    <div class="col-md-4">
                        <div class="feature">
                            <div class="feat-icon">
                                <asp:Image ID="imgTime" runat="server" ImageUrl="myImages/quickTime.png" />
                            </div>
                            <p>Quick sign up process-under 10 minutes!</p>
                            <div class="screen-shot">
                                <asp:Image ID="imgQuickSignup" runat="server" ImageUrl="myImages/quickSignup.png" />
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature">
                            <div class="feat-icon">
                                <asp:Image ID="Image1" runat="server" ImageUrl="myImages/compass.png" />
                            </div>
                            <p>Easy-to-use search, <br /> messaging and notifications.</p>
                            <div class="screen-shot">
                                <asp:Image ID="Image2" runat="server" ImageUrl="myImages/easySearch.png" />
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature">
                            <div class="feat-icon">
                                <asp:Image ID="Image3" runat="server" ImageUrl="myImages/science.png" />
                            </div>
                            <p>New "In Common" feature that shows you exactly what makes you click.</p>
                            <div class="screen-shot">
                                <asp:Image ID="Image4" runat="server" ImageUrl="myImages/commonFeature.png" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-2 col-sm-2"></div>
            <div class="clearfix"></div>
        </section>
        <section class="section-four">
            <div class="col-md-2 col-sm-2"></div>
            <div class="col-md-8 col-sm-8">
                <div class="col-lg-6 col-sm-4"></div>
                <div class="col-lg-6 col-sm-8" style="max-width:500px;">
                    <div class="on-the-go">
                        <asp:Image ID="Image5" runat="server" ImageUrl="myImages/logo.png" />
                        <h1 class="light">Take the Fun with You.</h1>
                        <p>
                            Take the fun with you with the Lavalife.com dating app for
                            <a target="_blank" href="https://play.google.com/store/apps/details?id=com.lavalife.mobile&referrer=utm_source%3Dwebsite%26utm_medium%3Dweb"><span>Android</span></a>
                            and
                            <a target="_blank" href="https://apps.apple.com/ca/app/lavalife/id888082770?utm_source=website&utm_medium=web&utm_id=1"><span>iOS</span></a>
                            . The app offers all the same features as the website plus exclusive app-only bonuses like LavaLounge. Download the app now !
                        </p>
                        <div class="positionChange" style="position:absolute;bottom:0px;">
                            <a target="_blank" href="https://apps.apple.com/ca/app/lavalife/id888082770?utm_source=website&utm_medium=web&utm_id=1">
                                <asp:Image CssClass="androidHomeBtn" ID="Image7" runat="server" ImageUrl="myImages/appStore.png" />
                            </a>
                            <a target="_blank" href="https://play.google.com/store/apps/details?id=com.lavalife.mobile&referrer=utm_source%3Dwebsite%26utm_medium%3Dweb">
                                <asp:Image  ID="Image6" runat="server" ImageUrl="myImages/androidStore.png" />
                            </a>
                        </div>
                    </div>
                </div>
                <div class="clearfix"></div>
            </div>
            <div class="col-md-2 col-sm-2"></div>
            <div class="clearfix"></div>
        </section>
        <section class="section-three">
            <div class="col-md-3"></div>
            <div class="col-md-6">
                <h1 class="light" style="margin-top:0; font-size:40px;">
                    We're all about
                    <br />
                    <span>Fun, Pressure-Free Dating</span>
                </h1>
                <p style="height:auto !important; max-width:600px">
                    At Lavalife.com, we believe that dating should be fun. We also believe it should be stress-free! 
                    Kick the common dating myths to the curb and start meeting great new people today. Need some help along the way? 
                    Follow us on social media by clicking the buttons below.
                </p>
                <asp:Button ID="Button1" runat="server" Text="Sign Up" CssClass="signup-home-btn btnSignupBottom" OnClick="btnRegisterHome_Click"/>
            </div>
            <div class="col-md-3"></div>
            <div class="clearfix"></div>
        </section>
        <div class="landing-footer">
            <div id="footer" class=" hidden-sm hidden-xs">
                <footer class="container">
                    <div class="col-md-3" style="text-align:left;">
                        <asp:Image CssClass="footerExtra" ID="Image8" runat="server" ImageUrl="myImages/grayLogo.png" />
                    </div>
                    <div class="col-md-9">
                        <p class="terms">
                            All images design and other intellectual materials and copyrights © 2015 Lavalife Ltd. All Rights Reserved.
                            This is an adult service. By selecting any of the options above and/or creating your Lavalife profile, you are confirming that you are 18 years of age or older. 
						    Please be sure you have read and agree to our policies including our Terms of Service and Privacy Policy.
                        </p>
                    </div>
                </footer>
            </div>
        </div>
    </form>
</body>
</html>
