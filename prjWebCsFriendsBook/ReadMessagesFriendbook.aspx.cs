using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class ReadMessagesFriendbook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int IdMsg2Read = Convert.ToInt32(Request.QueryString["msgId"]);

            //db connection
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            //Make the query for title and sender id where receiver = logged in member
            string sql = "SELECT Messages.*, Members.FirstName, Members.LastName ";
            sql += "FROM Messages, Members ";
            sql += "WHERE Messages.MessageId=@idMsg AND Messages.Sender = Members.Id ORDER BY Date DESC";

            //Create command 
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@idMsg", IdMsg2Read);

            //Execute the command
            SqlDataReader myrder = mycmd.ExecuteReader();

            if (myrder.Read() == true)
            {
                    // If record found, then display the message
                    lblTitle.Text = myrder["Title"].ToString();
                    lblSender.Text = myrder["FirstName"].ToString() + " " + myrder["LastName"].ToString();
                    lblDate.Text = myrder["Date"].ToString();
                    lblMessage.Text = myrder["Body"].ToString();
            }
                myrder.Close();
                mycon.Close();
        }
        

        protected void btnReturn_Click(object sender, EventArgs e)
        {
            int IdMsg2Read = Convert.ToInt32(Request.QueryString["msgId"]);

            //db connection
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();
            //Make the query to set the message as read
            string sql = "UPDATE Messages SET New=0 WHERE MessageId=@idMsg";

            //Create command
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@idMsg", IdMsg2Read);

            //Execute the command
            mycmd.ExecuteNonQuery();
            mycon.Close();

            //Return to mailbox page
            Response.Redirect("mailboxFriendbook.aspx");
        }

        protected void btnOpenMail_Click(object sender, EventArgs e)
        {
            Response.Redirect("mailboxFriendbook.aspx");
        }
    }
}