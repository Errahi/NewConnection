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
using System.Web.UI.WebControls;
using DatabaseLayer.Conn;

public partial class ConnectionDashBoard : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public String UserName = String.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
	string Databasename;

    protected void Page_Load(object sender, EventArgs e)
    {
        SetTooltip();
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null && Session["OfficeType"]!=null)
        {
            UserName = Session["UserName"].ToString().ToUpper();
            ApplicationName = Session["Name"].ToString();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();
            hdnCompCode.Value = Session["CmpCode"].ToString();
            hdnAreaType.Value = Session["AreaType"].ToString();
            hdnDBConID.Value = Session["DBConID"].ToString();
            hndSessionCode.Value = Session["SerialCode"].ToString();

            
            if (Session["AreaType"].ToString() == "1")
            {
                Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (Session["AreaType"].ToString() == "2")
            {
                Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }

			
			BindCircleSubDiv();
			
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }

            if (Session["OfficeType"].ToString() == "26")
            {

                Response.Redirect("ConnectionDashBoardDHBVN.aspx");
            }


            if (hdnType.Value != "25")
            {
				li_Sc.Visible=false;
                li_ITax.Visible = true;
                li_PDCOC.Visible = true;
            }

            else
            {
				li_Sc.Visible=true;
                li_ITax.Visible = false;
                li_PDCOC.Visible = false;

            }


            if (hdnType.Value == "2")
            {

                li_HERCdetails.Visible = true;
            }

            else
            {
                li_HERCdetails.Visible = false;

            }

              //for ROC mohit
            if (hdnType.Value == "3")
            { liNDC.Visible = true;
                
                div1102.Visible = false;
               
            }
            else
            { liNDC.Visible = false;
               
                div1102.Visible = true;
                
            }
               // for ROC end
		

          if (UserName == "XEN01")
            // if (hdnType.Value == "5")
            {
                LiRos.Visible = true;
            }
            else
            { LiRos.Visible = false; }
		

            if (hdnType.Value != "15")
            {

                li_ApplicationDetailReport.Visible = true;
                li_ApplicationDetailReportCom.Visible = false;
            }

            else
            {
                li_ApplicationDetailReport.Visible = false;
                li_ApplicationDetailReportCom.Visible = true;

            }


             if(Session["SerialCode"].ToString()== "151670" || hdnType.Value == "2")
            {
                li_OfflinePay.Visible = true;
                //DR.Visible = true;
				 //li_Update_Payment.Visible = true;
				 //pd
                li_Update_Payment1.Visible = true;
                //pd
            }
            else
            {
                li_OfflinePay.Visible = false;
               // DR.Visible = false;
				 //li_Update_Payment.Visible = false;
				   //pd
                li_Update_Payment1.Visible = false;
                //pd
            }

			if (Request.QueryString["t"] != null)
            {
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
            }
			
			   string query = "SELECT top 20   l.fsUserName as UserName,l.fsDescription as Discription,h.LoginDate,h.IP FROM tblLogin l inner join tblLoginHistory h on l.fanSerialCode=h.UserID where fsUserName = '" + Session["UserName"].ToString() + "' order by h.LoginHistoryID desc "; 
				
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
				DataSet ds1 = new DataSet();
				ds1 = SqlHelper.ExecuteDataset(Databasename, CommandType.Text, query, Params);
				con.Close(); 
				
				if (ds1.Tables.Count > 0 )
				{
					GridView1.DataSource = ds1;
					GridView1.DataBind();
				}

            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx", false);
        }

    }

    public void BindCircleSubDiv()
    {
        try
        {


           // if (Session["AreaType"].ToString() == "1")
           // {
           //     string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
           //     con = new SqlConnection(Databasename);
           // }
           // else if (Session["AreaType"].ToString() == "2")
           // {
           //     string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
           //     con = new SqlConnection(Databasename);
           // }



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircleNew.DataSource = dsData.Tables[0];
                ddlCircleNew.DataValueField = "CircleOffice";
                ddlCircleNew.DataTextField = "fsCircleName";
                ddlCircleNew.DataBind();
                ddlCircleNewC.DataSource = dsData.Tables[0];
                ddlCircleNewC.DataValueField = "CircleOffice";
                ddlCircleNewC.DataTextField = "fsCircleName";
                ddlCircleNewC.DataBind();

                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15" || Session["OfficeType"].ToString() == "25")
                {
                    ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlCircleNew.SelectedItem.Value = "0";
                    ddlCircleNewC.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlCircleNewC.SelectedItem.Value = "0";
                }
            }

            if (Session["OfficeType"].ToString() != "2" && Session["OfficeType"].ToString() != "15" && Session["OfficeType"].ToString() != "25")
            {
                ddlCircleNew.Enabled = false;
                ddlCircleNewC.Enabled = false;
            }
            else
            {
                ddlCircleNew.Enabled = true;
                ddlCircleNewC.Enabled = true;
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
       // if (Session["AreaType"].ToString() == "1")
      //  {
      //      string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
       //     con = new SqlConnection(Databasename);
       // }
       // else if (Session["AreaType"].ToString() == "2")
       // {
       //     string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
       //     con = new SqlConnection(Databasename);
       // }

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


    [WebMethod]
    public static string hashpassword(string Password)
    {
        Base obj = new Base();
        string epassword = string.Empty;
        epassword = obj.Encrypt(Password);
        return epassword;
    }

}