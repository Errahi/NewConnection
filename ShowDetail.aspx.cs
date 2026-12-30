using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;
using DatabaseLayer.Conn;

public partial class ShowDetail : System.Web.UI.Page
{
    public string strHierarchy = string.Empty;
    SqlConnection con = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();
            if (!IsPostBack)
            {
                BindMenuHierarchy();
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void BindMenuHierarchy()
    {
        try
        {
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@subdiv",Convert.ToInt32(Request.QueryString["SubDivision"])),
                new SqlParameter("@cycle",Convert.ToInt32(Request.QueryString["Cycle"]))

            };

            SqlParameter[] ParamsLedger = 
            { 
                new SqlParameter("@SubDivCode",Convert.ToInt32(Request.QueryString["SubDivision"]))
            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "spSubDIVSUMMary", Params);
            DataSet dtledger = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDistLedger", ParamsLedger);

            if (DTExceptionDetail.Tables.Count > 0)
            {
                if (DTExceptionDetail.Tables[0].Rows.Count > 0)
                {
                    strHierarchy = "<ul id='chart-source'><div id='chart-container'>";
                    DataView view = new DataView(DTExceptionDetail.Tables[0]);
                    DataTable distinctValues = view.ToTable(true, "fssubdivNAME");
                    DataTable distinctValuesCat = view.ToTable(true, "fsBCName");
                    DataTable distinctValuesGroup = view.ToTable(true, "fngroup", "fsBCName");
                    DataTable distinctValuesfsledger = view.ToTable(true, "fsledger", "fngroup", "cnt");

                    object sumSubDiv = null;
                    for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
                    {
                        sumSubDiv = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsSubDiv is null and fssubdivNAME is null and fsdescription is null and fsBCName is null and fngroup is null and fsledger is null ");
                    }

                    strHierarchy += "<li class='special' title='" + distinctValues.Rows[1]["fssubdivNAME"] + "' type='1'><em>" + distinctValues.Rows[1]["fssubdivNAME"] + "</em><br/><span>(" + sumSubDiv + ")</span><ul>";

                    for (int i = 0; i < distinctValuesCat.Rows.Count; i++)
                    {
                        int S = 0;

                        if (distinctValuesCat.Rows[i]["fsBCName"].ToString() != "")
                        {
                            object sumObjectD;
                            sumObjectD = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                            strHierarchy += "<li title='" + distinctValuesCat.Rows[i]["fsBCName"] + "' type='2'><div style='margin-top:2px;'><span>" + distinctValuesCat.Rows[i]["fsBCName"] + "</span><br /><span>(" + sumObjectD + ")</span></div>";
                            strHierarchy += "<ul>";
                            S = ++S;
                            int j = 0;
                            foreach (DataRow data in distinctValuesGroup.Select("fsBCName='" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
                            {
                                object sumObject;
                                sumObject = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                                strHierarchy += "<li title='" + data["fngroup"] + "' type='3'><div style='margin-top:2px;'><span>" + data["fngroup"] + "</span><br/><span>(" + sumObject + ")</span></div>";
                                strHierarchy += "<ul>";
                                j = ++j;


                                foreach (DataRow dataLedger in dtledger.Tables[0].Select("fngroup='" + distinctValuesGroup.Rows[j]["fngroup"] + "' and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
                                {
                                    object sumObjectA;

                                    sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + distinctValuesGroup.Rows[j]["fngroup"] + " and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                                    strHierarchy += "<li title='" + dataLedger["fsledger"] + "' type='4'><div style='margin-top:2px;'><span>" + dataLedger["fsledger"] + "</span><br/><span>(" + sumObjectA + ")</span></div></li>";
                                }
                                strHierarchy += "</ul></li>";
                            }
                            strHierarchy += "</ul></li>";
                        }
                    }
                    strHierarchy += "</ul></li></div></ul>";
                }
                else
                {
                    strHierarchy += "<span><h5 style='margin-left:416px;margin-top:150px;'>No Record Found.</h5></span>";
                }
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
}