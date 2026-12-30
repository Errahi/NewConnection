using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;
using DatabaseLayer.Conn;
using System.Globalization;
using System.Net;
using System.Security.Principal;
using Microsoft.Reporting.WebForms;

public partial class Feedback : System.Web.UI.Page
{
    string cnnew = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    SqlConnection Con;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["ApplicationNo"] != null)
        {
            lblApplicationNo.Text = Request.QueryString["ApplicationNo"];
            Con = new SqlConnection(cnnew);
            if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                Con.Open();

            SqlParameter[] Params = {
                new SqlParameter("@ApplicationNo", lblApplicationNo.Text)
                };

            DataSet ds = Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "GetApplicationDetails", Params);
            dbConnection.Dispose(Con);
            if ((System.DateTime.Now - (DateTime.ParseExact(ds.Tables[0].Rows[0]["ClosedDate"].ToString(), "dd-MM-yyyy", CultureInfo.InvariantCulture))).TotalDays <= 3)
            {
                lblDated.Text = ds.Tables[0].Rows[0]["AppiledDate"].ToString();
                lblDeliveredDate.Text = ds.Tables[0].Rows[0]["ClosedDate"].ToString();
               // lblCategory.Text = ds.Tables[0].Rows[0]["category"].ToString();
                lblTitle.Text = ds.Tables[0].Rows[0]["NewconnReconnection"].ToString();
                lblRemarks.Text = ds.Tables[0].Rows[0]["Status"].ToString();
            }
            else
            { Response.Redirect("Login.aspx"); }

        }
        else
        { Response.Redirect("Login.aspx"); }
    }
    public void Button1_click(object sender, EventArgs e)
    {
        Label2.Text = "";
        string rbt = "";
        if (RadioButton1.Checked == true)
        {
            rbt = "Excellent";
        }
        else if (RadioButton2.Checked == true)
        {
            rbt = "Very Good";
        }
        else if (RadioButton3.Checked == true)
        {
            rbt = "Good";
        }
        else if (RadioButton4.Checked == true)
        {
            rbt = "Average";
        }
        else if (RadioButton5.Checked == true)
        {
            rbt = "Unsatisfactory";
        }
        else
        {
            Label2.Text = "Please choose any option!";
            Label2.ForeColor = System.Drawing.Color.Red;
        }

        if (rbt != "")
        {
            try
            {
                Con = new SqlConnection(cnnew);
                if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                    Con.Open();

                SqlParameter[] Params = {

                new SqlParameter("@ApplicationNo", lblApplicationNo.Text),
                new SqlParameter("@rate",rbt),
                new SqlParameter("@review",txtReview.Text),
            };

                DataSet ds = Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "SaveFeedback", Params);
                dbConnection.Dispose(Con);
                Label2.Text = "Feedback Successfully submitted";
                Label2.ForeColor = System.Drawing.Color.Green;
                txtReview.Text = "";
                RadioButton1.Checked = false;
                RadioButton2.Checked = false;
                RadioButton3.Checked = false;
                RadioButton4.Checked = false;
                RadioButton5.Checked = false;
            }
            catch (Exception ex)
            { dbConnection.Dispose(Con); }
        }
    }




}