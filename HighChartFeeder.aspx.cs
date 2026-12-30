using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class HighChartFeeder : System.Web.UI.Page
{
    public string strHierarchy = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindMenuHierarchy();
        }
    }

    public void BindMenuHierarchy()
    {
        strHierarchy = "<span><h4 style='margin-left:445px;margin-top:240px;'><strong>Page Under Construction.</strong></h4></span>";
        //SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
        //DataSet DTExceptionDetail = new System.Data.DataSet();
        //DataSet dtledger = new System.Data.DataSet();
        //if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        //{
        //    con.Open();
        //}

        //System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("spSubDIVSUMMary", con);
        //cmd.CommandType = System.Data.CommandType.StoredProcedure;
        //cmd.Connection = con;
        //cmd.CommandTimeout = 5000;
        //cmd.Parameters.AddWithValue("@subdiv", Convert.ToInt32(Request.QueryString["SubDivision"]));
        //cmd.Parameters.Add("@cycle", Convert.ToInt32(Request.QueryString["Cycle"]));
        //SqlDataAdapter adp = new SqlDataAdapter(cmd);
        //adp.Fill(DTExceptionDetail);

        //System.Data.SqlClient.SqlCommand cmdledger = new System.Data.SqlClient.SqlCommand("GetDistLedger", con);
        //cmdledger.CommandType = System.Data.CommandType.StoredProcedure;
        //cmdledger.Connection = con;
        //cmdledger.CommandTimeout = 5000;
        //cmdledger.Parameters.AddWithValue("@SubDivCode", Convert.ToInt32(Request.QueryString["SubDivision"]));
        //SqlDataAdapter adpledger = new SqlDataAdapter(cmdledger);
        //adpledger.Fill(dtledger);

        //if (DTExceptionDetail.Tables.Count > 0)
        //{
        //    if (DTExceptionDetail.Tables[0].Rows.Count > 0)
        //    {
        //        strHierarchy = "<ul id='chart-source'><div id='chart-container'>";
        //        DataView view = new DataView(DTExceptionDetail.Tables[0]);
        //        DataTable distinctValues = view.ToTable(true, "fssubdivNAME");
        //        DataTable distinctValuesCat = view.ToTable(true, "fsBCName");
        //        DataTable distinctValuesGroup = view.ToTable(true, "fngroup", "fsBCName");
        //        DataTable distinctValuesfsledger = view.ToTable(true, "fsledger", "fngroup", "cnt");
        //        distinctValuesGroup.DefaultView.Sort = "fngroup DESC";

        //        //convert DataSet table to DataView  
        //        DataView dv = distinctValuesGroup.DefaultView;

        //        //apply the sort   
        //        dv.Sort = "fngroup ASC";        // DESC

        //        //save back into our dataset  
        //        distinctValuesGroup = dv.ToTable();

        //        object sumSubDiv = null;
        //        for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
        //        {
        //            sumSubDiv = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsSubDiv is null and fssubdivNAME is null and fsdescription is null and fsBCName is null and fngroup is null and fsledger is null ");
        //        }

        //        strHierarchy += "<li class='special' title='" + distinctValues.Rows[1]["fssubdivNAME"] + "' type='1'><em>" + distinctValues.Rows[1]["fssubdivNAME"] + "</em><br/><span>(" + sumSubDiv + ")</span><br/><input type='button' class='special btnAction' typeval='1' id='" + distinctValues.Rows[1]["fssubdivNAME"] + "' value='Detail' /><ul>";

        //        for (int i = 0; i < distinctValuesCat.Rows.Count; i++)
        //        {
        //            int S = 0;

        //            if (distinctValuesCat.Rows[i]["fsBCName"].ToString() != "")
        //            {
        //                object sumObjectD;
        //                sumObjectD = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

        //                strHierarchy += "<li title='" + distinctValuesCat.Rows[i]["fsBCName"] + "' type='2'><div style='margin-top:2px;'><span>" + distinctValuesCat.Rows[i]["fsBCName"] + "</span><br /><span>(" + sumObjectD + ")</span><br/><input type='button' class='btnAction' typeval='2' id='" + distinctValuesCat.Rows[i]["fsBCName"] + "' value='Detail' /></div>";
        //                strHierarchy += "<ul>";
        //                S = ++S;
        //                int j = 0;
        //                foreach (DataRow data in distinctValuesGroup.Select("fsBCName='" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
        //                {
        //                    object sumObject;
        //                    sumObject = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

        //                    strHierarchy += "<li title='" + data["fngroup"] + "' type='3'><div style='margin-top:2px;'><span>" + data["fngroup"].ToString().Last().ToString() + "</span><br/><span>(" + sumObject + ")</span><br/><input type='button' class='btnAction' typeval='3' id='" + data["fngroup"] + "' value='Detail' /></div>";
        //                    strHierarchy += "<ul>";
        //                    j = ++j;

        //                    foreach (DataRow dataLedger in dtledger.Tables[0].Select("fngroup='" + distinctValuesGroup.Rows[j]["fngroup"] + "' and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
        //                    {
        //                        object sumObjectA;

        //                        sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + distinctValuesGroup.Rows[j]["fngroup"] + " and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

        //                        strHierarchy += "<li title='" + dataLedger["fsledger"] + "' type='4'><div style='margin-top:2px;'><span>" + dataLedger["fsledger"] + "</span><br/><span>(" + sumObjectA + ")</span><br/><input type='button' class='btnAction' typeval='4' id='" + dataLedger["fsledger"] + "' value='Detail' /></div></li>";
        //                    }
        //                    strHierarchy += "</ul></li>";
        //                }
        //                strHierarchy += "</ul></li>";
        //            }
        //        }
        //        strHierarchy += "</ul></li></div></ul>";
        //    }
        //    else
        //    {
        //        strHierarchy += "<span><h5 style='margin-left:518px;margin-top:240px;'><strong>No Record Found.</strong></h5></span>";
        //    }
        //}
    }

}