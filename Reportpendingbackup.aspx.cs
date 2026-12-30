using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Xml;
using System.Security.Cryptography;
using System.Security;
using System.Text;
using NSNA.Utility;
using Microsoft.ApplicationBlocks.Data;
using System.Web.Services;
using DatabaseLayer.Conn;
public partial class Default3 : System.Web.UI.Page
{
    SqlConnection con = dbConnection.GetConnection();
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack == true)
        {

            txtOldApp.Value = "";
            txtSubDiv.Value = "";
            FillCircles();
          
        }
    }

    private void FillCircles()
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        DataSet ds = new DataSet();
        ddlCircle.Items.Clear();
        ddlCircle.Items.Add(new ListItem("--select--", "0"));
       ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select  fsCircleName,fanCircleCode from tblCircle order by fsCircleName asc");
        dbConnection.Dispose(con);
        if (ds.Tables[0].Rows.Count>0)
        {
            for (int i = 0; i <= ds.Tables[0].Rows.Count - 1; i++)
            {
                ddlCircle.Items.Add(new ListItem(ds.Tables[0].Rows[i]["fsCircleName"].ToString(), ds.Tables[0].Rows[i]["fanCircleCode"].ToString()));
            
            }
        }

    }
    private void FillSubdiv(String circleID)
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        DataSet ds = new DataSet();
        ddlsubdiv.Items.Clear();
        ddlsubdiv.Items.Add(new ListItem("--select--", "0"));
        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select fsSubDivName + ' - ' + fsDescription as divname,fanSubDivCode from tblSubDivision where fanCircleCode=" + circleID + " order by divname asc ");
        dbConnection.Dispose(con);
        if (ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i <= ds.Tables[0].Rows.Count - 1; i++)
            {
                ddlsubdiv.Items.Add(new ListItem(ds.Tables[0].Rows[i]["divname"].ToString(), ds.Tables[0].Rows[i]["fanSubDivCode"].ToString()));

            }
        }

    }

    protected void ddlCircle_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillSubdiv(ddlCircle.SelectedValue);
    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {   
            TransferData();   
    }

    private void TransferData()
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        DataSet ds = new DataSet();
        SqlParameter[] Params = {
                                            new SqlParameter("@applicationnumber",txtOldApp.Value.ToUpper()),
                                            new SqlParameter("@subdivname",txtSubDiv.Value.ToUpper())
         };
        ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "APPTransfer_dh", Params);
        dbConnection.Dispose(con);
        if (ds.Tables[0].Rows[0]["result"].ToString() == "Not")
        {

            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "Application Does not exists in our system!";
            pnlModal.Style["display"] = "flex";
        }
        if (ds.Tables[0].Rows[0]["result"].ToString() == "Already Transfered")
        {
            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "Already Transfered";
            pnlModal.Style["display"] = "flex";

        }
        if (ds.Tables[0].Rows[0]["result"].ToString() == "Application Transfered Sucessfully")
        {

            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "Application Transfered Sucessfull.. <br />New Application Number--" + ds.Tables[0].Rows[0]["a"].ToString();
            pnlModal.Style["display"] = "flex";
        }
    }


    protected void btnCloseModal_Click(object sender, EventArgs e)
    {
        // Hide the modal by setting the panel's display to none
        pnlModal.Style["display"] = "none";
        Response.Redirect("NPRApplications.aspx");
    }

    protected void btnClosemeonly_Click(object sender, EventArgs e)
    {
        // Hide the modal by setting the panel's display to none
        pnlModal.Style["display"] = "none";

    }

    protected void btnShowPass_Click(object sender, EventArgs e)
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        DataSet ds = new DataSet();
      
        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select * from tblLogin where fsUserName='"+ txtusername.Value.ToString() + "'");
        dbConnection.Dispose(con);
        if (ds.Tables[0].Rows.Count > 0)
        {

         //   lblPassword.Text ="Hoorey Your Password:- " + ds.Tables[0].Rows[0]["fsPassword"].ToString();
            Base obj = new Base();
            lblPassword.Text = "i o your password:- " + obj.Decrypt(ds.Tables[0].Rows[0]["fsPassword"].ToString());
        }
        else
        {
            lblPassword.Text = "No Such User Exists";


        }
    }

    protected void BtnUpdate_Click(object sender, EventArgs e)
    {
        String sqlStr = "";

        if (ddlPaymentType.Value == "0")
        {

            sqlStr = "update applicationform set ReceiptDate=getdate(),ReceiptNumber=333,ApplicationFeePaymentMode=1,InitialPaymentDate=getdate()  where ApplicationNumber=@applicationnumber";
          
        }
        else if (ddlPaymentType.Value == "1")
        {
            
            sqlStr = "update applicationform set DemandNoticeFeePaymentMode = 1, DemandNoticeReceiptNumber = 1, DemandNoticeReceiptDate = getdate() where ApplicationNumber = @applicationnumber";
        }
        else if (ddlPaymentType.Value == "2")
        {
            
            sqlStr = "update applicationform set additionalpaymentreceipt=1,additionalpaymentreceiptdate=getdate()  where ApplicationNumber=@applicationnumber";
        }


        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
     
        SqlParameter[] Params = {
                                            new SqlParameter("@applicationnumber",txtAppNumber.Value.ToUpper())
                                         
         };
        int i = SqlHelper.ExecuteNonQuery(con, CommandType.Text, sqlStr, Params);
        dbConnection.Dispose(con);
        btnClosemeonly.Visible = true;
        btnCloseModal.Visible = false;
        lblAlertInfo.Text = "Payment update Sucessfull..";
        pnlModal.Style["display"] = "flex";



    }

    protected void goButton_Click(object sender, EventArgs e)
    {
        goButton613();
    }
    private void goButton613()
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        DataSet ds = new DataSet();
        SqlParameter[] Params = {
                                            new SqlParameter("@step",category.Value),
                                            new SqlParameter("@circleID",ddlCircle.SelectedValue),
                                            new SqlParameter("@SubDivID",ddlsubdiv.SelectedValue)
         };
        ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "reportlisting", Params);
        dbConnection.Dispose(con);
        if (ds.Tables[0].Rows.Count > 0)
        {
            grdapp.DataSource = ds.Tables[0];
            grdapp.DataBind();


        }
        else
        {

            grdapp.DataSource = null;
            grdapp.DataBind();

        }
    }
}




