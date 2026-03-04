using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspProject1
{
    public partial class DoctorDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            Response.Redirect("Insert.aspx");
        }

        /*protected void btnUpdate_Click(object sender, EventArgs e)
        {
            Response.Redirect("Update.aspx");
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            Response.Redirect("Delete.aspx"); 
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            Response.Redirect("View.aspx");
        }*/

        protected void btnModify_Click(object sender, EventArgs e)
        {
            Response.Redirect("ModifyDetails.aspx");
        }
    }
}