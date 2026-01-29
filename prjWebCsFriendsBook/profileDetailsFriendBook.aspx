<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="profileDetailsFriendBook.aspx.cs" Inherits="prjWebCsFriendsBook.profileDetailsFriendBook" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Homepage - Friendbook</title>
    <link href="myStyles/Style.css" rel="stylesheet" type="text/css" />
    <script src="js/bootstrap.min.js"></script>
    <style>
        .NameAge {
             color: #757575;
             font-size: 12px;
             padding: 0px;
             display: block;
             margin: 0px;
             text-align: left;
             font-weight: 400;
        }
        .mailButton {
            width: 36px;
            height: 36px;
            background: url("../myImages/ll_main_menu_ic_message-x2.png") no-repeat center;
            background-size: 36px 36px;
            border: none;
            cursor: pointer;
            padding: 0;
        }
        .backgroundHome {
            position:absolute;
            margin: 0px;
            padding: 0px;
            border: none;
            width:100%;
            height: 911px;
            max-height: none;
            max-width: none;
            z-index: -999999;
            top: 0px;
        }

        .footerImg {
            margin-top: 5px;
        }
        .footer-holder {
            position: relative;
            margin: auto;
            background-color: lightgray;
            padding: 12px;
            right: 15px;
            width: inherit;
            padding-bottom: 30px;
        }

        .footer-holder p {
            color:#bdbdbd;
            font-size: 9px;
            margin-bottom: 0px;
            margin-top: 20px;
            line-height:120%;
            font-weight:normal;
            text-align:center;
        }

         .footer-holder p a{
            font-weight:500;
            color:#b2b2b2;
            font-size:14px;
            margin:0 10px;
         }

         .profile-info {
            padding: 20px;
        }

        .profile-info p {
            margin: 8px 0;
            font-size: 14px;
        }
        .main {
             margin-bottom:0px;
        }

        .profile-details-holder {
            margin-top: 25px;
            padding-top: 35px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 6px 16px rgba(0,0,0,0.12);
            min-height: 600px;
            width: 100%;
            padding-right: 40px;
            padding-left: 40px;
        }

        .profile-details-holder img {
            max-width: 260px;
            width: 100%;
            border-radius: 8px;
        }

        .profile-details-holder .col-xs-4 {
            text-align: center;
        }

        .profile-info h4 {
            margin-top: 0;
            margin-bottom: 12px;
            font-weight: 600;
            color: #424242;
        }
        .profile-info p {
            margin: 6px 0;
            font-size: 14px;
            color: #616161;
        }

        .main h2 {
            margin-bottom: 4px;
            color: #424242;
        }

        .main h3 {
            margin-top: 0;
            color: #e91e63;
            font-weight: 400;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
            <div class="navbar navbar-default navbar-static-top container" role="navigation"
                  style="margin-bottom: 0px; border-left: 1px solid #ccc; border-right: 1px solid #ccc;">
                  <div class="col-xs-3 my-nav" style="padding-left:40px;">
                         <a id="logo" href="homeFriendbook.aspx"></a>
                     </div>  
                  <div class="col-xs-3 test" style="padding:0px;">
                         <ul class="main-nav">
                             <li>
                                 <a href="homeFriendbook.aspx" style="cursor:pointer;">Home</a>
                                 <span></span>
                                 <span></span>
                                 <span></span>
                             </li>
                         </ul>
                     </div>
                  <div class="col-xs-3 my-nav" style="padding-left:30px">
                         <div class="pull-left devider-horizontal"></div>
                         <div class="pull-left" style="padding-left:10px;">
                             <asp:Image CssClass="pull-left avatar-me" ID="imgProfile" runat="server" />
                             <p class="pull-right user-info">
                                 <asp:Label ID="lblUsernameHome" runat="server"></asp:Label>
                                 <asp:Label ID="lblNameAgeHome" runat="server" CssClass="NameAge"></asp:Label>
                             </p>
                         </div>
                     </div>
                  <div class="col-xs-3" style="padding-left:30px">
                         <div class="pull-left devider-horizontal"></div>
                         <ul class="notifications">
                             <li class="mail">
                                 <asp:Button ID="lblBtnMail" CssClass="mailButton" runat="server" OnClick="lblBtnMail_Click"/>
                             </li>
                         </ul>
                  </div>
              </div>
            <div class="main">
                <div class="container"">
                    <h2>
                        <asp:Label ID="lblUsername" runat="server"></asp:Label>
                    </h2>
                    <h3>
                        <asp:Label ID="lblNameAge" runat="server"></asp:Label>
                    </h3>
                    <hr />
                    <div class="profile-details-holder col-xs-12">
                        <div class="col-xs-4">
                            <asp:Image ID="imgProfileDetails" CssClass="profileDetailsImg" runat="server" />
                        </div>
                        <div class="col-xs-8">
                            <div class="profile-info">
                                <h4>About Me</h4>
                                <p><asp:Label ID="lblInterest" runat="server"></asp:Label></p>
                                <p><asp:Label ID="lblCity" runat="server"></asp:Label></p>
                                <p>Height: <asp:Label ID="lblHeight" runat="server"></asp:Label></p>
                                <p>Body Type: <asp:Label ID="lblBody" runat="server"></asp:Label></p>
                                <p>Ethnicity: <asp:Label ID="lblEthnicity" runat="server"></asp:Label></p>
                                <p>Religion: <asp:Label ID="lblReligion" runat="server"></asp:Label></p>
                                <p>Looking For: <asp:Label ID="lblLooking" runat="server"></asp:Label></p>
                                <p>Languages: <asp:Label ID="lblLanguage" runat="server"></asp:Label></p>
                                <p>Smoking: <asp:Label ID="lblSmoking" runat="server"></asp:Label></p>
                                <p>Drinking: <asp:Label ID="lblDrinking" runat="server"></asp:Label></p>
                                <p>Have Children: <asp:Label ID="lblHaveChildren" runat="server"></asp:Label></p>
                                <p>Want Children: <asp:Label ID="lblWantChildren" runat="server"></asp:Label></p>
                                <p>Income: <asp:Label ID="lblIncome" runat="server"></asp:Label></p>
                                <asp:Button ID="btnSendMessage" CssClass="sign-up" runat="server" Text="Send Them a Message !  >>" OnClick="btnSendMessage_Click" />
                            </div>
                        </div>
                     </div>
                    
                </div>
                <footer class="container">
                    <div class="footer-holder col-xs-12">
                        <div class="col-xs-3">
                            <asp:Image ID="llFooterImage" CssClass="footerImg" ImageUrl="myImages/grayLogo.png" runat="server" />
                        </div>
                        <div class="col-xs-7">
                            <div class="footer-links col-lg-12 col-md-12 col-sm-12">
                                <p>
                                    <a>Contact Us</a>
                                    <a>Privacy Policy</a>
                                    <a>Terms of Use</a>
                                    <a>Help</a>
                                </p>
                            </div>
                            <p>
                                ALL IMAGES DESIGN AND OTHER INTELLECTUAL MATERIALS AND COPYRIGHTS © 2015 LAVALIFE LTD. ALL RIGHTS RESERVED. 
                                THIS IS AN ADULT SERVICE. BY SELECTING ANY OF THE OPTIONS ABOVE AND/OR CREATING YOUR LAVALIFE PROFILE, 
                                YOU ARE CONFIRMING THAT YOU ARE 18 YEARS OF AGE OR OLDER. PLEASE BE SURE YOU HAVE READ AND AGREE TO OUR PRIVACY 
                                POLICY AND TERMS OF USE.
                            </p>
                        </div>
                        <div class="col-xs-2"></div>
                    </div>
                </footer>  
            </div>
        <div class="backstretch" style="left:0px;top: 0px; overflow:hidden; margin:0px; padding:0px; height:991px; width:100%; z-index:-999999;
             position: fixed;">
             <asp:Image ID="imgBackgroundHome" CssClass="backgroundHome" ImageUrl="myImages/lavalife_regist_welcome_fullscreen_blur.jpg" runat="server" />
        </div>
    </form>
</body>
</html>
