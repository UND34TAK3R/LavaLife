using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.EnterpriseServices;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Security.Policy;

namespace prjWebCsFriendsBook
{
    public partial class registerFriendsBook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblError.Text = "";
                lblError.Visible = false;
                lblError2.Text = "";
                lblError2.Visible = false;
                pnlRegister2.Visible = false;
                lblError3.Visible = false;
                lblError3.Text = "";
                pnlRegister3.Visible = false;
                pnlRegister4.Visible = false;
                imgSignup.ImageUrl = "~/myImages/signupImg.jpg";
                //intialize DropDownLists
                FillListDay();
                FillListMonth();
                FillListYear();
                FillListInterest();
                FillListHeightInFeet();
                FillListInches();
                FillBodyType();
                FillListEthnicity();
                FillListReligion();
                FillListLookingFor();
                FillListLanguage();
                FillListSmokingHabits();
                FillListDrinkingHabits();
                FillListHaveChild();
                FillListWantChild();
                FillListIncome();
            }
        }

        private void FillListIncome()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboIncome.Items.Add(itm);


            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Income ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboIncome.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListWantChild()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboWantChildren.Items.Add(itm);
            cboWantChildren.Items.Add(new ListItem("Yes", "Yes"));
            cboWantChildren.Items.Add(new ListItem("No / No More", "No / No More"));
            cboWantChildren.Items.Add(new ListItem("Ask Me Later", "Ask Me Later"));
        }

        private void FillListHaveChild()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboHaveChildren.Items.Add(itm);
            cboHaveChildren.Items.Add(new ListItem("No", "No"));
            cboHaveChildren.Items.Add(new ListItem("Yes", "Yes"));
            cboHaveChildren.Items.Add(new ListItem("Ask Me Later", "Ask Me Later"));
        }

        private void FillListDrinkingHabits()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboDrinking.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Drinking ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboDrinking.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListSmokingHabits()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboSmoking.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Smoking ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboSmoking.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();

        }

        private void FillListLanguage()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboLanguage.Items.Add(itm);
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Language ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboLanguage.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListLookingFor()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboLookingFor.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Looking ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboLookingFor.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListReligion()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboReligion.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Religion ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboReligion.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListEthnicity()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboEthnicity.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Description FROM Ethnicity ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboEthnicity.Items.Add(new ListItem(myreader["Description"].ToString(), myreader["Description"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillBodyType()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboBody.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM BodyType ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboBody.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListInches()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboInches.Items.Add(itm);

            for (int i = 0; i <= 11; i++)
            {
                cboInches.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }
        }

        private void FillListHeightInFeet()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboHeightInFeet.Items.Add(itm);

            for (int i = 3; i <= 8; i++) {
                cboHeightInFeet.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }
        }

        private void FillListInterest()
        {
            ListItem itm = new ListItem();
            itm.Text = "Select";
            itm.Value = "Select";
            itm.Selected = true;
            cboInterest.Items.Add(itm);

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Interest ";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read() == true)
            {
                cboInterest.Items.Add(new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString()));
            }
            myreader.Close();
            mycon.Close();
        }

        private void FillListYear()
        {
            var currentYear = DateTime.Now.Year;
            ListItem itm = new ListItem();
            itm.Text = "Year";
            itm.Value = "Year";
            itm.Selected = true;
            cboYear.Items.Add(itm);
            for (int year = currentYear; year >= (currentYear - 110); year--)
            {
                cboYear.Items.Add(new ListItem(year.ToString(), year.ToString()));
            }
        }

        private void FillListMonth()
        {
            ListItem itm = new ListItem();
            itm.Text = "Month";
            itm.Value = "Month";
            itm.Selected = true;
            cboMonth.Items.Add(itm);
            cboMonth.Items.Add(new ListItem("January", "1"));
            cboMonth.Items.Add(new ListItem("February", "2"));
            cboMonth.Items.Add(new ListItem("March", "3"));
            cboMonth.Items.Add(new ListItem("April", "4"));
            cboMonth.Items.Add(new ListItem("May", "5"));
            cboMonth.Items.Add(new ListItem("June", "6"));
            cboMonth.Items.Add(new ListItem("July", "7"));
            cboMonth.Items.Add(new ListItem("August", "8"));
            cboMonth.Items.Add(new ListItem("September", "9"));
            cboMonth.Items.Add(new ListItem("October", "10"));
            cboMonth.Items.Add(new ListItem("November", "11"));
            cboMonth.Items.Add(new ListItem("December", "12"));
        }

        private void FillListDay()
        {
            ListItem itm = new ListItem();
            itm.Text = "Day";
            itm.Value = "Day";
            itm.Selected = true;
            cboDay.Items.Add(itm);
            for (int day = 1; day <= 31; day++)
            {
                cboDay.Items.Add(new ListItem(day.ToString(), day.ToString()));
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("loginFriendbook.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            //recuperate user data
            string firstName = txtFirstName.Text.Trim();
            string lastName = txtLastName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string interest = cboInterest.SelectedValue.ToString();
            

            //validate user data
            if (firstName == "" || lastName == "" || email == "" || password == "" || interest == "Select" || cboYear.SelectedValue == "Year" || cboDay.SelectedValue == "Day" || cboMonth.SelectedValue == "Month") {
                lblError.Visible = true;
                lblError.Text = "You have not anwsered all required fields";
                return;
            }

            int day = Convert.ToInt32(cboDay.SelectedValue);
            int month = Convert.ToInt32(cboMonth.SelectedValue);
            int year = Convert.ToInt32(cboYear.SelectedValue);
            DateTime dateOfBirth = new DateTime(year, month, day);

            //Check if user is old enough (at least 18 years old)
            if (dateOfBirth > (DateTime.Now.AddYears(-18))) { 
                lblError.Visible = true;
                lblError.Text = "You must be 18+ to sign up for Lavalife";
                return;
            }

            //Check if email has the right format
            bool isValidEmail = Regex.IsMatch(email, @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
            if (!isValidEmail) { 
                lblError.Visible = true;
                lblError.Text = "You have not given a correct e-mail address";
                return;
            }

            //check password length
            if (password.Length < 3 || password.Length > 12)
            {
                lblError.Visible = true;
                lblError.Text = "Password must be between 3-12 characters";
                return;
            }
            
            //connect to database
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            //make query sure user email is not already registered
            string sql = "SELECT Email FROM Members ";
            sql += "WHERE Email=@Email";

            //make command
            SqlCommand mycmd = new SqlCommand(sql, mycon);

            //add parameters
            mycmd.Parameters.AddWithValue("@Email", email);

            //execute command
            SqlDataReader myreader = mycmd.ExecuteReader();

            if (myreader.Read() == true)//already a member
            {
                myreader.Close();
                mycon.Close();
                lblError.Visible = true;
                lblError.Text = "You are already registered. Please login.";
                return;
            }
            else { 
                Session["firstname"] = firstName;
                Session["lastname"] = lastName;
                Session["email"] = email;
                Session["password"] = password;
                Session["interest"] = interest;
                Session["dateOfBirth"] = dateOfBirth;

                pnlRegister1.Visible = false;
                imgSignup.ImageUrl = "~/myImages/signupImg2.jpg";
                pnlRegister2.Visible = true;
            }                       
        }

        protected void btnRegister2_Click(object sender, EventArgs e)
        {
            //recuperate second infos
            string username = txtUsername.Text.Trim();
            string city = txtCity.Text.Trim();
            string height = cboHeightInFeet.SelectedValue.ToString();
            string inches = cboInches.SelectedValue.ToString();
            string body = cboBody.SelectedValue.ToString();
            string ethnicity = cboEthnicity.SelectedValue.ToString();
            string religion = cboReligion.SelectedValue.ToString();

            if (username == "" || city == "" || height == "Select" || inches == "Select" || body == "Select" || ethnicity == "Select" || religion == "Select") {
                lblError2.Visible = true;
                lblError2.Text = "You have not anwsered all required fields";
                return;
            }

            Session["Username"] = username;
            Session["City"] = city;
            Session["Height"] = height;
            Session["Inches"] = inches;
            Session["Body"] = body;
            Session["Ethnicity"] = ethnicity;
            Session["Religion"] = religion;


            pnlRegister2.Visible = false;
            pnlRegister3.Visible = true;
            imgSignup.ImageUrl = "~/myImages/signupImg3.jpg";
        }

        protected void btnRegister3_Click(object sender, EventArgs e)
        {
            //recuperate user info
            string looking = cboLookingFor.SelectedValue.ToString();
            string language = cboLanguage.SelectedValue.ToString();
            string smoking = cboSmoking.SelectedValue.ToString();
            string drink = cboDrinking.SelectedValue.ToString();
            string haveChild = cboHaveChildren.SelectedValue.ToString();
            string wantChild = cboWantChildren.SelectedValue.ToString();
            string income = cboIncome.SelectedValue.ToString();

            if (looking == "Select" || language == "Select" || smoking == "Select" || drink == "Select" || haveChild == "Select" || wantChild == "Select" || income == "Select") {
                lblError3.Visible = true;
                lblError3.Text = "You have not anwsered all required fields";
                return;
            }


            Session["Looking"] = looking;
            Session["Language"] = language;
            Session["Smoking"] = smoking;
            Session["Drinking"] = drink;
            Session["HaveChild"] = haveChild;
            Session["WantChild"] = wantChild;
            Session["Income"] =income;

            //connect to database
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            string sql = "INSERT INTO Members(FirstName, LastName, Interest, BirthDate, Email, Password, Username, City, Height, Inches, Body, Ethinicity, Religion, Looking, Language, Smoking, Drinking, HaveChildren, WantChildren, Income, status) ";
            sql += "VALUES (@fn, @ln, @int, @bd, @eml, @pwd, @un, @ct, @hgt, @inc, @bod, @eth, @rel, @lkn, @lan, @smk, @dkn, @hc, @wc, @in, @sta)";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@fn", Session["firstname"].ToString());
            mycmd.Parameters.AddWithValue("@ln", Session["lastname"].ToString());
            mycmd.Parameters.AddWithValue("@int", Session["interest"].ToString());
            mycmd.Parameters.AddWithValue("@bd", Convert.ToDateTime(Session["dateOfBirth"]));
            mycmd.Parameters.AddWithValue("@eml", Session["email"].ToString());
            mycmd.Parameters.AddWithValue("@pwd", Session["password"].ToString());
            mycmd.Parameters.AddWithValue("@un", Session["Username"].ToString());
            mycmd.Parameters.AddWithValue("@ct", Session["City"].ToString());
            mycmd.Parameters.AddWithValue("@hgt", Convert.ToInt32(Session["Height"]));
            mycmd.Parameters.AddWithValue("@inc", Convert.ToInt32(Session["Inches"]));
            mycmd.Parameters.AddWithValue("@bod", Session["Body"]);
            mycmd.Parameters.AddWithValue("@eth", Session["Ethnicity"]);
            mycmd.Parameters.AddWithValue("@rel", Session["Religion"]);
            mycmd.Parameters.AddWithValue("@lkn", looking);
            mycmd.Parameters.AddWithValue("@lan", language);
            mycmd.Parameters.AddWithValue("@smk", smoking);
            mycmd.Parameters.AddWithValue("@dkn", drink);
            mycmd.Parameters.AddWithValue("@hc", haveChild);
            mycmd.Parameters.AddWithValue("@wc", wantChild);
            mycmd.Parameters.AddWithValue("@in", income);
            mycmd.Parameters.AddWithValue("@sta", "Active");

            mycmd.ExecuteNonQuery();
            mycon.Close();

            pnlRegister3.Visible = false;
            imgSignup.ImageUrl = "~/myImages/signupImg4.jpg";
            pnlRegister4.Visible = true;

            int age = Convert.ToInt32(DateTime.Now.Year - Convert.ToDateTime(Session["dateOfBirth"]).Year);
            string height = Session["Height"].ToString() + "' " + Session["Inches"].ToString();

            lblTitleName.Text = Session["Username"].ToString().ToUpper();
            lblAge.Text = age.ToString();
            lblInterestSummary.Text = Session["interest"].ToString();
            lblHeightSummary.Text = height.ToString();
            lblBodyTypeSummary.Text = Session["Body"].ToString();
            lblEthnicitySummary.Text = Session["Ethnicity"].ToString();
            lblReligionSummary.Text = Session["Religion"].ToString();
            lblDOBSummary.Text = Session["dateOfBirth"].ToString();
            lblDisplayNameSummary.Text = Session["Username"].ToString();
            lblLookingSummary.Text = looking;
            lblLanguageSummary.Text = language;
            lblSmokingSummary.Text = smoking;
            lblDrinkingSummary.Text = drink;
            lblHaveChildrenSummary.Text = haveChild;
            lblWantChildrenSummary.Text = wantChild;
            lblIncomeSummary.Text = income;
        }
    }
}