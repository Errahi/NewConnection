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

public partial class CategoryWiseHighChart : System.Web.UI.Page
{
    public string strHierarchy = string.Empty;
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["OfficeType"] != null || Session["SerialCode"] != null)
            {
                con = dbConnection.GetConnection();
                if (Convert.ToInt32(Request.QueryString["SubDivision"]) != 0)
                {
                    if (Session["OfficeType"].ToString() == "2")
                    {
                        Session["CircleOffice"] = "1";
                    }
                    DataSet dsConnection = new DataSet();
                    if (Session["AreaType"].ToString().Equals("1"))
                    {
                        dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName,Name FROM UHDemo..TblDBConnection WHERE DataBaseID=" + Convert.ToInt32(Session["CircleOffice"]) + "");
                    }
                    else
                    {
                        dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName,Name FROM DHDemo..TblDBConnection WHERE DataBaseID=" + Convert.ToInt32(Session["CircleOffice"]) + "");
                    }
                    Session["ConnectionString"] = null;
                    Session["DataBase"] = null;
                    Session["Server"] = null;
                    if (dsConnection.Tables[0].Rows.Count > 0)
                    {
                        Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                        Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                        Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                    }
                    con = dbConnection.GetConnection();
                }

                BindMenuHierarchy();
            }
        }
    }

    public void BindMenuHierarchy()
    {
        // Start  MD Case
        if (Session["OfficeType"].ToString() == "2" && Request.QueryString["SubDivision"] == "0")
        {
            BindMenuHierarchyForMD();
        }
        if (Session["OfficeType"].ToString() == "2" && Request.QueryString["SubDivision"] != "0")
        {
            BindMenuHierarchyForSubDivision();
        }
        // End  MD Case
        // Start  Division Case
        else if ((Session["OfficeType"].ToString() == "4" || Session["OfficeType"].ToString() == "5") && Request.QueryString["SubDivision"] == "0")
        {
            BindMenuHierarchyForDivision();
        }
        else if ((Session["OfficeType"].ToString() == "4" || Session["OfficeType"].ToString() == "5") && Request.QueryString["SubDivision"] != "0")
        {
            BindMenuHierarchyForSubDivision();
        }
        // End  Division Case
        // Start  SubDivision Case
        else if (Session["OfficeType"].ToString() == "3" && Request.QueryString["SubDivision"] != "0")
        {
            BindMenuHierarchyForSubDivision();
        }
        // End  SubDivision Case
    }

    // Bind Menu Hierarchy For MD  [Category Wise]
    public void BindMenuHierarchyForMD()
    {
        try
        {
            DataSet DTExceptionDetail = new System.Data.DataSet();
            DataSet dtledger = new System.Data.DataSet();
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("BindMDMISCHartCategoryWise", con);     //BindMDMISCHart
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = con;
            cmd.CommandTimeout = 5000;
            cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["AreaType"]));
            //cmd.Parameters.Add("@cycle", Convert.ToInt32(Request.QueryString["Cycle"]));
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            adp.Fill(DTExceptionDetail);
            if (DTExceptionDetail.Tables.Count > 0)
            {
                if (DTExceptionDetail.Tables[0].Rows.Count > 0)
                {
                    strHierarchy = "<div style='margin-top:10px;'><label class='center'><h4><b>Consumer / New Connection / PDCO</b></h4></label></div><ul id='chart-source'><div id='chart-container'>";
                    DataView view = new DataView(DTExceptionDetail.Tables[0]);
                    DataTable distinctValues = view.ToTable(true, "OfficeType");                // Distinct Value Head Office
                    DataTable distinctValuesCircle = view.ToTable(true, "fsCircleName", "CircleCode");      // Distinct Values Circles

                    DataTable distinctValuesCategory = view.ToTable(true, "fsBCName", "CategoryCode", "CircleCode");                // Distinct Values Category

                    DataTable distinctValuesDivision = view.ToTable(true, "fsDivName", "fsCircleName", "CircleCode", "fanDivCode", "CategoryCode");     // Distinct Values Divisions
                    DataTable distinctValuesSubDivision = view.ToTable(true, "fssubdivNAME", "SubDivision", "cnt", "fanDivCode", "CircleCode", "CategoryCode");     // Distinct Value SubDivisions
                    distinctValuesDivision.DefaultView.Sort = "fanDivCode ASC";

                    //convert DataSet table to DataView  
                    DataView dv = distinctValuesDivision.DefaultView;

                    //apply the sort   
                    dv.Sort = "fanDivCode ASC";        // DESC

                    //save back into our dataset  
                    distinctValuesDivision = dv.ToTable();
                    object _sumSubDiv = null;
                    object _sumSubDivNewConn = null;
                    object _sumSubDivPDCO = null;
                    if (DTExceptionDetail.Tables[0].Rows.Count > 0)
                    {
                        _sumSubDiv = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fsSubDiv is not null");                   // Number of Consumer
                        _sumSubDivNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fsSubDiv is not null");  // New Connections
                        _sumSubDivPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fsSubDiv is not null");              // PDCO
                    }
                    strHierarchy += "<li class='special' title='" + distinctValues.Rows[0]["OfficeType"] + "' type='1'><em>" + distinctValues.Rows[0]["OfficeType"] + "</em><br/><span>(" + _sumSubDiv + " / " + _sumSubDivNewConn + " / " + _sumSubDivPDCO + ")</span><br/><input type='button' class='special btnAction' typeval='1' CatID='0' GroupID='0' SubDiv='0'  id='" + distinctValues.Rows[0]["OfficeType"] + "'  RoleType='1' value='Detail' /><ul>"; // Head Office
                    for (int i = 0; i < distinctValuesCircle.Rows.Count; i++)
                    {
                        int S = 0;
                        if (distinctValuesCircle.Rows[i]["fsCircleName"].ToString() != "")
                        {
                            // ************************************************************** Circle *****************************************************
                            object sumCatObjectD = null;
                            object sumCatNewConnection = null;
                            object sumCatPDCO = null;
                            sumCatObjectD = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsCircleName = '" + distinctValuesCircle.Rows[i]["fsCircleName"] + "'");
                            sumCatNewConnection = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", " fsCircleName = '" + distinctValuesCircle.Rows[i]["fsCircleName"] + "'");
                            sumCatPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", " fsCircleName = '" + distinctValuesCircle.Rows[i]["fsCircleName"] + "'");
                            strHierarchy += "<li title='" + distinctValuesCircle.Rows[i]["fsCircleName"] + "' type='2'><div style='margin-top:2px;'><span>" + distinctValuesCircle.Rows[i]["fsCircleName"] + "</span><br /><span>(" + sumCatObjectD + " / " + sumCatNewConnection + " / " + sumCatPDCO + ")</span><br/><input type='button' class='btnAction' typeval='2' CatID='0' GroupID='" + distinctValuesCircle.Rows[i]["CircleCode"] + "' SubDiv='0'  id='" + distinctValuesCircle.Rows[i]["fsCircleName"] + "'  RoleType='1' value='Detail' /></div>";    // Circle

                            strHierarchy += "<ul>";
                            S = ++S;
                            int j = i;
                            foreach (DataRow data in distinctValuesCategory.Select("CircleCode='" + distinctValuesCircle.Rows[i]["CircleCode"] + "'"))
                            {
                                // ************************************************************** Categories *****************************************************
                                object sumGroupObject = null;
                                object sumGroupNewConn = null;
                                object sumGroupPDCO = null;
                                sumGroupObject = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + data["CircleCode"] + "'");
                                sumGroupNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + data["CircleCode"] + "'");
                                sumGroupPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + data["CircleCode"] + "'");
                                strHierarchy += "<li title='" + data["fsBCName"] + "' type='3'><div style='margin-top:2px;'><span>" + data["fsBCName"].ToString() + "</span><br/><span>(" + sumGroupObject + " / " + sumGroupNewConn + " / " + sumGroupPDCO + ")</span><br/><input type='button' class='btnAction' CatID='0' GroupID='" + data["CircleCode"] + "' SubDiv='0' typeval='3' id='" + data["fsBCName"] + "' RoleType='1' value='Detail' /></div>";        // Categories
                                strHierarchy += "<ul>";
                                j = ++j;
                                int k = j;
                                foreach (DataRow dataDivision in distinctValuesDivision.Select("CategoryCode = '" + data["CategoryCode"] + "' and  CircleCode = '" + data["CircleCode"] + "'"))
                                {
                                    // ************************************************************** Divison *****************************************************
                                    object sumObjectA = null;
                                    object sumledgerNewConn = null;
                                    object sumledgerPDCO = null;

                                    sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + distinctValuesCircle.Rows[i]["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");
                                    sumledgerNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + distinctValuesCircle.Rows[i]["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");
                                    sumledgerPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "CategoryCode = " + data["CategoryCode"] + " and  CircleCode = '" + distinctValuesCircle.Rows[i]["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");

                                    strHierarchy += "<li title='" + dataDivision["fsDivName"] + "' type='4'><div style='margin-top:2px;'><span>" + dataDivision["fsDivName"] + "</span><br/><span>(" + sumObjectA + " / " + sumledgerNewConn + " / " + sumledgerPDCO + ")</span><br/><input type='button' class='btnAction' typeval='4' SubDiv='0' CatID='0' GroupID='0' id='" + dataDivision["fsDivName"] + "'  RoleType='1' value='Detail' /></div>";  // Division
                                    strHierarchy += "<ul>";
                                    k = ++k;
                                    foreach (DataRow dataSubDivision in distinctValuesSubDivision.Select("CategoryCode = '" + dataDivision["CategoryCode"] + "' and fandivCode='" + dataDivision["fandivCode"] + "' and  CircleCode = '" + dataDivision["CircleCode"] + "'"))
                                    {
                                        // ************************************************************** SubDivison *****************************************************
                                        object sumObjectSubA = null;
                                        object sumledgerSubNewConn = null;
                                        object sumledgerSubPDCO = null;

                                        sumObjectSubA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "SubDivision='" + dataSubDivision["SubDivision"] + "' and CategoryCode = " + dataDivision["CategoryCode"] + " and  CircleCode = '" + dataDivision["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");
                                        sumledgerSubNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "SubDivision='" + dataSubDivision["SubDivision"] + "' and CategoryCode = " + dataDivision["CategoryCode"] + " and  CircleCode = '" + dataDivision["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");
                                        sumledgerSubPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "SubDivision='" + dataSubDivision["SubDivision"] + "' and CategoryCode = " + dataDivision["CategoryCode"] + " and  CircleCode = '" + dataDivision["CircleCode"] + "' and  fanDivCode = '" + dataDivision["fanDivCode"] + "'");

                                        strHierarchy += "<li title='" + dataSubDivision["fssubdivNAME"] + "' type='4'><div style='margin-top:2px;'><span>" + dataSubDivision["fssubdivNAME"] + "</span><br/><span>(" + sumObjectSubA + " / " + sumledgerSubNewConn + " / " + sumledgerSubPDCO + ")</span><br/><input type='button' class='btnAction' typeval='4' SubDiv='0' CatID='0' GroupID='0' id='" + dataSubDivision["fssubdivNAME"] + "'  RoleType='1' value='Detail' /></div></li>";  // SubDivision
                                    }
                                    strHierarchy += "</ul></li>";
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
                    strHierarchy += "<span><h5 style='margin-left:518px;margin-top:240px;'><strong>No Record Found.</strong></h5></span>";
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

    // Bind Menu Hierarchy For Division [Category Wise]
    public void BindMenuHierarchyForDivision()
    {
        try
        {
            DataSet DTExceptionDetail = new System.Data.DataSet();
            DataSet dtledger = new System.Data.DataSet();
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("BindSEMISCHart", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = con;
            cmd.CommandTimeout = 5000;
            cmd.Parameters.AddWithValue("@DivCode", Convert.ToInt32(Session["DivisonOffice"].ToString()));
            //cmd.Parameters.Add("@cycle", Convert.ToInt32(Request.QueryString["Cycle"]));
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            adp.Fill(DTExceptionDetail);

            if (DTExceptionDetail.Tables.Count > 0)
            {
                if (DTExceptionDetail.Tables[0].Rows.Count > 0)
                {
                    strHierarchy = "<div style='margin-top:10px;'><label class='center'><h4><b>Consumer / New Connection / PDCO</b></h4></label></div><ul id='chart-source'><div id='chart-container'>";
                    DataView view = new DataView(DTExceptionDetail.Tables[0]);
                    DataTable distinctValues = view.ToTable(true, "fsCircleName");                                                          // Distrcit Name
                    //DataTable distinctValuesCategory = view.ToTable(true, "fsBCName", "CategoryCode", "SubDivision", "cnt");                // Category
                    DataTable distinctValuesCategory = view.ToTable(true, "fsBCName", "CategoryCode");                // Distinct Category

                    DataTable distinctValuesDivisions = view.ToTable(true, "fsDivName", "fanDivCode", "CategoryCode");                                      // DivisionName
                    DataTable distinctValuesSubDivisions = view.ToTable(true, "fssubdivNAME", "fsDivName", "fanDivCode", "SubDivision");    // SubDivision

                    distinctValuesSubDivisions.DefaultView.Sort = "fssubdivNAME DESC";

                    //convert DataSet table to DataView  
                    DataView dv = distinctValuesSubDivisions.DefaultView;

                    //apply the sort   
                    dv.Sort = "fssubdivNAME ASC";        // DESC

                    //save back into our dataset  
                    distinctValuesSubDivisions = dv.ToTable();

                    // ************************************************************** District *****************************************************
                    object _sumSubDiv = null;
                    object _sumSubDivNewConn = null;
                    object _sumSubDivPDCO = null;
                    for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
                    {
                        _sumSubDiv = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fsCircleName is not null");                   // Number of Consumer
                        _sumSubDivNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fsCircleName is not null");  // New Connections
                        _sumSubDivPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fsCircleName is not null");              // PDCO

                    }
                    strHierarchy += "<li class='special' title='" + distinctValues.Rows[0]["fsCircleName"] + "' type='1'><em>" + distinctValues.Rows[0]["fsCircleName"] + "</em><br/><span>(" + _sumSubDiv + " / " + _sumSubDivNewConn + " / " + _sumSubDivPDCO + ")</span><br/><input type='button' class='special btnAction' typeval='1' CatID='0' GroupID='0' SubDiv='0'  id='" + distinctValues.Rows[0]["fsCircleName"] + "'  RoleType='2' value='Detail' /><ul>"; // District
                    for (int i = 0; i < distinctValuesCategory.Rows.Count; i++)
                    {
                        int S = 0;

                        if (distinctValuesCategory.Rows[i]["fsBCName"].ToString() != "")
                        {
                            // ************************************************************** Category *****************************************************
                            object sumCatObjectD = null;
                            object sumCatNewConnection = null;
                            object sumCatPDCO = null;

                            sumCatObjectD = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " CategoryCode = '" + distinctValuesCategory.Rows[i]["CategoryCode"] + "'");
                            sumCatNewConnection = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", " CategoryCode = '" + distinctValuesCategory.Rows[i]["CategoryCode"] + "'");
                            sumCatPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", " CategoryCode = '" + distinctValuesCategory.Rows[i]["CategoryCode"] + "'");

                            strHierarchy += "<li title='" + distinctValuesCategory.Rows[i]["fsBCName"] + "' type='2'><div style='margin-top:2px;'><span>" + distinctValuesCategory.Rows[i]["fsBCName"] + "</span><br /><span>(" + sumCatObjectD + " / " + sumCatNewConnection + " / " + sumCatPDCO + ")</span><br/><input type='button' class='btnAction' typeval='2' CatID='0' GroupID='0' SubDiv='0'  id='" + distinctValuesCategory.Rows[i]["fsBCName"] + "'  RoleType='2' value='Detail' /></div>";    // Category
                            strHierarchy += "<ul>";
                            S = ++S;
                            foreach (DataRow data in distinctValuesDivisions.Select("CategoryCode='" + distinctValuesCategory.Rows[i]["CategoryCode"] + "'"))
                            {
                                //    // ************************************************************** Division *****************************************************
                                object sumGroupObject = null;
                                object sumGroupNewConn = null;
                                object sumGroupPDCO = null;

                                sumGroupObject = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fanDivCode = " + data["fanDivCode"] + " and  CategoryCode = '" + data["CategoryCode"] + "'");
                                sumGroupNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fanDivCode = " + data["fanDivCode"] + " and  CategoryCode = '" + data["CategoryCode"] + "'");
                                sumGroupPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fanDivCode = " + data["fanDivCode"] + " and  CategoryCode = '" + data["CategoryCode"] + "'");

                                strHierarchy += "<li title='" + data["fsDivName"] + "' type='3'><div style='margin-top:2px;'><span>" + data["fsDivName"].ToString() + "</span><br/><span>(" + sumGroupObject + " / " + sumGroupNewConn + " / " + sumGroupPDCO + ")</span><br/><input type='button' class='btnAction'  CatID='" + data["CategoryCode"] + "' GroupID='0' SubDiv='0' typeval='3' id='" + data["fsDivName"].ToString() + "' RoleType='2' value='Detail' /></div>";        // Division
                                strHierarchy += "<ul>";
                                //j = ++j;


                                foreach (DataRow dataSubDivision in distinctValuesSubDivisions.Select("fanDivCode='" + data["fanDivCode"] + "'"))
                                {
                                    // ************************************************************** Category *****************************************************

                                    object sumObjectA = null;
                                    object sumledgerNewConn = null;
                                    object sumledgerPDCO = null;

                                    sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "CategoryCode = " + data["CategoryCode"] + " and fsDivName = '" + data["fsDivName"] + "' and SubDivision='" + dataSubDivision["SubDivision"] + "'");
                                    sumledgerNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "CategoryCode = " + data["CategoryCode"] + " and fsDivName = '" + data["fsDivName"] + "' and SubDivision='" + dataSubDivision["SubDivision"] + "'");
                                    sumledgerPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "CategoryCode = " + data["CategoryCode"] + " and fsDivName = '" + data["fsDivName"] + "' and SubDivision='" + dataSubDivision["SubDivision"] + "'");

                                    strHierarchy += "<li title='" + dataSubDivision["fssubdivNAME"] + "' type='4'><div style='margin-top:2px;'><span>" + dataSubDivision["fssubdivNAME"] + "</span><br/><span>(" + sumObjectA + " / " + sumledgerNewConn + " / " + sumledgerPDCO + ")</span><br/><input type='button' class='btnAction' typeval='4' SubDiv='" + dataSubDivision["SubDivision"] + "' CatID='" + data["CategoryCode"] + "' GroupID='0' id='" + dataSubDivision["fssubdivNAME"] + "'  RoleType='2' value='Detail' /></div></li>";  // SubDivision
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
                    strHierarchy += "<span><h5 style='margin-left:518px;margin-top:240px;'><strong>No Record Found.</strong></h5></span>";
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

    // Bind Menu Hierarchy For SubDivision  [Category Wise]
    public void BindMenuHierarchyForSubDivision()
    {
        try
        {
            // SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
            DataSet DTExceptionDetail = new System.Data.DataSet();
            DataSet dtledger = new System.Data.DataSet();
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            //SqlParameter[] Params = 
            //    { 

            //        new SqlParameter("@subdiv",Convert.ToInt32(Request.QueryString["SubDivision"])),
            //        new SqlParameter("@cycle",Convert.ToInt32(Request.QueryString["Cycle"]))

            //    };

            //SqlParameter[] ParamsLedger = 
            //    { 
            //        new SqlParameter("@SubDivCode",Convert.ToInt32(Request.QueryString["SubDivision"]))
            //    };

            System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("MISSubDIVSUMMaryNew", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = con;
            cmd.CommandTimeout = 5000;
            cmd.Parameters.AddWithValue("@subdiv", Convert.ToInt32(Request.QueryString["SubDivision"]));
            //cmd.Parameters.Add("@cycle", Convert.ToInt32(Request.QueryString["Cycle"]));
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            adp.Fill(DTExceptionDetail);

            //System.Data.SqlClient.SqlCommand cmdledger = new System.Data.SqlClient.SqlCommand("GetDistLedger", con);
            //cmdledger.CommandType = System.Data.CommandType.StoredProcedure;
            //cmdledger.Connection = con;
            //cmdledger.CommandTimeout = 5000;
            //cmdledger.Parameters.AddWithValue("@SubDivCode", Convert.ToInt32(Request.QueryString["SubDivision"]));
            //SqlDataAdapter adpledger = new SqlDataAdapter(cmdledger);
            //adpledger.Fill(dtledger);


            //DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "spSubDIVSUMMary", Params);
            //DataSet dtledger = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDistLedger", ParamsLedger);

            if (DTExceptionDetail.Tables.Count > 0)
            {
                if (DTExceptionDetail.Tables[0].Rows.Count > 0)
                {
                    strHierarchy = "<div style='margin-top:10px;'><label class='center'><h4><b>Consumer / New Connection / PDCO</b></h4></label></div><ul id='chart-source'><div id='chart-container'>";
                    DataView view = new DataView(DTExceptionDetail.Tables[0]);
                    DataTable distinctValues = view.ToTable(true, "fssubdivNAME");                              // SubDivision
                    DataTable distinctValuesCat = view.ToTable(true, "fsBCName", "fnCategory");                 // Category
                    DataTable distinctValuesGroup = view.ToTable(true, "fngroup", "fsBCName", "fnCategory");    // Group
                    DataTable distinctValuesfsledger = view.ToTable(true, "fsledger", "fngroup", "cnt");        // Ledger
                    distinctValuesGroup.DefaultView.Sort = "fngroup DESC";

                    //convert DataSet table to DataView  
                    DataView dv = distinctValuesGroup.DefaultView;

                    //apply the sort   
                    dv.Sort = "fngroup ASC";        // DESC

                    //save back into our dataset  
                    distinctValuesGroup = dv.ToTable();
                    // ************************************************************** SubDivision *****************************************************
                    object _sumSubDiv = null;
                    object _sumSubDivNewConn = null;
                    object _sumSubDivPDCO = null;
                    for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
                    {
                        _sumSubDiv = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fsSubDiv is not null");
                        _sumSubDivNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fsSubDiv is not null");
                        _sumSubDivPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fsSubDiv is not null");

                    }
                    strHierarchy += "<li class='special' title='" + distinctValues.Rows[0]["fssubdivNAME"] + "' type='1'><em>" + distinctValues.Rows[0]["fssubdivNAME"] + "</em><br/><span>(" + _sumSubDiv + " / " + _sumSubDivNewConn + " / " + _sumSubDivPDCO + ")</span><br/><input type='button' class='special btnAction' typeval='1' CatID='0' GroupID='0' SubDiv='" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "'  id='" + distinctValues.Rows[0]["fssubdivNAME"] + "' RoleType='3' value='Detail' /><ul>"; // SubDivision
                    for (int i = 0; i < distinctValuesCat.Rows.Count; i++)
                    {
                        // ************************************************************** Category *****************************************************
                        int S = 0;

                        if (distinctValuesCat.Rows[i]["fsBCName"].ToString() != "")
                        {
                            object sumCatObjectD = null;
                            object sumCatNewConnection = null;
                            object sumCatPDCO = null;

                            sumCatObjectD = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", " fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                            sumCatNewConnection = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", " fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                            sumCatPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", " fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                            strHierarchy += "<li title='" + distinctValuesCat.Rows[i]["fsBCName"] + "' type='2'><div style='margin-top:2px;'><span>" + distinctValuesCat.Rows[i]["fsBCName"] + "</span><br /><span>(" + sumCatObjectD + " / " + sumCatNewConnection + " / " + sumCatPDCO + ")</span><br/><input type='button' class='btnAction' CatID='" + distinctValuesCat.Rows[i]["fNCategory"] + "' GroupID='0' typeval='2' SubDiv='" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "'  id='" + distinctValuesCat.Rows[i]["fsBCName"] + "' RoleType='3' value='Detail' /></div>";    // Category
                            strHierarchy += "<ul>";
                            S = ++S;
                            int j = 0;
                            foreach (DataRow data in distinctValuesGroup.Select("fsBCName='" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
                            {
                                // ************************************************************** Group *****************************************************
                                object sumGroupObject = null;
                                object sumGroupNewConn = null;
                                object sumGroupPDCO = null;

                                sumGroupObject = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                                sumGroupNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                                sumGroupPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                                strHierarchy += "<li title='" + data["fngroup"] + "' type='3'><div style='margin-top:2px;'><span>" + data["fngroup"].ToString().Last().ToString() + "</span><br/><span>(" + sumGroupObject + " / " + sumGroupNewConn + " / " + sumGroupPDCO + ")</span><br/><input type='button' class='btnAction' CatID='" + distinctValuesCat.Rows[i]["fNCategory"] + "' SubDiv='" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "' GroupID='" + data["fngroup"] + "' typeval='3' id='" + data["fngroup"] + "' RoleType='3' value='Detail' /></div>";        // Group
                                strHierarchy += "<ul>";
                                j = ++j;


                                foreach (DataRow dataLedger in DTExceptionDetail.Tables[0].Select("fngroup='" + distinctValuesGroup.Rows[j]["fngroup"] + "' and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "'"))
                                {
                                    // ************************************************************** Ledger *****************************************************
                                    object sumObjectA = null;
                                    object sumledgerNewConn = null;
                                    object sumledgerPDCO = null;
                                    //sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + data["fngroup"] + " and  fsBCName = '" + data["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                                    sumObjectA = DTExceptionDetail.Tables[0].Compute("Sum(cnt)", "fngroup = " + distinctValuesGroup.Rows[j]["fngroup"] + " and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                                    sumledgerNewConn = DTExceptionDetail.Tables[0].Compute("Sum(newconnection)", "fngroup = " + distinctValuesGroup.Rows[j]["fngroup"] + " and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");
                                    sumledgerPDCO = DTExceptionDetail.Tables[0].Compute("Sum(PDCO)", "fngroup = " + distinctValuesGroup.Rows[j]["fngroup"] + " and  fsBCName = '" + distinctValuesCat.Rows[i]["fsBCName"] + "' and fsLedger='" + dataLedger["fsLedger"] + "' and fsSubDiv=" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "");

                                    strHierarchy += "<li title='" + dataLedger["fsledger"] + "' type='4'><div style='margin-top:2px;'><span>" + dataLedger["fsledger"] + "</span><br/><span>(" + sumObjectA + " / " + sumledgerNewConn + " / " + sumledgerPDCO + ")</span><br/><input type='button' class='btnAction' typeval='4' SubDiv='" + Convert.ToInt32(Request.QueryString["SubDivision"]) + "' CatID='" + distinctValuesCat.Rows[i]["fnCategory"] + "' GroupID='" + data["fngroup"] + "' id='" + dataLedger["fsledger"] + "' RoleType='3' value='Detail' /></div></li>";  // Ledger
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
                    strHierarchy += "<span><h5 style='margin-left:518px;margin-top:240px;'><strong>No Record Found.</strong></h5></span>";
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