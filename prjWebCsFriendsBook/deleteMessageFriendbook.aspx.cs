using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class deleteMessageFriendbook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Fetch the msg Id to find and delete in the database
            int IdMsg2Read = Convert.ToInt32(Request.QueryString["msgId"]);

            //db connection
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            //Make the query to delete the message  that has this id
            string sql = "DELETE FROM Messages WHERE MessageId =@idMsg";

            //Create command
            SqlCommand mycmd = new SqlCommand(sql, mycon);
            mycmd.Parameters.AddWithValue("@idMsg", IdMsg2Read);

            //Execute the delete command
            mycmd.ExecuteNonQuery();
            mycon.Close();

            //Return to home page
            Response.Redirect("mailboxFriendbook.aspx");
        }
    }
}