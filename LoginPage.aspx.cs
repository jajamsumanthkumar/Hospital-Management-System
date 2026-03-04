using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspProject1
{
    public partial class LoginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            if (tbuserid.Text == "admin" && tbPasword.Text == "Sumanth")
            {
                Response.Redirect("DoctorDetails.aspx");
            }
            else
            {
                Response.Write("<script>alert('Invalid User Id or Password');</script>");
            }
        }
    }
}