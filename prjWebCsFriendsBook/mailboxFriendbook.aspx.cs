using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class mailboxFriendbook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Code to initialize the page on first load
                lblNoMessages.Visible = false;
                loadNavInfo();
                loadMessages();
            }
            
        }

        private void loadMessages()
        {
            int msgCounter = 0;
            //Create Table Header
            TableHeaderRow thr = new TableHeaderRow();
            thr.BackColor = System.Drawing.Color.LightGray;
            TableHeaderCell thc = new TableHeaderCell();
            thc.Text = "Title";
            thr.Cells.Add(thc);
            
            thc = new TableHeaderCell();
            thc.Text = "From";
            thr.Cells.Add(thc);

            thc = new TableHeaderCell();
            thc.Text = "Date";
            thr.Cells.Add(thc);

            thc = new TableHeaderCell();
            thc.Text = "Actions";
            thr.Cells.Add(thc);

            tabMessages.Rows.Add(thr);

            //Retrieve messages from database
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "SELECT Messages.Title, Messages.Date, Messages.MessageId, Messages.New, Members.FirstName, Members.LastName ";
            sql += "FROM Messages, Members ";
            sql += "WHERE Messages.Receiver=@rec AND Messages.Sender = Members.Id ORDER BY Messages.Date DESC";

            //Create command and parameters
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@rec", Session["Id"].ToString());

            //Execute command and read data
            SqlDataReader myreader = mycmd.ExecuteReader();

            if (myreader.HasRows)
            {
                while (myreader.Read())
                {
                    string title = myreader["Title"].ToString();
                    string senderName = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString();
                    string date = Convert.ToDateTime(myreader["Date"]).ToString("MM/dd/yyyy");
                    msgCounter++;

                    TableRow tr = new TableRow();

                    TableCell tc = new TableCell();
                    tc.Text = title;
                    tr.Cells.Add(tc);

                    tc = new TableCell();
                    tc.Text = senderName;
                    tr.Cells.Add(tc);

                    tc = new TableCell();
                    tc.Text = date;
                    tr.Cells.Add(tc);

                    tc = new TableCell();
                    int valueId = Convert.ToInt32(myreader["MessageId"]);

                    string tmp = "<a href='ReadMessagesFriendbook.aspx?msgId=" + valueId + "'>Read Message</a>";
                    tmp += " &nbsp;&nbsp;&nbsp;  <a href='DeleteMessageFriendbook.aspx?msgId=" + valueId + "' onclick=\"return confirm('Are you sure you want to delete this message?');\">Delete</a>";
                    tc.Text = tmp;
                    tr.Cells.Add(tc);
                    tabMessages.Rows.Add(tr);

                    if (myreader["New"].ToString() == "True") { 
                     tr.BackColor = System.Drawing.Color.LightYellow;
                    }

                }
                lblNewMessages.Visible = true;
                lblNewMessages.Text = "You have " + msgCounter.ToString() + " message(s).";
            }
            else {
                lblNoMessages.Visible = true;
                lblNoMessages.Text = "You have no messages.";
                lblNewMessages.Visible = false;
                tabMessages.Visible = false;
            }
            myreader.Close();
            mycon.Close();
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

        protected void btnOpenMail_Click(object sender, EventArgs e)
        {
           Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnCompose_Click(object sender, EventArgs e)
        {
            Response.Redirect("composeMessageFriendbook.aspx");
        }
    }
}