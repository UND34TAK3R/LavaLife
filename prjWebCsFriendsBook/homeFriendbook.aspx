 <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="homeFriendbook.aspx.cs" Inherits="prjWebCsFriendsBook.homeFriendBook" %>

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
        .userNameSearch {
            margin-top: 0px;
            cursor: pointer;
            color: #757575 !important;
            font-weight: 500;
            font-size: 13px;
        }

        .fix {
            padding-right: 0px !important;
        }

        .SeachFields {
            margin-top: 0px;
            color: #757575 !important;
            font-weight: 500;
            font-size: 13px;
            padding-left:0px;
            margin-right:15px;
        }
        .searchBox {
            -webkit-appearance:auto;
        }

        .usernameSearchPop {
            padding-bottom: 200px;
            display: block;
            z-index:999999999 !important;
        }
        .usernamepop {
            padding-left: 0px;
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

       
        #open-mini-view {
            position: fixed;
            top: 150px;
            width: 300px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            padding: 20px;
            z-index: 1000;
        }

        .avatar {
            object-fit:inherit;
        }

        .mini-panel{
            position: fixed;
            top: 0;
            left: 100px;
            z-index: 1000;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            justify-items: center;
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
                            <asp:Button ID="lblBtnMail" CssClass="mailButton" runat="server" OnClick="lblBtnMail_Click"/>
                        </li>
                    </ul>
             </div>
         </div>
        <div class="main">
            <section class="container container-padding">
               <div class="search advanced-open col-xs-12">
                    <div class="regular-section col-xs-3" style="padding-right:5px;">
                        <asp:Label CssClass="SeachFields" ID="lblGenderHome" runat="server" Text="GENDER:" style="display:inline-block; width:auto; margin-right:5px;"></asp:Label>
                        <asp:DropDownList ID="cboGenderHome" CssClass="searchBox" runat="server" style="width:calc(100% - 80px); display:inline-block;"></asp:DropDownList>
                    </div>
                    <div class="regular-section col-xs-3" style="padding-right:5px;">
                        <asp:Label CssClass="SeachFields" ID="lblRaceHome" runat="server" Text="ETHNICITY:" style="display:inline-block; width:auto; margin-right:5px;"></asp:Label>
                        <asp:DropDownList ID="cboRaceHome" CssClass="searchBox" runat="server" style="width:calc(100% - 90px); display:inline-block;"></asp:DropDownList>
                    </div>
                    <div class="regular-section col-xs-2" style="padding-right:5px;">
                        <asp:Label CssClass="SeachFields" ID="lblCity" runat="server" Text="CITY:" style="display:inline-block; width:auto; margin-right:5px;"></asp:Label>
                        <asp:DropDownList ID="cboCityHome" CssClass="searchBox" runat="server" style="width:calc(100% - 50px); display:inline-block;"></asp:DropDownList>
                    </div>
                    <div class="regular-section col-xs-3" style="padding-right:5px;">
                        <asp:Label CssClass="SeachFields" ID="lblLanguage" runat="server" Text="LANGUAGE:" style="display:inline-block; width:auto; margin-right:5px;"></asp:Label>
                        <asp:DropDownList ID="cboLanguageHome" CssClass="searchBox" runat="server" style="width:calc(100% - 95px); display:inline-block;"></asp:DropDownList>
                    </div>
                    <div class="col-xs-3">
                        <asp:Button ID="btnSearch" CssClass="sign-up" runat="server" Text="Search" OnClick="btnSearch_Click" style="width:100%;"/>
                    </div>
                    <div class="modal" data-backdrop="static" id="advanced-search-modal"></div>
                </div>
                <asp:Panel CssClass="mini-panel" ID="pnlMiniAvatar" runat="server">
                    <div id="open-mini-view">
                            <asp:Button ID="btnCloseMini" runat="server" OnClick="btnCloseMini_Click" cssClass="close-modal" />
                                <div class="user-info-mini col-xs-12">
                                    <h2>
                                        <asp:Label ID="lblNameMiniUser" runat="server"></asp:Label>
                                    </h2>
                                    <ul>
                                        <li>
                                            City: <asp:Label ID="lblUserMiniCity" runat="server"></asp:Label>
                                        </li>
                                        <li>
                                            Religion: <asp:Label ID="lblUserMiniReligion" runat="server"></asp:Label>
                                        </li>
                                        <li>
                                            Ethnicity: <asp:Label ID="lblUserMiniEthnicity" runat="server"></asp:Label>
                                        </li>
                                        <li>
                                            Height: <asp:Label ID="lblUserMiniHeight" runat="server"></asp:Label>
                                        </li>
                                    </ul>
                                    <asp:Button ID="btnSeeMore" CssClass="sign-up" OnClick="btnSeeMore_Click" runat="server" Text="See More >>" />
                                </div>
                           </div>
                </asp:Panel>
                <div class="container" style="padding:25px; padding-top:0px; min-height: 900px">
                    <div id="search-holder" class="col-xs-12" style="position:relative;">
                        <div class="grid">
                            <!-- Used this for reference:  
                                https://stackoverflow.com/questions/73254096/how-to-dynamically-create-a-card-button-object-on-asp-net-webpage-based-on-entri 
                                https://stackoverflow.com/questions/344047/how-to-access-the-item-being-data-bound-during-itemdatabound
                                -->
                            <asp:Repeater ID="rptProfiles" OnItemDataBound="rptProfiles_ItemDataBound" runat="server">
                                <ItemTemplate>
                                    <div style="border: solid black 1px;width:170px;height:280px; margin-right:10px;margin-bottom:10px; padding-top:5px;">
                                        <div style="text-align:center;">
                                            <asp:Image CssClass="avatar" ID="imgUserProfile" Height="150px" Width="150px" ImageUrl="myImages/ll_profile_male_img.png" runat="server" />
                                            <h3><asp:Label ID="lblUsername" runat="server"></asp:Label></h3>
                                            <asp:Label ID="lblProfileDetails" runat="server"></asp:Label>
                                            <asp:Button ID="btnOpenDetails" CssClass="sign-up" OnClick="btnOpenDetails_Click" runat="server" Text="See Details" />
                                         </div>
                                     </div>
                                 </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </section>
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
