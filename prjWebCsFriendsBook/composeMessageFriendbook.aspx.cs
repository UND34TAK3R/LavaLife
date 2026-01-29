using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class composeMessageFriendbook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadNavInfo();
                FillListUsers();
            }
        }

        private void FillListUsers()
        {
            //retrieve query String parameter if there are any
            if (Request.QueryString["id"] != null)
            {
                cboReceivers.Items.Clear();
                string userId = Request.QueryString["id"];
                SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
                mycon.Open();
                string sql = "SELECT FirstName, LastName, Id FROM Members WHERE Id=@id";
                SqlCommand mycmd = new SqlCommand(sql, mycon);
                mycmd.Parameters.AddWithValue("@id", userId);
                SqlDataReader myreader = mycmd.ExecuteReader();
                if (myreader.Read())
                {
                    ListItem item = new ListItem();
                    item.Text = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString();
                    item.Value = myreader["Id"].ToString();
                    cboReceivers.Items.Add(item);
                }
            }
            else {
                SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
                mycon.Open();
                string sql = "SELECT DISTINCT Mem.Id, Mem.FirstName, Mem.LastName FROM Members Mem";
                sql += " INNER JOIN Messages Msg ON (Mem.Id = Msg.Sender OR Mem.Id = Msg.Receiver) ";
                sql += "WHERE (Msg.Sender =@sen OR Msg.Receiver=@rec) AND Mem.Id !=@id";
                SqlCommand mycmd = new SqlCommand(sql, mycon);
                mycmd.Parameters.AddWithValue("@rec", Session["Id"].ToString());
                mycmd.Parameters.AddWithValue("@sen", Session["Id"].ToString());
                mycmd.Parameters.AddWithValue("@id", Session["Id"].ToString());
                SqlDataReader myreader = mycmd.ExecuteReader();
                if (myreader.HasRows)
                {
                    while (myreader.Read())
                    {
                        ListItem item = new ListItem();
                        item.Text = myreader["FirstName"].ToString() + " " + myreader["LastName"].ToString();
                        item.Value = myreader["Id"].ToString();
                        cboReceivers.Items.Add(item);
                    }
                }
                else
                {
                    cboReceivers.Items.Clear();
                    //Create a pop-up no users found
                    string script = "alert('You have not matched with any other users.');";
                    ClientScript.RegisterStartupScript(this.GetType(), "NoUsersFound", script, true);
                }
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

        protected void btnOpenMail_Click(object sender, EventArgs e)
        {
            Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            //Recuperate form data
            string senderId = Session["Id"].ToString();
            string receiverId = cboReceivers.SelectedItem.Value;
            string subject = txtSubject.Text;
            string msg = txtMessage.Text;
            DateTime now = DateTime.Now;

            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            string sql = "INSERT INTO Messages (Title, Body, Date, New, Sender, Receiver) ";
            sql += "VALUES (@tit, @msg, @dat, 'True', @snder, @rceiv)";


            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@tit", subject);
            mycmd.Parameters.AddWithValue("@msg", msg);
            mycmd.Parameters.AddWithValue("@dat", now);
            mycmd.Parameters.AddWithValue("@snder", senderId);
            mycmd.Parameters.AddWithValue("@rceiv", receiverId);

            mycmd.ExecuteNonQuery();
            mycon.Close();

            Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("mailboxFriendbook.aspx");
        }
    }
}