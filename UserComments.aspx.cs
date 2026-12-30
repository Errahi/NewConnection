using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class UserComments : System.Web.UI.Page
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
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }
            hdnType.Value = Session["OfficeType"].ToString();
            hdnUserCode.Value = Session["SerialCode"].ToString();
            if (!IsPostBack)
            {
                GetUserComments();
            }
        }
        else
        {
            Response.Redirect("~/Login.aspx", true);
        }
    }

    private string GetUserComments()
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            //SqlParameter[] Params =  { 			
            //                            new SqlParameter("@UserCode",Session["SerialCode"] ),
            //                            new SqlParameter("@OfficeType",Session["OfficeType"])
            //};
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetUserComments");
            int j = 1;
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        strData += "<tr><td>" + j + "</td><td><span>" + ds.Tables[0].Rows[i]["Name"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["FatherName"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["EmailID"] + "</span></td><td><span>" + ds.Tables[0].Rows[i]["PhoneNumber"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["SendDate"] + "</span></td><td><a onclick='SeeUserComment(this);' href='javascript:void(0);'>See Comments</a><label class='userComment' style='display:none;'>" + ds.Tables[0].Rows[i]["Comment"].ToString() + "</label></td></tr>";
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
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }
}