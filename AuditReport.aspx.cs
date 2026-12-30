using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class AuditReport : System.Web.UI.Page
{
    public String strData = "";
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {

            if (Session["AreaType"].ToString() == "1")
            {
                con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            }
            else if (Session["AreaType"].ToString() == "2")
            {
                con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
            }
            else
            {
                con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
                //con = dbConnection.GetConnection();
            }
            hdnType.Value = Session["OfficeType"].ToString();
            hdnUserCode.Value = Session["SerialCode"].ToString();
            if (!IsPostBack)
            {
                BindCircle();
                GetLoginDetails();
            }
        }
        else
        {
            Response.Redirect("~/Login.aspx", true);
        }
    }

    private string GetLoginDetails()
    {
        try
        {
            SqlParameter[] Params =  { 			
                                        new SqlParameter("@UserCode",Session["SerialCode"] ),
                                        new SqlParameter("@OfficeType",Session["OfficeType"]),
                                        new SqlParameter("@AreaType",Convert.ToInt32(Session["AreaType"].ToString())),
                                        new SqlParameter("@Circle",ddlCircle.SelectedValue),
                                        new SqlParameter("@Division",ddlDivision.SelectedValue),
                                        new SqlParameter("@FilterType",ddlFilteredBy.SelectedValue)
			};
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetBindSubDivTest", Params);
            int j = 1;
            string color="danger";
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        if (i % 2 == 0)
                        {
                            color = "success";
                        }
                        else
                        {
                            color = "danger";
                        }
                        strData += "<tr class='"+color+"'><td>" + j + "</td><td><span>" + ds.Tables[0].Rows[i]["fsUserName"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["LLDate"] + "</span></td><td><span>" + ds.Tables[0].Rows[i]["OfficeType"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Name"].ToString().ToUpper() + "</span></td></tr>";
                        j++;
                    }
                }
                else
                {
                    strData += "<span> No Record Found.</span>";

                }
            }

            return strData;
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    private void BindCircle()
    {
        try
        {
            ddlCircle.Items.Clear();
            ddlDivision.Items.Clear();
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleForAuditReport",new SqlParameter("@AreaType",Session["AreaType"].ToString()));

            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircle.DataSource = dsData.Tables[0];
                ddlCircle.DataValueField = "fanCircleCode";
                ddlCircle.DataTextField = "fsCircleName";
                ddlCircle.DataBind();
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "4")
                {
                    ddlCircle.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlCircle.SelectedItem.Value = "0";
                }
                BindDivisionByCircleID(Convert.ToInt32(ddlCircle.SelectedValue));
            }
            else
            {
                ddlCircle.Items.Insert(0, "Select circle.");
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

    private void BindDivisionByCircleID(int CircleId)
    {
        try
        {
            SqlParameter[] Params =   { 
                                            //new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            //new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@CircleId",CircleId)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleIDForAuditReport", Params);

            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlDivision.DataSource = dsData.Tables[0];
                ddlDivision.DataValueField = "fanDivCode";
                ddlDivision.DataTextField = "fsDivName";
                ddlDivision.DataBind();
                ddlDivision.Items.Insert(0, new ListItem("ALL", "0"));
                ddlDivision.SelectedItem.Value = "0";
            }
            else
            {
                ddlDivision.Items.Insert(0, new ListItem("ALL", "0"));
                ddlDivision.SelectedItem.Value = "0";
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

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        GetLoginDetails();
    }
    protected void ddlCircle_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindDivisionByCircleID(Convert.ToInt32(ddlCircle.SelectedValue));
    }
}