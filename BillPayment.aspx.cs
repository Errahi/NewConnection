using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class BillPayment : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillDistrict();
            FillSubDivision();
        }
    }

    protected void btnPaymentFile_Click(object sender, EventArgs e)
    {
        string path1 = @"D:\UhDemo\PaymentFile\";

        string FileName = DateTime.Now.Hour + "_" + DateTime.Now.Minute + "_" + DateTime.Now.Second + "" + DateTime.Today.Day + "_" + DateTime.Today.Month + ".txt";
        string CompleteFileName = path1 + FileName;
        if (File.Exists(Server.MapPath("~/PaymentFile/") + FileName))
        {
            File.Delete(Server.MapPath("~/PaymentFile/" + FileName));
        }
        fileUpload.SaveAs(Server.MapPath("PaymentFile/" + FileName));

        if (con.State == ConnectionState.Closed)
        {
            con.Open();
        }
        try
        {
            SqlCommand cmdBillPayment = new SqlCommand("AddPaymentDetail", con);
            cmdBillPayment.CommandType = CommandType.StoredProcedure;
            cmdBillPayment.CommandTimeout = int.MaxValue;
            cmdBillPayment.Parameters.Add("@filename", SqlDbType.VarChar).Value = CompleteFileName;
            cmdBillPayment.Parameters.Add("@CircleCode", SqlDbType.Int).Value = Convert.ToInt32(ddlCircle.SelectedValue);
            cmdBillPayment.Parameters.Add("@SubDivision", SqlDbType.Int).Value = Convert.ToInt32(ddlSubDivision.SelectedValue);
            object obj = cmdBillPayment.ExecuteScalar();
            if (obj == null)
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }


    private void FillDistrict()
    {

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        SqlCommand cmd = new SqlCommand("spfillDistricts", con);
        try
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            ddlCircle.DataSource = ds;

            if (ds.Tables[0].Rows.Count > 0)
            {
                ddlCircle.DataTextField = "fsDistrictName";
                ddlCircle.DataValueField = "fanserialcode";
                ddlCircle.DataBind();
            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            cmd.Dispose();
            con.Close();
        }
    }
    private void FillSubDivision()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",ddlCircle.SelectedValue)                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            ddlSubDivision.DataSource = dsData;
            ddlSubDivision.DataValueField = "fanSubDivCode";
            ddlSubDivision.DataTextField = "fsSubDivName";
            ddlSubDivision.DataBind();
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {

            con.Close();
        }
    }
    protected void ddlCircle_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindSubDiv();
    }

    public void BindSubDiv()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        try
        {
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddlCircle.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]));
            ddlSubDivision.DataSource = ds.Tables[0];
            ddlSubDivision.DataTextField = "fsSubDivName";
            ddlSubDivision.DataValueField = "fanSubDivCode";
            ddlSubDivision.DataBind();
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }
}