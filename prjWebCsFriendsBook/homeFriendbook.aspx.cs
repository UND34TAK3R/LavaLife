using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Image = System.Web.UI.WebControls.Image;

namespace prjWebCsFriendsBook
{
    public partial class homeFriendBook : System.Web.UI.Page
    {
        static SqlConnection mycon;
        static DataSet myDataSetUsers;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                myDataSetUsers = loadUserInformation();
                pnlMiniAvatar.Visible = false;
                loadRepeaterProfiles();
                loadDisplayInfo();
                fillListGender();
                fillListCity();
                fillListEthnicity();
                fillListLanguage();
            }
        }

        private void loadRepeaterProfiles()
        {
            DataTable filteredUsers = getFilteredUsers();
            rptProfiles.DataSource = filteredUsers;
            rptProfiles.DataBind();
        }

        private void fillListLanguage()
        {
            ListItem itm = new ListItem("Any", "Any");
            itm.Selected = true;
            cboLanguageHome.Items.Add(itm);
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Name FROM Language";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read())
            {
                itm = new ListItem(myreader["Name"].ToString(), myreader["Name"].ToString());
                cboLanguageHome.Items.Add(itm);
            }

            myreader.Close();
            mycon.Close();
        }

        private void fillListEthnicity()
        {
            ListItem itm = new ListItem("Any", "Any");
            itm.Selected = true;
            cboRaceHome.Items.Add(itm);
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Description FROM Ethnicity";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read())
            {
                itm = new ListItem(myreader["Description"].ToString(), myreader["Description"].ToString());
                cboRaceHome.Items.Add(itm);
            }

            myreader.Close();
            mycon.Close();
        }

        private void fillListCity()
        {
            ListItem itm = new ListItem("Any", "Any");
            itm.Selected = true;
            cboCityHome.Items.Add(itm);
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT DISTINCT City FROM Members";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            SqlDataReader myreader = mycmd.ExecuteReader();
            while (myreader.Read())
            {
                itm = new ListItem(myreader["City"].ToString(), myreader["City"].ToString());
                cboCityHome.Items.Add(itm);
            }
            myreader.Close();
            mycon.Close();
        }



        private void fillListGender()
        {
            ListItem itm = new ListItem("Any", "Any");
            itm.Selected = true;
            cboGenderHome.Items.Add(itm);

            cboGenderHome.Items.Add(new ListItem("Man", "M"));
            cboGenderHome.Items.Add(new ListItem("Woman", "F"));
        }

        private void loadDisplayInfo()
        {
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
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
            }
            myreader.Close();
            mycon.Close();
        }

        private DataSet loadUserInformation()
        {
            // create connection
            DataSet mySet = new DataSet();
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            //create command
            string sql = "SELECT * FROM Members WHERE Id !=@id";
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@id", Session["Id"].ToString());
            //create data adapter
            SqlDataAdapter adpMembers = new SqlDataAdapter(mycmd);
            //fill dataset
            adpMembers.Fill(mySet, "Members");
            return mySet;
        }

        private void viewProfileLink_Click(object sender, EventArgs e)
        {
            //Retrieve user ID from CommandArgument
            LinkButton linkButton = (LinkButton)sender;
            int userId = Convert.ToInt32(linkButton.CommandArgument);
            //Store user ID in session to access in profile page
            Session["ViewUserId"] = userId;
            pnlMiniAvatar.Visible = true;

        }

        private DataTable getFilteredUsers()
        {
            DataTable fltrTable = myDataSetUsers.Tables["Members"].Clone();
            foreach (DataRow row in myDataSetUsers.Tables["Members"].Rows)
            {
                bool isMatch = true;
                if (cboGenderHome.SelectedItem != null && cboGenderHome.SelectedItem.Value != "Any")
                {
                    if (row["Interest"].ToString().Contains("Man") && cboGenderHome.SelectedItem.Value == "F")
                    {
                        isMatch = false;
                    }
                    else if (row["Interest"].ToString().Contains("Woman") && cboGenderHome.SelectedItem.Value == "M")
                    {
                        isMatch = false;
                    }
                }
                if (isMatch && cboCityHome.SelectedItem != null && cboCityHome.SelectedItem.Value != "Any")
                {
                    if (row["City"].ToString() != cboCityHome.SelectedItem.Value)
                    {
                        isMatch = false;
                    }
                }
                if (isMatch && cboRaceHome.SelectedItem != null && cboRaceHome.SelectedItem.Value != "Any")
                {
                    if (row["Ethinicity"].ToString() != cboRaceHome.SelectedItem.Value)
                    {
                        isMatch = false;
                    }
                }
                if (isMatch && cboLanguageHome.SelectedItem != null && cboLanguageHome.SelectedItem.Value.Trim() != "Any")
                {
                    if (row["Language"].ToString().Trim() != cboLanguageHome.SelectedItem.Value.Trim())
                    {
                        isMatch = false;
                    }
                }
                if (isMatch)
                {
                    fltrTable.ImportRow(row);
                }
            }
            return fltrTable;
        }

        protected void lblBtnMail_Click(object sender, EventArgs e)
        {
            Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            loadRepeaterProfiles();
            pnlMiniAvatar.Visible = false;
        }

        protected void btnCloseMini_Click(object sender, EventArgs e)
        {
            pnlMiniAvatar.Visible = false;
            //remove user ID from session
            Session.Remove("ViewUserId");
        }

        protected void btnOpenDetails_Click(object sender, EventArgs e)
        {
            //Retrieve user ID from CommandArgument
            Button btn = (Button)sender;
            int userId = Convert.ToInt32(btn.CommandArgument);
            //Store user ID in session to access in profile page
            Session["ViewUserId"] = userId;
            loadMiniUserProfile(userId);
            //
            pnlMiniAvatar.Visible = true;
        }

        private void loadMiniUserProfile(int userId)
        {
            mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf") + ";Integrated Security=True");
            mycon.Open();

            string sql = "SELECT * FROM Members WHERE Id=@userId";

            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@userId", userId);
            SqlDataReader myreader = mycmd.ExecuteReader();

            if (myreader.Read())
            {
                int age = DateTime.Now.Year - Convert.ToDateTime(myreader["BirthDate"]).Year;
                lblNameMiniUser.Text = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString() + ", " + age.ToString();
                lblUserMiniCity.Text = myreader["City"].ToString();
                lblUserMiniReligion.Text = myreader["Religion"] != DBNull.Value ? myreader["Religion"].ToString() : "Not specified";
                lblUserMiniEthnicity.Text = myreader["Ethinicity"].ToString();

                int feet = Convert.ToInt32(myreader["Height"]);
                int inches = Convert.ToInt32(myreader["Inches"]);
                lblUserMiniHeight.Text = feet.ToString() + " ' " + inches.ToString();
            }

            myreader.Close();
            mycon.Close();
        }

        protected void rptProfiles_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if ((e.Item.ItemType == ListItemType.Item) || (e.Item.ItemType == ListItemType.AlternatingItem))
            {
                //find controls Id(like R.Id)
                Label lblUsername = (Label)e.Item.FindControl("lblUsername");
                Image imgProfile = (Image)e.Item.FindControl("imgUserProfile");
                Label profileDetails = (Label)e.Item.FindControl("lblProfileDetails");
                Button buttonViewProfile = (Button)e.Item.FindControl("btnOpenDetails");
                DataRowView row = (DataRowView)e.Item.DataItem;

                //Validate and set values
                if (row["Username"].ToString() != null)
                {
                    lblUsername.Text = row["Username"].ToString();
                }
                if (imgProfile != null)
                {
                    string interest = row["Interest"].ToString();

                    if (interest.Contains("Woman"))
                    {
                        imgProfile.ImageUrl = "myImages/ll_profile_female_img.png";
                    }
                    else if (interest.Contains("Man"))
                    {
                        imgProfile.ImageUrl = "myImages/ll_profile_male_img.png";
                    }
                    else
                    {
                        imgProfile.ImageUrl = "myImages/ll_profile_male_img.png";
                    }
                }
                if (profileDetails != null)
                {
                    int age = DateTime.Now.Year - Convert.ToDateTime(row["BirthDate"]).Year;
                    profileDetails.Text = "Age: " + age.ToString() + ", City: " + row["City"].ToString();
                }
                if (buttonViewProfile != null) {
                    //set CommandArgument to user Id
                    buttonViewProfile.CommandArgument = row["Id"].ToString();
                }
            }
        }

        protected void btnSeeMore_Click(object sender, EventArgs e)
        {
            Response.Redirect("profileDetailsFriendBook.aspx?id=" + Session["ViewUserId"]);
            Session.Remove("ViewUserId");
        }
    }
}