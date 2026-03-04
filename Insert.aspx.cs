using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace AspProject1
{
    public partial class Insert : System.Web.UI.Page
    {
        string str = ConfigurationManager.ConnectionStrings["connect"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            int id = Convert.ToInt32(txtId.Text);
            string name = txtName.Text.Trim();
            string qualification = txtQualification.Text.Trim();
            int experience = Convert.ToInt32(txtExperience.Text);

                SqlConnection cn = new SqlConnection(str);
                cn.Open();

            // 🔍 Step 1: Check if ID already exists
            SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Doctor WHERE Did = @Did", cn);
            checkCmd.Parameters.AddWithValue("@Did", id);

            int count = Convert.ToInt32(checkCmd.ExecuteScalar());

            if (count > 0)
            {
                lblMessage.Text = "Doctor ID already exists! Please enter a different ID.";
                lblMessage.CssClass = "messageLabel errorMsg";

                cn.Close();
                return;
            }

            // ✅ Step 2: Insert doctor if ID is unique
            SqlCommand cmd = new SqlCommand("InsertDoctor", cn);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Did", id);
            cmd.Parameters.AddWithValue("@Name", name);
            cmd.Parameters.AddWithValue("@Qualf", qualification);
            cmd.Parameters.AddWithValue("@Exp", experience);

            int rows = cmd.ExecuteNonQuery();
            cn.Close();

            if (rows > 0)
            {
                lblMessage.Text = "Doctor details saved successfully!";
                lblMessage.CssClass = "messageLabel success";

                txtId.Text = "";
                txtName.Text = "";
                txtQualification.Text = "";
                txtExperience.Text = "";
            }
            else
            {
                lblMessage.Text = "Doctor details not saved!";
                lblMessage.CssClass = "messageLabel errorMsg";
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("DoctorDetails.aspx");
        }
    }
}
