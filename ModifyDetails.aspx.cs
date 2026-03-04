using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace AspProject1
{
    public partial class ModifyDetails : System.Web.UI.Page
    {
        string str = ConfigurationManager.ConnectionStrings["connect"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvdoctor.Visible = false; // Hide grid first
            }
        }

        private void FillDoctorInfo()
        {
            SqlConnection cn = new SqlConnection(str);
            SqlCommand cmd = new SqlCommand("GetDoctor2", cn);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvdoctor.DataSource = dt;
            gvdoctor.DataBind();
        }
        // 🔹 VIEW ALL
        protected void btnViewAll_Click(object sender, EventArgs e)
        {
            FillDoctorInfo();   
            gvdoctor.Visible = true;
        }

      
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                gvdoctor.Visible = false;
                lblMessage.Text = "Please enter Doctor ID or Name";
                return;
            }

            SqlConnection cn = new SqlConnection(str);
            SqlCommand cmd = new SqlCommand();

            int did;
            if (int.TryParse(txtSearch.Text.Trim(), out did))
            {
                
                cmd.CommandText = "GetDoctor";
                cmd.Parameters.AddWithValue("@Did", did);
            }
            else
            {
                
                cmd.CommandText = "GetDoctor1";
                cmd.Parameters.AddWithValue("@Name", txtSearch.Text.Trim());
            }

            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Connection = cn;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count == 0)
            {
                gvdoctor.Visible = false;
                lblMessage.Text = "No Record Found";
                return;
            }
            else
            {
                lblMessage.Text = "";
            }

            gvdoctor.DataSource = dt;
            gvdoctor.DataBind();
            gvdoctor.Visible = true;

            cn.Close();
        }

        protected void gvdoctor_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvdoctor.EditIndex = e.NewEditIndex;
            FillDoctorInfo();
        }

        protected void gvdoctor_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvdoctor.EditIndex = -1;
            FillDoctorInfo();
        }

        protected void gvdoctor_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow gvr = gvdoctor.Rows[e.RowIndex];

            TextBox tbDid = (TextBox)gvr.FindControl("tbDid");
            TextBox tbName = (TextBox)gvr.FindControl("tbDName");
            TextBox tbQual = (TextBox)gvr.FindControl("tbQualification");
            TextBox tbExp = (TextBox)gvr.FindControl("tbExperience");

            SqlConnection cn = new SqlConnection(str);
            cn.Open();

            SqlCommand cmd = new SqlCommand("UpdateDoctor", cn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Did", tbDid.Text);
            cmd.Parameters.AddWithValue("@Name", tbName.Text);
            cmd.Parameters.AddWithValue("@Qualf", tbQual.Text);
            cmd.Parameters.AddWithValue("@Exp", tbExp.Text);
            cmd.ExecuteNonQuery();
            cn.Close();
            gvdoctor.EditIndex = -1;
            FillDoctorInfo();
        }

        protected void gvdoctor_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            GridViewRow gvr = gvdoctor.Rows[e.RowIndex];
            Label lbDid = (Label)gvr.FindControl("lbDid");

            SqlConnection cn = new SqlConnection(str);
            cn.Open();

            SqlCommand cmd = new SqlCommand("DeleteDoctor", cn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Did", lbDid.Text);
            cmd.ExecuteNonQuery();

            cn.Close();

            FillDoctorInfo();
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("DoctorDetails.aspx");
        }
    }
}
