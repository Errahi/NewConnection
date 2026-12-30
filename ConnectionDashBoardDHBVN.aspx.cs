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

public partial class ConnectionDashBoardDHBVN : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public String UserName = String.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        
        SetTooltip();
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null && Session["OfficeType"]!=null)
        {
            UserName = Session["UserName"].ToString().ToUpper();
            ApplicationName = Session["Name"].ToString();
            hdnType.Value = Session["OfficeType"].ToString();
            hdnZoneCode.Value = Session["ZoneOffice"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();
            hdnCompCode.Value = Session["CmpCode"].ToString();
            hdnAreaType.Value = Session["AreaType"].ToString();
            hdnDBConID.Value = Session["DBConID"].ToString();
            hndSessionCode.Value = Session["SerialCode"].ToString();
            if (!Page.IsPostBack)
            {
                BindZone();
                //BindCircleSubDiv(ZoneID:'0');
                BindCircleSubDiv(Convert.ToInt32(hdnZoneCode.Value));
                BindCircleWiseDivision(Convert.ToInt32(hdnZoneCode.Value), Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value));
                BindSubdivision(Convert.ToInt32(hdnZoneCode.Value), Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value), Convert.ToInt32(hdnSubDivisionCode.Value));

            }
            //BindZone();
            //BindCircleSubDiv();

            if (hdnType.Value != "26")
            {

                
                li_RptOnlinePaymentNewConnection.Visible = true;
                li_EnergyEfficentBHPWise.Visible = true;
            }

            else
            {
                li_RptHEPCPerformance.Visible = true;
                li_RptOnlinePaymentNewConnection.Visible = false;
                li_EnergyEfficentBHPWise.Visible = false;

            }


            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            if (Request.QueryString["t"] != null)
            {
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
            }

            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx", false);
        }

    }

    public void BindZone()
    {
        try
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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
                                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetZoneDetailByUserIDNew2021", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlZoneNew.DataSource = dsData.Tables[0];
                ddlZoneNew.DataValueField = "ZoneCode";
                ddlZoneNew.DataTextField = "ZoneName";
                ddlZoneNew.DataBind();
                //ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15" || Session["OfficeType"].ToString() == "25")
                {
                    ddlZoneNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
            }

            if (Session["OfficeType"].ToString() == "5" || Session["OfficeType"].ToString() == "3" || Session["OfficeType"].ToString() == "26")
            {
                ddlZoneNew.Enabled = false;
            }
            else
            {
                ddlZoneNew.Enabled = true;
            }


        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
    }
    public void BindCircleSubDiv(int ZoneID)
    {
        try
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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
                                             new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew2021", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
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

                if (Session["OfficeType"].ToString() == "26")
                {
                    ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlCircleNew.SelectedItem.Value = "0";
                    ddlCircleNewC.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlCircleNewC.SelectedItem.Value = "0";

                    //if (Session["SerialCode"].ToString() == "151654")
                    //{
                    //    ddlZoneNew.Items.Insert(0, new ListItem("HISAR ZONE", "1"));
                    //    //ddlZoneNew.SelectedItem.Value = "CEHISAR";


                    //}
                    //else
                    //{
                    //    ddlZoneNew.Items.Insert(0, new ListItem("DELHI ZONE", "2"));
                    //    //ddlZoneNew.SelectedItem.Value = "CEDELHI";

                    //}
                }
            }

            
            if (Session["OfficeType"].ToString() != "26")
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
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
    }
    public void BindCircleWiseDivision(int ZoneID, int CircleID, int DivisionCode)
    {
        try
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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            //int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);

            SqlParameter[] Params =  { 

				                             new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionCode",DivisionCode),
                                             
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleCodeForRefund2021", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlDivisionNew.DataSource = dsData.Tables[0];
                ddlDivisionNew.DataValueField = "fanDivCode";
                ddlDivisionNew.DataTextField = "fsDivName";
                ddlDivisionNew.DataBind();
                //ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));


            }



            else
            {
                ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


            if (Session["OfficeType"].ToString() == "3")
            {
                ddlDivisionNew.Enabled = false;
            }
            else
            {
                ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                ddlDivisionNew.Enabled = true;
            }

            //else
            //{
            //    ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            //}
        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
    }
    public void BindSubdivision(int ZoneID, int CircleID, int DivisionID, int SubdivisionID)
    {
        try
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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                          new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionID",DivisionID),
                                              new SqlParameter("@SubDivCode",SubdivisionID)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByCircleCodeForRefund2021", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlSubDivisionNew.DataSource = dsData.Tables[0];
                ddlSubDivisionNew.DataValueField = "fanSubDivCode";
                ddlSubDivisionNew.DataTextField = "fsSubDivName";
                ddlSubDivisionNew.DataBind();
                //ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                //ddlSubDivisionNew.SelectedItem.Value = "0";
            }

            else
            {
                ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


            if (Session["OfficeType"].ToString() == "3")
            {
                ddlSubDivisionNew.Enabled = false;
            }
            else
            {
                ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                ddlSubDivisionNew.Enabled = true;
            }

            //else
            //{
            //    ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            //}
        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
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
    protected void ddlZoneNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        BindCircleSubDiv(ZoneID);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(ZoneID, CircleID, Convert.ToInt32(hdnDivisionCode.Value));
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        BindSubdivision(ZoneID, CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlCircleNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(ZoneID, CircleID, Convert.ToInt32(hdnDivisionCode.Value));
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        BindSubdivision(ZoneID, CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindSubdivision(ZoneID, CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlSubDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {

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
			if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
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
            throw new Exception(ex.ToString());
			if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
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