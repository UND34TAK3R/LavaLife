<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loginFriendbook.aspx.cs" Inherits="prjWebCsFriendsBook.loginFriendsBook" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Login - Friendbook</title>
    <link href="myStyles/Style.css" rel="stylesheet" type="text/css"/>
    <style>
    	label {
    		color: #757575;
    		font-size: 13px;
    	}

	.label {
		color:#212121 !important;
		padding-left:0px !important;
		font-family:"Open Sans", sans-serif !important;
		font-size:14px !important;
		font-weight: 500 !important;
	}

	h2{
		margin-top: 12px;
		text-align: left;
		line-height: 25px;
		margin: 10px 0;
		color: #ff0000;
		font-weight: 300;
		padding-left: 50px;
		/*! background-repeat: repeat-y; */
	}

	.selectric{
		border-color:#e5e5e5 !important;
	}

	input {
		color:#212121;
		border-color:#e5e5e5 !important;
	}

	.devider-line{
		margin-top:30px;
	}

	.itemPanel{
		-webkit-box-shadow: 0px 2px 2px 1px #555;
		-moz-box-shadow: 0px 2px 2px 1px #555;
		box-shadow: 0px 2px 2px 1px #555;
		border:solid 1px #757575;
	}

	.crop-cancel{
		display:none;
	}

   		.bgSignup {
   			position: fixed; 
			margin: 0px; 
			padding: 0px; 
			width: 100%; 
			height: 100%; 
			z-index: -1; 
			left: 0px;
			top: 0px;
   		}
   		.labelSignup {
   			color: #757575;
   			font-size: 13px;
   			display: block;
   			margin-top: 10px;
   			margin-bottom: 2px;
   			font-family: "Open Sans", sans-serif;
   			font-weight: 500;
   		}
   		.footerImg {
			margin-top: 40px;
   		}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="wrap">
			<a id="logo-signup" class="visible-lg visible-md visible-sm" href="welcomeFriendbook.aspx"></a>
			<section class="container" style="min-width:300px !important">
				<div class="row login-holder">
					<div class="col-lg-8 col-md-8 col-sm-8 hidden-xs login-left"></div>
					<div id="login" class="col-lg-4 col-md-4 col-sm-12">
						<div class="lil-logo">
							<asp:Image ID="imgSmallLogoRegister" runat="server" ImageUrl="myImages/smallRegisterLogo.png" />
						</div>
						<h2>
							Log in
							<br />
							<span>WELCOME BACK TO LAVALIFE!</span>
						</h2>
						<asp:Label ID="lblError" CssClass="form-error" runat="server"></asp:Label>
						<div class="step-content">
							<div class="errors-holder"></div>
							<div class="form-group">
								<asp:Label ID="lblEmail" CssClass="labelSignup" runat="server" Text="Email Address"></asp:Label>
								<asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
							</div>
							<div class="form-group">
								<asp:Label ID="lblPassword" CssClass="labelSignup" runat="server" Text="Password"></asp:Label>
								<asp:TextBox ID="txtPassword" TextMode="Password" runat="server"></asp:TextBox>
							</div>
							<asp:Button ID="btnLogin" runat="server" OnClick="btnLogin_Click" Text="LOGIN" CssClass="sign-up" />
							<div class="devider-line"></div>
							<div class="sign-up-facebook">
								<p>
									Not a member yet?
									<asp:LinkButton ID="btnRegister" OnClick="btnRegister_Click" runat="server" Font-Bold="True" >Sign Up.</asp:LinkButton>
								</p>
							</div>
						</div>
					</div>
				</div>
			</section>
			<div id="footer" class="hidden-sm hidden-xs">
				<footer class="container" style="min-width:300px !important;">
					<div class="col-md-1"></div>
					<div class="col-md-2">
						<asp:Image ID="imgFooterRegister" runat="server" CssClass="footerImg" ImageUrl="/myImages/ll_logodotcom_footer.png" />
					</div>
					<div class="col-md-8">
						<p class="terms" style="text-transform:capitalize;">
							All images design and other intellectual materials and copyrights 
							© 2015 Lavalife Ltd. All Rights Reserved. This is an adult service. By selecting any of the options above and/or creating your Lavalife profile, 
							you are confirming that you are 18 years of age or older. Please be sure you have read and agree to our Privacy Policy and Terms of Use</p>
					</div>
					<div class="col-md-1"></div>
				</footer>
			</div>
        </div>
        <div class="backstretch" style="left: 0px; top: 0px; overflow: hidden; margin: 0px; padding: 0px; height: 919px; width: 100%; z-index: -999999; position: fixed;">
	        <asp:Image ID="imgBgSignup" runat="server" ImageUrl="myImages/signupBg.jpg" CssClass="bgSignup" />
        </div>
    </form>
</body>
</html>
