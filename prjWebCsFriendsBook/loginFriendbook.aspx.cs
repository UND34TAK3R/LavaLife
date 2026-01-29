using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class loginFriendsBook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { 
                lblError.Text = "";
                lblError.Visible = false;
            }
            
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            //recuperate user data
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();


            //validate user data
            if (email == "" || password == "")
            {
                lblError.Visible = true;
                lblError.Text = "You have not answered all required fields";
                return;
            }

            //Check if email has the right format
            bool isValidEmail = Regex.IsMatch(email, @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
            if (!isValidEmail)
            {
                lblError.Visible = true;
                lblError.Text = "You have not given a correct e-mail address";
                return;
            }

            //connect to database
            SqlConnection mycon = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~\\App_Data\\FriendbookDB.mdf;Integrated Security=True"));
            mycon.Open();

            //Make the query with parameters
            string sql = "SELECT Id FROM Members ";
            sql += "WHERE Email=@eml AND Password=@pwd";

            //Create the command
            SqlCommand mycmd = new SqlCommand(sql, mycon);

            mycmd.Parameters.AddWithValue("@eml", email);
            mycmd.Parameters.AddWithValue("@pwd", password);

            //Execute the command
            SqlDataReader myreader = mycmd.ExecuteReader();

            if (myreader.Read())
            {
                //member was found
                Session["Id"] = myreader["Id"].ToString();
                myreader.Close();
                mycon.Close();
                //redirect to homepage
                Response.Redirect("homeFriendbook.aspx");
            }
            else
            {
                //no member found
                myreader.Close();
                mycon.Close();
                lblError.Text = "Wrong email or password, please try again";
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
           Response.Redirect("registerFriendbook.aspx");
        }
    }
}