using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebCsFriendsBook
{
    public partial class welcomeFriendBook : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
      
        }

        protected void btnRegisterHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("registerFriendbook.aspx");
        }

        protected void btnLoginHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("loginFriendbook.aspx");
        }
    }
}