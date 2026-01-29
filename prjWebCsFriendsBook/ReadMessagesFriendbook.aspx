<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReadMessagesFriendbook.aspx.cs" Inherits="prjWebCsFriendsBook.ReadMessagesFriendbook" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Read - Friendbook</title>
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
            margin:auto;
            background-color: lightgray;
            padding:15px;
            right:15px;
            width:inherit;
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

          .main {
             background-color: white;
             max-width: 1170px;
             margin: 0 auto;
             padding: 30px;
             border-left: 1px solid #ccc;
             border-right: 1px solid #ccc;
             min-height: 800px;
          }

           .tabStyle {
                width: 100%;
                max-width: 700px;
                margin: 30px auto;
                border: 1px solid #e0e0e0;
                border-radius: 6px;
                border-collapse: collapse;
                background-color: #fafafa;
           }


            .rowHeader {
                width: 140px;
                background-color: #f5f5f5;
                color: #555;
                font-weight: 600;
                text-align: right;
                padding: 12px 15px;
                vertical-align: top;
                border-bottom: 1px solid #e0e0e0;
            }

           .rowContent {
                background-color: #ffffff;
                color: #333;
                padding: 12px 15px;
                border-bottom: 1px solid #e0e0e0;
                line-height: 1.6;
           }
            .box {
                width: 250px;
                height: 25px;
                border: 3px solid black;
                border-radius: 10px;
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
                       <asp:Image CssClass="pull-left avatar-me" ID="imgProfile" ImageUrl="myImages/ll_profile_blank_img.png" runat="server" />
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
                           <asp:Button ID="btnOpenMail" CssClass="mailButton" runat="server"  OnClick="btnOpenMail_Click"/>
                       </li>
                   </ul>
            </div>
        </div>
        <div class="main">
            <div>
                 <h2>Selected Message's Details</h2>
                 <hr />
                <table class="tabStyle">
                    <tr>
                        <td class="rowHeader">Title :</td>
                        <td class="rowContent"><asp:Label ID="lblTitle" runat="server" Font-Bold="true"></asp:Label></td>
                    </tr>
                    <tr>
                        <td class="rowHeader">From :</td>
                        <td class="rowContent"><asp:Label ID="lblSender" runat="server" Font-Bold="true"></asp:Label></td>
                    </tr>
                    <tr>
                        <td class="rowHeader">Date :</td>
                        <td class="rowContent"><asp:Label ID="lblDate" runat="server" Font-Bold="true"></asp:Label></td>
                    </tr>
                    <tr>
                        <td class="rowHeader">Message :</td>
                        <td class="rowContent"><asp:Label ID="lblMessage" runat="server" Font-Bold="true" Height="100px"></asp:Label></td>
                    </tr>
                </table>
                <p style="text-align:center">
                    <asp:Button ID="btnReturn" runat="server" cssClass="box sign-up" Text="<< Return to Inbox Messages" OnClick="btnReturn_Click" />
                </p>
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
         <div class="backstretch" style="left:0px;top: 0px; overflow:hidden; margin:0px; padding:0px; height:991px; width:100%; z-index:-999999;
         position: fixed;">
              <asp:Image ID="imgBackgroundHome" CssClass="backgroundHome" ImageUrl="myImages/lavalife_regist_welcome_fullscreen_blur.jpg" runat="server" />
         </div>
    </form>
</body>
</html>
