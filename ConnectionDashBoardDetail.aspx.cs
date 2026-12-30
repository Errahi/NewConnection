using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.Script.Serialization;
using System.Data;
using System.Text;
using System.IO;
using System.EnterpriseServices;
using System.Configuration;
using System.Net;
using System.Security.Principal;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;


public partial class ConnectionDashBoardDetail : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public String UserName = String.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        SetTooltip();
        
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null)
        {

            UserName = Session["UserName"].ToString().ToUpper();
            hdnType.Value = Session["OfficeType"].ToString();
            ApplicationName = Session["Name"].ToString();
            hdnOfficeName.Value = Session["Name"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();
            if (ApplicationName == "DAKSHIN" || ApplicationName == "Dakshin")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }

            string encryptedQueryString = Context.Request.Url.ToString();
            encryptedQueryString = encryptedQueryString.Split('?')[1];
            encryptedQueryString = encryptedQueryString.Replace("%2f", "/").Replace("%3d", "=");
             if (!string.IsNullOrEmpty(encryptedQueryString))
             {
                 encryptedQueryString = encryptedQueryString.Replace("%", "/");
                 string decryptedQueryString = AESEncrytDecry.DecryptStringAES(encryptedQueryString);
                 string[] decryptedQueryString1 = decryptedQueryString.Split('&');
                 string ApplicationNumber = decryptedQueryString1[0].Split('=')[1];
                 //ApplicationNumber = Request.QueryString["ApplicationNo"];
                 hdnApplicationNumber.Value = ApplicationNumber;
                 GetLastLogin();
                if(!IsPostBack)
                {
                    BindPanchayatCode();
                    //BindVillageCode();
					 // For ROC Mohit 
                    getObservations(hdnApplicationNumber.Value);
                }
                 
                
            }
            
        }
        else
        {
            Response.Redirect("Login.aspx", false);
        }

    }
  // For ROC Mohit 
    public void getObservations(string id)
    {

        try
        {
            SqlConnection con = new SqlConnection();
            con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            DataSet dsData = new DataSet();
            dsData = new System.Data.DataSet();
            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select remarks, CONVERT(VARCHAR, remdate, 105) AS remdate  from tbl_can_track where AppNumber='" + id + "' order by id desc");
            StringBuilder strData = new StringBuilder();
            strData.Append("<table>");
            if (dsData.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                {
                    if (dsData.Tables[0].Rows[i]["remarks"].ToString() != "")
                    {
                        strData.Append("<tr><td style='color:#ff0000;'>" + dsData.Tables[0].Rows[i]["remdate"].ToString() + " : " + dsData.Tables[0].Rows[i]["remarks"].ToString() + "</td></tr>");
                    }
                }
                div3.Visible = true;
                div.Visible = true;
                div1.Visible = true;
                div2.Visible = true;
                div5.Visible = true;
                div6.Visible = true;
				  div7.Visible = true;
				   div8.Visible = true;
            }
            else
            { 
                div3.Visible = false;
                div.Visible = false;
                div1.Visible = false;
                div2.Visible = false;
                div5.Visible = false;
                div6.Visible = false;
				  div7.Visible = false;
				   div8.Visible = false;

            }
            strData.Append("</table>");
            lbltread.Text = strData.ToString();
            lblthread1.Text= strData.ToString();
            lblthread2.Text = strData.ToString();
            lblthread3.Text = strData.ToString();
            lblthread5.Text = strData.ToString();
            lblthread6.Text = strData.ToString();
			lblthread7.Text = strData.ToString();
			lblthread8.Text = strData.ToString();
        }
        catch (Exception ex)
        { lbltread.Text = ""; }


    }
    public void BindVillageCode(string panchayat)
    {
        try
        {


            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, @"SELECT VillageCode, VillageName FROM tblPanchayatVillageCode WHERE SubDivCode = '"  + hdnSubDivisionCode.Value +"' AND PanchayatCode = '" + panchayat + "' ORDER BY VillageCode ASC");
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlVillageCode.DataSource = dsData.Tables[0];
              
                ddlVillageCode.DataValueField = "VillageCode";
                ddlVillageCode.DataTextField = "VillageName";
                
                ddlVillageCode.DataBind();
                ddlVillageCode.Items.Insert(0, new System.Web.UI.WebControls.ListItem("---Select---", "111"));
                ddlVillageCode.Items.FindByValue("111").Selected = true;
                ddlVillageCode.Items.Insert(1, new System.Web.UI.WebControls.ListItem("Other", "0"));

                //ddlVillageCode.Items.FindByValue("113").Selected = false;




            }
            else
            {
                ddlVillageCode.Items.Add(new System.Web.UI.WebControls.ListItem("Other", "0"));
                ddlVillageCode.Items.FindByValue("0").Selected = true;

            }

            //ListItem lst = new ListItem("---Select---", "0");

            //ddlVillageCode.Items.Insert(0, lst);


        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {
            dbConnection.Dispose(con);
        }
    }
    public void BindPanchayatCode()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT PanchayatCode,PanchayatName FROM tblPanchayatVillageCode where SubDivCode ='" + hdnSubDivisionCode.Value + "' ORDER BY PanchayatCode ASC");
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlPanchayat.DataSource = dsData.Tables[0];
                ddlPanchayat.DataValueField = "PanchayatCode";
                ddlPanchayat.DataTextField = "PanchayatName";
                hndDDLPanchyatCode.Value = ddlPanchayat.SelectedValue;
                ddlPanchayat.DataBind();
                //ddlPanchayat.Items.Insert(0, new ListItem("--Select--", "0"));
                ddlPanchayat.Items.Insert(0,new System.Web.UI.WebControls.ListItem("---Select---", "112"));
                ddlPanchayat.Items.FindByValue("112").Selected = true;
                ddlPanchayat.Items.Insert(1,new System.Web.UI.WebControls.ListItem("Other", "0"));



            }
            else
            {
                ddlPanchayat.Items.Insert(0, new System.Web.UI.WebControls.ListItem("---Select---", "112"));
                ddlPanchayat.Items.Add(new System.Web.UI.WebControls.ListItem("Other", "0"));
                //ddlPanchayat.Items.FindByValue("0").Selected = true;
            }


            //ListItem lst = new ListItem("---Select---", "0");
            //ddlPanchayat.Items.Insert(0, lst);



        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {
            dbConnection.Dispose(con);
        }
    }
    protected void SetTooltip()
    {
        //ankds.Attributes["Data-content"] = "Feb-March";
        //a2.Attributes["Data-content"] = "Feb-March";
        //a3.Attributes["Data-content"] = "Feb";
        //a4.Attributes["Data-content"] = "Feb";
        //a5.Attributes["Data-content"] = "Feb";

    }

    public void GetLastLogin()
    {
        if (Session["AreaType"].ToString() == "1")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            con = new SqlConnection(Databasename);
        }
        else if (Session["AreaType"].ToString() == "2")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);
        }

        //con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());
        try
        {
            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                con.Open();

            DataSet dsData = new DataSet();
            dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetLastLogin", new SqlParameter("@SerialCode", Session["SerialCode"]));
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {

                spnLastLogin.InnerText = dsData.Tables[0].Rows[0]["LastLoginDate"].ToString();
            }
            else
            {
                spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {
            dbConnection.Dispose(con);
        }
    }

    protected void ddlPanchayat_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindVillageCode(ddlPanchayat.SelectedValue);
    }
}