<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registerFriendbook.aspx.cs" Inherits="prjWebCsFriendsBook.registerFriendsBook" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Sign Up - Friendbook</title>
    <link href="myStyles/Style.css" rel="stylesheet" type="text/css" />
    <style>
	label {
		color:#757575;
		font-size:13px;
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
    	.dropDownLabel {
    		display: block;
    		white-space: nowrap;
    		overflow: hidden;
    		margin: 0 30px 0 0;
    		padding: 6px;
    		padding-left: 6px;
    		font-size: 12px;
    		line-height: 25px;
    		color: #444;
    		text-align: left;
    		text-indent: 10px;
    		height: 35px;
    		font-weight: 300;
    		color: #212121 !important;
    		padding-left: 0px !important;
    		font-family: "Open Sans", sans-serif !important;
    		font-size: 14px !important;
    		font-weight: 500 !important;
    		width: 100%;
    	}

		.selectricWrapper::after {
			content: '▾';
			position: absolute;
			right: 10px;
			top: 50%;
			transform: translateY(-50%);
			color: #555;
			font-size: 14px;
			pointer-events: none;
		}

    	.selectWrapper {
    		position: relative;
    		width: 100%;
    		border-color: #e5e5e5 !important;
    	}
		.selectWrapper::after {
			content: '▾';
			position: absolute;
			right: 10px;
			top: 50%;
			transform: translateY(-50%);
			color: #555;
			font-size: 14px;
			pointer-events: none;
		}
    	.subSpan {
			color: #757575;
			font-size: 12px;
			padding-top: 15px;
    	}
    	.titleSummary {
			 color: #757575;
			 margin: 0px;
			 font-size: 12px;
    	}
    	.Summary {
			color: #212121;
			font-weight: 500;
			font-size: 13px;
    	}

  </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="wrap">
			<a id="logo-signup" class="visible-lg visible-md visible-sm" href="welcomeFriendbook.aspx"></a>
			<section class="container" style="min-width:300px !important">
                <div class="row register-holder">
					<div class="col-md-8 hidden-sm hidden-xs" style="position: relative; height: 100%; padding: 0px;">
						<div class="backgrounds">
							<asp:Image ID="imgSignup" CssClass="selected" ImageUrl="myImages/signupImg.jpg" runat="server" />
						</div>
					</div>
					<div id="register" class="col-md-4 col-sm-12">
						<asp:Panel ID="pnlRegister1" runat="server">
							<div class="lil-logo">
								<asp:Image ID="imgSmallLogoRegister" runat="server"/>
							</div>
							<div class="step-1">
								<h2>
									Create Your Profile
									<br />
									<span>AND RECIEVE A 7-DAY FREE TRIAL</span>
								</h2>
								<asp:Label ID="lblError" CssClass="form-error" runat="server"></asp:Label>
								<div class="step-content">
									<div class="errors-holder"></div>
									<div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6" style="padding:0px; padding-right: 5px;">
										<asp:Label ID="lblFirstName" CssClass="labelSignup" runat="server" Text="First Name"></asp:Label>
										<asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
									</div>
									<div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6" style="padding:0px; padding-right: 5px;">
										<asp:Label ID="lblLastName" CssClass="labelSignup" runat="server" Text="Last Name"></asp:Label>
										<asp:TextBox ID="txtLastName" runat="server"></asp:TextBox>
									</div>
									<div class="form-group">
										<asp:Label ID="lblInterested" CssClass="labelSignup" runat="server" Text="I'm a"></asp:Label>
										<div class="selectric selectWrapper">
											<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboInterest" runat="server"></asp:DropDownList>
										</div>
									</div>
									<div class="form-group col-md-12 col-sm-12 col-xs-12" style="padding:0px;">
										<asp:Label ID="lblBday" CssClass="labelSignup" runat="server" Text="Birthday"></asp:Label>

										<div class="selectricWrapper selectric-col-md-5 selectric-col-sm-4 selectric-col-xs-4 selectric-select-small">
											<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboMonth" runat="server"></asp:DropDownList>
										</div>
										<div class="selectricWrapper selectric-col-md-3 selectric-col-sm-4 selectric-col-xs-4 selectric-select-small">
												<asp:DropDownList CssClass="dropDownLabel selectric"  ID="cboDay" runat="server"></asp:DropDownList>
										</div>
										<div class="selectricWrapper selectric-col-md-4 selectric-col-sm-4 selectric-col-xs-4 selectric-select-small">
											<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboYear" runat="server"></asp:DropDownList>
										</div>
									</div>
									<div class="form-group">
										<asp:Label ID="lblEmail" CssClass="labelSignup" runat="server" Text="Email Address"></asp:Label>
										<asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
									</div>
									<div class="form-group">
										<asp:Label ID="lblPassword" CssClass="labelSignup" runat="server" Text="Password"></asp:Label>
										<asp:TextBox ID="txtPassword" placeholder="Password" TextMode="Password" runat="server"></asp:TextBox>
									</div>
									<asp:Button ID="btnRegister" runat="server" Text="JOIN NOW" CssClass="sign-up" OnClick="btnRegister_Click" />
									<div class="devider-line"></div>
									<div class="sign-up-facebook">
										<p>
											Already a member ?
											<asp:LinkButton ID="btnLogin" OnClick="btnLogin_Click" runat="server" Font-Bold="True" >Log in.</asp:LinkButton>
										</p>
									</div>
								</div>
								<p class="dot-nav-holder">
									<span class="round-button current"></span>
									<span class="round-button"></span>
									<span class="round-button"></span>
								</p>
							</div>
						</asp:Panel>
						<asp:Panel ID="pnlRegister2" runat="server">
							<div class="lil-logo">
								<asp:Image ID="Image1" runat="server" ImageUrl="myImages/smallRegisterLogo.png" />
							</div>
							<div class="step-2">
								<h2>
									You're Almost There
									<br />
									<span>TELL US SOME MORE ABOUT YOU.</span>
								</h2>
								<asp:Label ID="lblError2" CssClass="form-error" runat="server"></asp:Label>
								<div class="step-content">
									<div class="errors-holder"></div>
									<div style="padding-bottom:40px; max-height:500px;">
										<div class="form-group">
											<asp:Label ID="lblUsername" CssClass="labelSignup" runat="server" Text="Username"></asp:Label>
											<asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
										</div>
										<!-- Cannot use Postal Code as we cannot fetch All the states/Provinces/Cities without an API -->
										<div class="form-group">
											<asp:Label ID="lblCity" CssClass="labelSignup" runat="server" Text="City"></asp:Label>
											<asp:TextBox ID="txtCity" runat="server"></asp:TextBox>
										</div>
										<div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6" style="padding: 0px; padding-right: 5px;">
											<asp:Label ID="lblHeightInFt" CssClass="labelSignup" runat="server" Text="Height in Feet"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboHeightInFeet" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6" style="padding: 0px;">
											<asp:Label ID="lblInches" CssClass="labelSignup" runat="server" Text="Inches"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboInches" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblBody" CssClass="labelSignup" runat="server" Text="Body Type"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboBody" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblEthnicity" CssClass="labelSignup" runat="server" Text="Ethnicity"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboEthnicity" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblReligion" CssClass="labelSignup" runat="server" Text="Religion"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboReligion" runat="server"></asp:DropDownList>
											</div>
										</div>
									</div>
									<asp:Button ID="btnRegister2" runat="server" Text="Continue" CssClass="sign-up" OnClick="btnRegister2_Click" />
								</div>
								<p class="dot-nav-holder">
									<span class="round-button"></span>
									<span class="round-button current"></span>
									<span class="round-button"></span>
								</p>
							</div>
						</asp:Panel>
						<asp:Panel ID="pnlRegister3" runat="server">
							<div class="lil-logo">
								<asp:Image ID="Image2" runat="server" ImageUrl="myImages/smallRegisterLogo.png" />
							</div>
							<div class="step-3">
								<h2>
									Just A Few More Things
									<br />
									<span>YOUR FREE TRIAL IS NEARLY READY</span>
								</h2>
								<asp:Label ID="lblError3" CssClass="form-error" runat="server"></asp:Label>
								<div class="step-content">
									<div class="errors-holder"></div>
									<div style="padding-bottom:40px; max-height:500px;">
										<div class="form-group">
											<asp:Label ID="lblLookingFor" CssClass="labelSignup" runat="server" Text="Looking for"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboLookingFor" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblLanguage" CssClass="labelSignup" runat="server" Text="Language"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboLanguage" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblSmoking" CssClass="labelSignup" runat="server" Text="Smoking Habits"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboSmoking" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblDrinking" CssClass="labelSignup" runat="server" Text="Drinking Habits"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboDrinking" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group col-md-6 col-sm-6 col-xs-6" style="padding-left:0px">
											<asp:Label ID="HaveChildren" CssClass="labelSignup" runat="server" Text="Have Children"></asp:Label>
											<div class="selectricWrapper">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboHaveChildren" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group col-md-6 col-sm-6 col-xs-6" style="padding-right:0px">
											<asp:Label ID="lblWantChildren" CssClass="labelSignup" runat="server" Text="Want Children"></asp:Label>
											<div class="selectricWrapper">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboWantChildren" runat="server"></asp:DropDownList>
											</div>
										</div>
										<div class="form-group">
											<asp:Label ID="lblIncome" CssClass="labelSignup" runat="server" Text="Annual Income"></asp:Label>
											<div class="selectricWrapper selectric-col-md-12 selectric-col-sm-12 selectric-col-xs-12">
												<asp:DropDownList CssClass="dropDownLabel selectric" ID="cboIncome" runat="server"></asp:DropDownList>
											</div>
										</div>
									<div class="clearfix"></div>
									</div>
									<asp:Button ID="btnRegister3" runat="server" Text="Continue" CssClass="sign-up" OnClick="btnRegister3_Click" />
								</div>
								<p class="dot-nav-holder">
									<span class="round-button"></span>
									<span class="round-button"></span>
									<span class="round-button current"></span>
								</p>
							</div>
						</asp:Panel>
						<asp:Panel ID="pnlRegister4" runat="server">
							<div id="upload-avatar" class="col-md-4">
								<div class="avatar-bottom" style="width: 400px">
									<div class="width-90">
										<p class="title">
											<asp:Label ID="lblTitleName" runat="server"></asp:Label>
											<br />
											<span>
												<asp:Label ID="lblAge" CssClass="subSpan" runat="server"></asp:Label>
											</span>
										</p>
										<div class="devider-line"></div>
										<div>
											<asp:Label ID="lblInterestTitle" CssClass="titleSummary" runat="server" Text="I'm a:"></asp:Label>
											<br />
											<asp:Label ID="lblInterestSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblHeightTitle" runat="server" CssClass="titleSummary" Text="Height:"></asp:Label>
											<br />
											<asp:Label ID="lblHeightSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblBodyTypeTitle" runat="server" CssClass="titleSummary" Text="Body Type:"></asp:Label>
											<br />
											<asp:Label ID="lblBodyTypeSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblEthnicityTitle" runat="server" CssClass="titleSummary" Text="Ethnicity:"></asp:Label>
											<br />
											<asp:Label ID="lblEthnicitySummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblReligionTitle" runat="server" CssClass="titleSummary" Text="Religion:"></asp:Label>
											<br />
											<asp:Label ID="lblReligionSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblDOBTitle" runat="server" CssClass="titleSummary" Text="DOB:"></asp:Label>
											<br />
											<asp:Label ID="lblDOBSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblDisplayNameTitle" CssClass="titleSummary" runat="server" Text="Display Name:"></asp:Label>
											<br />
											<asp:Label ID="lblDisplayNameSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblLookingTitle" CssClass="titleSummary" runat="server" Text="Looking:"></asp:Label>
												<br />
											<asp:Label ID="lblLookingSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblLanguageTitle" CssClass="titleSummary" runat="server" Text="Language:"></asp:Label>
											<br />
											<asp:Label ID="lblLanguageSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblSmokingTitle" CssClass="titleSummary" runat="server" Text="Smoking Habits:"></asp:Label>
											<br />
											<asp:Label ID="lblSmokingSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblDrinkTitle" CssClass="titleSummary" runat="server" Text="Drinking Habits:"></asp:Label>
											<br />
											<asp:Label ID="lblDrinkingSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblHaveChildrenTitle" CssClass="titleSummary" runat="server" Text="Have Children:"></asp:Label>
											<br />
											<asp:Label ID="lblHaveChildrenSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblWantChildrenTitle" CssClass="titleSummary" runat="server" Text="Want Children:"></asp:Label>
											<br />
											<asp:Label ID="lblWantChildrenSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
										<div>
											<asp:Label ID="lblIncomeTitle" CssClass="titleSummary" runat="server" Text="Annual Income:"></asp:Label>
											<br />
											<asp:Label ID="lblIncomeSummary" CssClass="Summary" runat="server" Text=""></asp:Label>
										</div>
									</div>
								</div>
							</div>
						</asp:Panel>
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
