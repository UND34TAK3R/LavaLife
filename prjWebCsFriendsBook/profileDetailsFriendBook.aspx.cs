using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class profileDetailsFriendBook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Code to initialize the page on first load
                loadProfileDetails();
                loadNavInfo();
            }
        }

        private void loadNavInfo()
        {
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT FirstName, LastName, BirthDate, Username, Interest FROM Members WHERE Id=@id";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@id", Session["Id"].ToString());
            SqlDataReader myreader = mycmd.ExecuteReader();
            if (myreader.Read())
            {
                int age = DateTime.Now.Year - Convert.ToDateTime(myreader["BirthDate"]).Year;
                lblNameAgeHome.Text = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString() + ", " + age.ToString();
                lblUsernameHome.Text = myreader["Username"].ToString();
                if (myreader["Interest"].ToString().Contains("Woman"))
                {
                    //image for woman
                    imgProfile.ImageUrl = "myImages/ll_profile_female_img.png";
                }
                else
                {
                    imgProfile.ImageUrl = "myImages/ll_profile_male_img.png";
                }
            }
            else
            {
                lblNameAgeHome.Text = "";
                lblUsernameHome.Text = "";
                imgProfile.ImageUrl = "";
            }
            myreader.Close();
            mycon.Close();
        }

        private void loadProfileDetails()
        {
            //Retrieve profile ID from query string
            string profileId = Request.QueryString["id"];
            //Connect to database and load profile details
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            string sql = "SELECT * FROM Members WHERE Id=@id";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@id", profileId);
            SqlDataReader myreader = mycmd.ExecuteReader();
            if (myreader.Read()) { 
                lblUsername.Text = myreader["Username"].ToString();
                lblNameAge.Text = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString() + ", " + Convert.ToInt32(DateTime.Now.Year - Convert.ToDateTime(myreader["BirthDate"]).Year);
                lblInterest.Text = "Hello, I am a " + myreader["Interest"].ToString() + "!";
                lblCity.Text = "I live in " + myreader["City"].ToString();
                lblHeight.Text = myreader["Height"].ToString() + " ' " + myreader["Inches"].ToString();
                lblBody.Text = "I am " + myreader["Body"].ToString();
                lblEthnicity.Text = myreader["Ethinicity"].ToString();
                lblReligion.Text = myreader["Religion"].ToString();
                lblLooking.Text = "I am looking for " + myreader["Looking"].ToString();
                lblLanguage.Text = "I speak " + myreader["Language"].ToString();
                lblSmoking.Text = myreader["Smoking"].ToString(); 
                lblDrinking.Text = myreader["Drinking"].ToString();
                lblHaveChildren.Text = myreader["HaveChildren"].ToString();
                lblWantChildren.Text = myreader["WantChildren"].ToString();
                lblIncome.Text = "I make " + myreader["Income"].ToString();
                if (myreader["Interest"].ToString().Contains("Woman"))
                {
                    //image for woman
                    imgProfileDetails.ImageUrl = "myImages/ll_profile_female_img.png";
                }
                else { 
                    imgProfileDetails.ImageUrl = "myImages/ll_profile_male_img.png";
                }
            }
            myreader.Close();
            mycon.Close();
        }

        protected void lblBtnMail_Click(object sender, EventArgs e)
        {
            Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnSendMessage_Click(object sender, EventArgs e)
        {
            //Get profile ID from query string
            string profileId = Request.QueryString["id"];
            //Redirect to send message page with profile ID
            Response.Redirect("composeMessageFriendbook.aspx?id=" + profileId);
        }
    }
}