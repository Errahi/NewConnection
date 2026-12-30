using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI.WebControls;

public partial class PublicViewV2 : System.Web.UI.Page
{
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ApplicationName = "UTTAR";
            Logo = "<img alt='' style='height: 50px; width: 50px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            Session["DataBaseID"] = 1;
            Session["AreaType"] = 1;

            //  BindGridView();
        }
    }


    private void BindGridView()
    {
        string connString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connString))
        {
            using (SqlCommand cmd = new SqlCommand("GetApplicationDetailsData", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@ApplicationNumber", txtSearch.Text);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvShowData.Visible = true;
                    gvShowData.DataSource = dt;
                    gvShowData.DataBind();
                }
            }
        }
    }
    //private DataTable FormatDataTable(DataTable dt)
    //{
    //    DataTable formattedTable = new DataTable();
    //    formattedTable.Columns.Add("SrNo");
    //    formattedTable.Columns.Add("ApplicationNumber");
    //    formattedTable.Columns.Add("ApplyDate");
    //    formattedTable.Columns.Add("FeeDetail");
    //    formattedTable.Columns.Add("TotalFeeCharged");

    //    string prevAppNumber = "";
    //    decimal totalFeeCharged = 0;
    //    int srNo = 1;

    //    foreach (DataRow row in dt.Rows)
    //    {
    //        string appNumber = row["ApplicationNumber"].ToString();
    //        if (appNumber != prevAppNumber)
    //        {
    //            if (!string.IsNullOrEmpty(prevAppNumber))
    //            {
    //                DataRow totalRow = formattedTable.NewRow();
    //                totalRow["SrNo"] = srNo++;
    //                totalRow["ApplicationNumber"] = prevAppNumber;
    //                totalRow["TotalFeeCharged"] = totalFeeCharged;
    //                formattedTable.Rows.Add(totalRow);
    //                totalFeeCharged = 0;
    //            }
    //            prevAppNumber = appNumber;
    //        }

    //        DataRow newRow = formattedTable.NewRow();
    //        newRow["SrNo"] = "";
    //        newRow["ApplicationNumber"] = appNumber;
    //        newRow["ApplyDate"] = row["ApplyDate"];
    //        newRow["FeeDetail"] = row["PaymentType"] + " - " + row["Amount"];
    //        totalFeeCharged += Convert.ToDecimal(row["Amount"]);
    //        formattedTable.Rows.Add(newRow);
    //    }

    //    if (!string.IsNullOrEmpty(prevAppNumber))
    //    {
    //        DataRow totalRow = formattedTable.NewRow();
    //        totalRow["SrNo"] = srNo++;
    //        totalRow["ApplicationNumber"] = prevAppNumber;
    //        totalRow["TotalFeeCharged"] = totalFeeCharged;
    //        formattedTable.Rows.Add(totalRow);
    //    }

    //    return formattedTable;
    //}


    //private DataTable FormatDataTable(DataTable dt)
    //{
    //    DataTable formattedTable = new DataTable();
    //    formattedTable.Columns.Add("SrNo");
    //    formattedTable.Columns.Add("ApplicationNumber");
    //    formattedTable.Columns.Add("ApplyDate");
    //   // formattedTable.Columns.Add("FeeDetail");
    //   // formattedTable.Columns.Add("TotalFeeCharged");

    //    string prevAppNumber = "";
    //    decimal totalFeeCharged = 0;
    //    int srNo = 1;
    //    int rowIndex = 0;

    //    foreach (DataRow row in dt.Rows)
    //    {
    //        string appNumber = row["ApplicationNumber"].ToString();
    //        if (appNumber != prevAppNumber)
    //        {
    //            if (!string.IsNullOrEmpty(prevAppNumber))
    //            {
    //                DataRow totalRow = formattedTable.NewRow();
    //                totalRow["SrNo"] = srNo++;
    //                totalRow["ApplicationNumber"] = prevAppNumber;
    //               // totalRow["TotalFeeCharged"] = totalFeeCharged;
    //               // totalRow["FeeDetail"] = "";
    //                totalRow["ApplyDate"] = "";
    //                formattedTable.Rows.Add(totalRow);
    //                totalFeeCharged = 0;
    //                rowIndex++;
    //            }
    //            prevAppNumber = appNumber;
    //        }

    //        DataRow newRow = formattedTable.NewRow();
    //        newRow["SrNo"] = rowIndex == 0 ? srNo.ToString() : "";
    //        newRow["ApplicationNumber"] = rowIndex == 0 ? appNumber : "";
    //        newRow["ApplyDate"] = rowIndex == 0 ? row["ApplyDate"] : "";
    //        //newRow["FeeDetail"] = row["PaymentType"] + " - " + row["Amount"];
    //       // totalFeeCharged += Convert.ToDecimal(row["Amount"]);
    //        formattedTable.Rows.Add(newRow);
    //        rowIndex++;
    //    }

    //    if (!string.IsNullOrEmpty(prevAppNumber))
    //    {
    //        DataRow totalRow = formattedTable.NewRow();
    //        totalRow["SrNo"] = srNo++;
    //        totalRow["ApplicationNumber"] = prevAppNumber;
    //       // totalRow["TotalFeeCharged"] = totalFeeCharged;
    //        //totalRow["FeeDetail"] = "";
    //        totalRow["ApplyDate"] = "";
    //        formattedTable.Rows.Add(totalRow);
    //    }

    //    return formattedTable;
    //}

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindCircle()
    {
        System.Text.StringBuilder circle = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }

            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }



           // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  {
                                             new SqlParameter("@Type",13) ,
                                             //new SqlParameter("@CircleType",HttpContext.Current.Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@CircleType",2) ,
                                             new SqlParameter("@UserCode",100)
                                         };
             DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params).Tables[0];
            //DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCricleDetail", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                circle.Append("{district:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    circle.Append("{");
                    circle.Append("\"id\":\"" + dt.Rows[i]["CircleOffice"].ToString() + "\",");
                    circle.Append("\"name\":\"" + dt.Rows[i]["fsCircleName"].ToString() + "\",");
                    circle.Append("},");
                }
                circle.Remove(circle.Length - 1, 1);
                circle.Append("]}");
            }
            else
            {
                circle.Append("{district:[]}");
            }

        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {

        }
        return circle.ToString();
    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindDivision(Int32 circleCode)
    {
        System.Text.StringBuilder division = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            //if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    con = new SqlConnection(Databasename);
            //}
            //else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    con = new SqlConnection(Databasename);
            //}



            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlParameter[] Params =  {

                                             new SqlParameter("@CircleId",circleCode)
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleID", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                division.Append("{division:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    division.Append("{");
                    division.Append("\"id\":\"" + dt.Rows[i]["DivisonOffice"].ToString() + "\",");
                    division.Append("\"name\":\"" + dt.Rows[i]["fsDivName"].ToString() + "\",");
                    division.Append("},");
                }
                division.Remove(division.Length - 1, 1);
                division.Append("]}");
            }
            else
            {
                division.Append("{division:[]}");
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
        return division.ToString();
    }
    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindSubDivision(Int32 divCode)
    {
        System.Text.StringBuilder division = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            //if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    con = new SqlConnection(Databasename);
            //}
            //else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    con = new SqlConnection(Databasename);
            //}



            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlParameter[] Params =  {

                                             new SqlParameter("@DivisionId",divCode)
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByDivisionID", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                division.Append("{subdivision:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    division.Append("{");
                    division.Append("\"id\":\"" + dt.Rows[i]["SubDivisionOffice"].ToString() + "\",");
                    division.Append("\"name\":\"" + dt.Rows[i]["fsSubDivName"].ToString() + "\",");
                    division.Append("},");
                }
                division.Remove(division.Length - 1, 1);
                division.Append("]}");
            }
            else
            {

                division.Append("{subdivision:[]}");
            }

        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
            LogWriter lw = new LogWriter(ex.Message);
        }
        finally
        {

        }
        return division.ToString();
    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string bindDate(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, int newconnectionType, string fromdate, string todate)
    {
        System.Text.StringBuilder data = new System.Text.StringBuilder();
        System.Text.StringBuilder data1 = new System.Text.StringBuilder();
        // DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection();
        SqlCommand cmd = new SqlCommand();
        try
        {
            //if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    con = new SqlConnection(Databasename);
            //}
            //else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    con = new SqlConnection(Databasename);
            //}

            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

            string InitialDate = DateTime.ParseExact(fromdate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            string finaldate = DateTime.ParseExact(todate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

            cmd = new SqlCommand("getConnectionDetailPublicView_BackUp", con);

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@CircleCode", SqlDbType.Int).Value = CircleCode;
            cmd.Parameters.Add("@DivCode", SqlDbType.Int).Value = DivCode;
            cmd.Parameters.Add("@SubDivCode", SqlDbType.Int).Value = SubDivCode;
            cmd.Parameters.Add("@newconnectionType", SqlDbType.Int).Value = newconnectionType;
            cmd.Parameters.Add("@fromdate", SqlDbType.VarChar).Value = InitialDate;
            cmd.Parameters.Add("@todate", SqlDbType.VarChar).Value = finaldate;
            cmd.CommandTimeout = 180;

            cmd.ExecuteNonQuery();

            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adp.Fill(dt);



            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                data.Append("{data:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    data.Append("{");
                    data.Append("\"Category\":\"" + dt.Rows[i]["Category"].ToString() + "\",");
                    data.Append("\"CategoryCode\":\"" + dt.Rows[i]["CategoryCode"].ToString() + "\",");
                    data.Append("\"PreviousPending\":\"" + dt.Rows[i]["pendingdec2017"].ToString() + "\",");
                    data.Append("\"TotalConnection\":\"" + dt.Rows[i]["TotalConnection"].ToString() + "\",");
                    data.Append("\"ApprovedConnection\":\"" + dt.Rows[i]["ApprovedConnection"].ToString() + "\",");
                    data.Append("\"RejectedConnection\":\"" + dt.Rows[i]["RejectedConnection"].ToString() + "\",");
                    data.Append("\"OnTimeApproved\":\"" + dt.Rows[i]["OnTimeApproved"].ToString() + "\",");
                    data.Append("\"Aftertimeapproved\":\"" + dt.Rows[i]["Aftertimeapproved"].ToString() + "\",");
                    data.Append("\"PendingConnection\":\"" + dt.Rows[i]["PendingConnection"].ToString() + "\",");
                    data.Append("\"InTimePending\":\"" + dt.Rows[i]["InTimePending"].ToString() + "\",");
                    data.Append("\"AfterTimePending\":\"" + dt.Rows[i]["AfterTimePending"].ToString() + "\",");
                    data.Append("},");
                }
                data.Remove(data.Length - 1, 1);
                data.Append("]}");
            }
            else
            {
                data.Append("{data:[]}");
            }



        }

        catch (Exception ex)
        {
            dbConnection.Dispose(con);
            LogWriter lw = new LogWriter(ex.Message + "_PublicView");
        }


        finally
        {

        }
        return data.ToString();

    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string bindAbstractData(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, int newconnectionType,string TypeOfConnection, string Category, string fromdate, string todate)
    {
        System.Text.StringBuilder data = new System.Text.StringBuilder();
        DataTable dt = new DataTable();
        DataTable dt1 = new DataTable();
        try
        {
            string InitialDate = DateTime.ParseExact(fromdate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            string finaldate = DateTime.ParseExact(todate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand("bindAbstractData_PublicViewV3", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@DivCode", DivCode);
                    cmd.Parameters.AddWithValue("@CircleCode", CircleCode);
                    cmd.Parameters.AddWithValue("@SubDivCode", SubDivCode);
                    cmd.Parameters.AddWithValue("@newconnectionType", newconnectionType);
                    cmd.Parameters.AddWithValue("@TypeOfConnection", TypeOfConnection);
                    cmd.Parameters.AddWithValue("@Category", Category);
                    cmd.Parameters.AddWithValue("@FromDate", InitialDate);
                    cmd.Parameters.AddWithValue("@todate", finaldate);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);

                }

                using (SqlCommand cmd1 = new SqlCommand("bindAvgTotalFee_PublicViewV3", conn))
                {
                    cmd1.CommandType = CommandType.StoredProcedure;
                    cmd1.Parameters.AddWithValue("@DivCode", DivCode);
                    cmd1.Parameters.AddWithValue("@CircleCode", CircleCode);
                    cmd1.Parameters.AddWithValue("@SubDivCode", SubDivCode);
                    cmd1.Parameters.AddWithValue("@newconnectionType", newconnectionType);
                    cmd1.Parameters.AddWithValue("@TypeOfConnection", TypeOfConnection);
                    cmd1.Parameters.AddWithValue("@Category", Category);
                    cmd1.Parameters.AddWithValue("@FromDate", InitialDate);
                    cmd1.Parameters.AddWithValue("@todate", finaldate);

                    SqlDataAdapter da1 = new SqlDataAdapter(cmd1);
                    da1.Fill(dt1);

                }
            }

        }

        catch (Exception ex)
        {
            throw new Exception("An error occurred while fetching data.", ex);
            LogWriter lw = new LogWriter(ex.Message + "_PublicView");
        }


        finally
        {

        }
        var result = new
        {



            // Example value
            TimeLimit = dt.Rows[0]["TimeLimit"].ToString() == "0" ? "" : dt.Rows[0]["TimeLimit"].ToString(),
            TotalConnection = dt.Rows[0]["TotalConnection"].ToString(),
            ApprovedConnection = dt.Rows[0]["ApprovedConnection"],
            AvgTimeTaken = dt.Rows[0]["AvgTimeTaken"],
            MedianTimeTaken = dt.Rows[0]["MedianTimeTaken"],
            MinTimeTaken = dt.Rows[0]["MinTimeTaken"],
            MaxTimeTaken = dt.Rows[0]["MaxTimeTaken"],
            AvgOfTotalFee = dt1.Rows[0]["AvgOfTotalFee"]
        };

        //return JsonConvert.SerializeObject(dt);
        return new JavaScriptSerializer().Serialize(result);

    }


    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string bindDatawithtype(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, string Category, string fromdate, string todate, int Type, int categorytype)
    {
        System.Text.StringBuilder data = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            //if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    con = new SqlConnection(Databasename);
            //}
            //else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            //{
            //    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    con = new SqlConnection(Databasename);
            //}

            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlParameter[] Params =  {

                                             new SqlParameter("@CircleCode",CircleCode),
                                             new SqlParameter("@DivCode",DivCode),
                                             new SqlParameter("@SubDivCode",SubDivCode),
                                             new SqlParameter("@Category",Category),
                                             new SqlParameter("@fromdate",fromdate),
                                             new SqlParameter("@todate",todate),
                                             new SqlParameter("@Type",Type),
                                              new SqlParameter("@ConnectionType",categorytype)
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "getConnectionDetailByCategory", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                data.Append("{data:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    data.Append("{");
                    data.Append("\"ApplicationNumber\":\"" + dt.Rows[i]["ApplicationNumber"].ToString() + "\",");
                    data.Append("\"Name\":\"" + dt.Rows[i]["Name"].ToString() + "\",");
                    data.Append("\"PhoneNumberPermanent\":\"" + dt.Rows[i]["PhoneNumberPermanent"].ToString() + "\",");
                    data.Append("\"CategoryConnection\":\"" + dt.Rows[i]["CategoryConnection"].ToString() + "\",");
                    data.Append("\"ConnectedLoad\":\"" + dt.Rows[i]["ConnectedLoad"].ToString() + "\",");
                    data.Append("\"ApplyDate\":\"" + dt.Rows[i]["ApplyDate"].ToString() + "\",");
                    data.Append("\"DateOfConnectionRelease\":\"" + dt.Rows[i]["DateOfConnectionRelease"].ToString() + "\",");
                    data.Append("\"Status\":\"" + dt.Rows[i]["Status"].ToString() + "\",");
                    data.Append("\"Pending\":\"" + dt.Rows[i]["pending"].ToString() + "\",");
                    data.Append("},");
                }
                data.Remove(data.Length - 1, 1);
                data.Append("]}");
            }
            else
            {
                data.Append("{data:[]}");
            }

        }

        catch (Exception ex)
        {
            dbConnection.Dispose(con);
            LogWriter lw = new LogWriter(ex.Message + "_PublicView");
        }

        finally
        {

        }
        return data.ToString();

    }

      [WebMethod(true)]
   [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
   public static string BindTotalApprovedApplicationData(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, string Category, string newconnectionType,string TypeOfConnection, string fromdate, string todate)
   {
       System.Text.StringBuilder data = new System.Text.StringBuilder();
       SqlConnection con = new SqlConnection();
       try
       {
           //if (HttpContext.Current.Session["AreaType"].ToString() == "1")
           //{
           //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
           //    con = new SqlConnection(Databasename);
           //}
           //else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
           //{
           //    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
           //    con = new SqlConnection(Databasename);
           //}

           con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

           string InitialDate = DateTime.ParseExact(fromdate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
           string finaldate = DateTime.ParseExact(todate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

           if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
               con.Open();
           SqlParameter[] Params =  {
                                            //new SqlParameter("@ReleasedType",ReleasedType),
                                            new SqlParameter("@CircleCode",CircleCode),
                                            new SqlParameter("@DivCode",DivCode),
                                            new SqlParameter("@SubDivCode",SubDivCode),
                                            new SqlParameter("@Category",Category),
                                            new SqlParameter("@TypeOfConnection",TypeOfConnection),
                                            new SqlParameter("@fromdate",InitialDate),
                                            new SqlParameter("@todate",finaldate),
                                            new SqlParameter("@Type",newconnectionType)
                                        };
            //changed to add TypeOfConnection
            //DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetConnectionApprovedData", Params).Tables[0];
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetConnectionApprovedDataV2", Params).Tables[0];
           dbConnection.Dispose(con);
           if (dt.Rows.Count > 0)
           {
               //data.Append("{data:[");
               //for (int i = 0; i < dt.Rows.Count; i++)
               //{
               //    //InitialPaymentOnline + DNPaymentOnline + OtherPaymentOnline + InitialPaymentOffline + DNPaymentOffline + OtherPaymentOffline
               //    decimal TotalAmount =
               //                    Convert.ToDecimal(dt.Rows[i]["InitialPaymentOnline"]) +
               //                    Convert.ToDecimal(dt.Rows[i]["DNPaymentOnline"]) +
               //                    Convert.ToDecimal(dt.Rows[i]["OtherPaymentOnline"]) +
               //                    Convert.ToDecimal(dt.Rows[i]["InitialPaymentOffline"]) +
               //                    Convert.ToDecimal(dt.Rows[i]["DNPaymentOffline"]) +
               //                    Convert.ToDecimal(dt.Rows[i]["OtherPaymentOffline"]);
               //    data.Append("{");
               //    data.Append("\"ApplicationNumber\":\"" + dt.Rows[i]["ApplicationNumber"].ToString() + "\",");
               //    data.Append("\"Name\":\"" + dt.Rows[i]["Name"].ToString() + "\",");
               //    data.Append("\"CategoryConnection\":\"" + dt.Rows[i]["CategoryConnection"].ToString() + "\",");
               //    data.Append("\"ApplyDate\":\"" + dt.Rows[i]["ApplyDate"].ToString() + "\",");
               //    data.Append("\"ReleasedDate\":\"" + dt.Rows[i]["ReleasedDate"].ToString() + "\",");
               //    data.Append("\"TimeTaken\":\"" + dt.Rows[i]["TimeTaken"].ToString() + "\",");
               //    data.Append("\"ConnectedLoad\":\"" + dt.Rows[i]["ConnectedLoad"].ToString() + "\",");
               //    data.Append("\"HEPC_CAFPin\":\"" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "\",");
               //    data.Append("\"TotalAmount\":\"" + TotalAmount.ToString() + "\"");
               //    data.Append("},");
               //}
               //data.Remove(data.Length - 1, 1);
               //data.Append("]}");


               data.Append("{\"data\":[");

               for (int i = 0; i < dt.Rows.Count; i++)
               {
                   // Retrieve payment values and convert to decimal
                   decimal initialPaymentOnline = Convert.ToDecimal(dt.Rows[i]["InitialPaymentOnline"]);
                   decimal dnPaymentOnline = Convert.ToDecimal(dt.Rows[i]["DNPaymentOnline"]);
                   decimal otherPaymentOnline = Convert.ToDecimal(dt.Rows[i]["OtherPaymentOnline"]);
                   decimal initialPaymentOffline = Convert.ToDecimal(dt.Rows[i]["InitialPaymentOffline"]);
                   decimal dnPaymentOffline = Convert.ToDecimal(dt.Rows[i]["DNPaymentOffline"]);
                   decimal otherPaymentOffline = Convert.ToDecimal(dt.Rows[i]["OtherPaymentOffline"]);
                   decimal TotalAmount =
                                    Convert.ToDecimal(dt.Rows[i]["InitialPaymentOnline"]) +
                                    Convert.ToDecimal(dt.Rows[i]["DNPaymentOnline"]) +
                                    Convert.ToDecimal(dt.Rows[i]["OtherPaymentOnline"]) +
                                    Convert.ToDecimal(dt.Rows[i]["InitialPaymentOffline"]) +
                                    Convert.ToDecimal(dt.Rows[i]["DNPaymentOffline"]) +
                                    Convert.ToDecimal(dt.Rows[i]["OtherPaymentOffline"]);

                   // Initialize JSON object for this row
                   System.Text.StringBuilder rowJson = new System.Text.StringBuilder();
                   rowJson.Append("{");
                   rowJson.Append("\"ApplicationNumber\":\"" + dt.Rows[i]["ApplicationNumber"].ToString() + "\",");
                   rowJson.Append("\"Name\":\"" + dt.Rows[i]["Name"].ToString() + "\",");
                   rowJson.Append("\"CategoryConnection\":\"" + dt.Rows[i]["CategoryConnection"].ToString() + "\",");
                   rowJson.Append("\"ApplyDate\":\"" + dt.Rows[i]["ApplyDate"].ToString() + "\",");
                   rowJson.Append("\"ReleasedDate\":\"" + dt.Rows[i]["ReleasedDate"].ToString() + "\",");
                   rowJson.Append("\"TimeTaken\":\"" + dt.Rows[i]["TimeTaken"].ToString() + "\",");
                   rowJson.Append("\"ConnectedLoad\":\"" + dt.Rows[i]["ConnectedLoad"].ToString() + "\",");
                   rowJson.Append("\"HEPC_CAFPin\":\"" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "\",");
                   rowJson.Append("\"TotalAmount\":\"" + TotalAmount.ToString() + "\",");

                   // Add payment details if they are non-null and non-zero
                   System.Text.StringBuilder paymentsJson = new System.Text.StringBuilder();
                   bool hasPayments = false;

                   if (initialPaymentOnline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"Initial Payment Online\",\"Amount\":\"" + initialPaymentOnline.ToString() + "\"},");
                       hasPayments = true;
                   }
                   if (dnPaymentOnline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"DN Payment Online\",\"Amount\":\"" + dnPaymentOnline.ToString() + "\"},");
                       hasPayments = true;
                   }
                   if (otherPaymentOnline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"Other Payment Online\",\"Amount\":\"" + otherPaymentOnline.ToString() + "\"},");
                       hasPayments = true;
                   }
                   if (initialPaymentOffline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"Initial Payment Offline\",\"Amount\":\"" + initialPaymentOffline.ToString() + "\"},");
                       hasPayments = true;
                   }
                   if (dnPaymentOffline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"DN Payment Offline\",\"Amount\":\"" + dnPaymentOffline.ToString() + "\"},");
                       hasPayments = true;
                   }
                   if (otherPaymentOffline > 0)
                   {
                       paymentsJson.Append("{\"Heading\":\"Other Payment Offline\",\"Amount\":\"" + otherPaymentOffline.ToString() + "\"},");
                       hasPayments = true;
                   }

                   // If there are any payments, add them to the JSON
                   if (hasPayments)
                   {
                       paymentsJson.Remove(paymentsJson.Length - 1, 1); // Remove the last comma
                       rowJson.Append("\"Payments\":[" + paymentsJson.ToString() + "],");
                   }

                   System.Text.StringBuilder feeDetailJson = new System.Text.StringBuilder();
                   decimal ApplicationFee = Convert.ToDecimal(dt.Rows[i]["ApplicationFee"]);
                   decimal ACDChargesDN = Convert.ToDecimal(dt.Rows[i]["ACDChargesDN"]);
                   decimal MeterCharges = Convert.ToDecimal(dt.Rows[i]["MeterCharges"]);
                   decimal OtherSCOPayment = Convert.ToDecimal(dt.Rows[i]["OtherSCOPayment"]);
                   if (hasPayments)
                   {
                       if (ApplicationFee > 0)
                       {
                           feeDetailJson.Append("{\"Heading\":\"Application Fee\",\"Amount\":\"" + ApplicationFee.ToString() + "\"},");
                          
                       }
                       if (ACDChargesDN > 0)
                       {
                           feeDetailJson.Append("{\"Heading\":\"ACD Fee\",\"Amount\":\"" + ACDChargesDN.ToString() + "\"},");
                           
                       }
                       if (MeterCharges > 0)
                       {
                           feeDetailJson.Append("{\"Heading\":\"Meter Charges\",\"Amount\":\"" + MeterCharges.ToString() + "\"},");
                          
                       }
                       if (OtherSCOPayment > 0)
                       {
                           feeDetailJson.Append("{\"Heading\":\"SCC+Other Charges\",\"Amount\":\"" + OtherSCOPayment.ToString() + "\"},");
                      
                       }
                       feeDetailJson.Remove(feeDetailJson.Length - 1, 1); // Remove the last comma
                       rowJson.Append("\"FeeDetails\":[" + feeDetailJson.ToString() + "]");

                   }

                   rowJson.Append("},");
                   data.Append(rowJson.ToString());
               }

               if (data.Length > 8) // Remove the last comma if there is any data
               {
                   data.Remove(data.Length - 1, 1);
               }
               data.Append("]}");
               
           }
           else
           {
               data.Append("{data:[]}");
           }

       }

       catch (Exception ex)
       {
           dbConnection.Dispose(con);
           LogWriter lw = new LogWriter(ex.Message + "_PublicView");
       }

       finally
       {

       }
       return data.ToString();

   }





    protected void gvShowData_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
    {


        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string iid = gvShowData.DataKeys[e.Row.RowIndex].Value.ToString();


            GridView gvChildStatus = e.Row.FindControl("gvChildStatus") as GridView;
            string connString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand("RptPublicViewV2ApplicationDetailByApplicationNumber", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@ApplicationNumber", iid);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        DataView dv = new DataView(dt);
                        dv.RowFilter = "Amount > 0";

                        // Bind the filtered data to the child GridView
                        gvChildStatus.DataSource = dv;
                        gvChildStatus.DataBind();

                        //gvChildStatus.DataSource = dt;
                        // gvChildStatus.DataBind();

                        decimal sumAmount = 0;
                        foreach (DataRow row in dt.Rows)
                        {
                            decimal amount;
                            if (decimal.TryParse(row["Amount"].ToString(), out amount))
                            {
                                sumAmount += amount;
                            }

                        }

                        // Find the TotalFee cell and update it with the calculated sum
                        Label lblTotalFee = e.Row.FindControl("lblTotalFee") as Label;
                        if (lblTotalFee != null)
                        {
                            lblTotalFee.Text = sumAmount.ToString("N2");
                        }

                    }



                }


            }



        }
    }


    protected void btnSearch_Click(object sender, EventArgs e)

    {
        if (!string.IsNullOrEmpty(txtSearch.Text))
        {
            gvShowData.Visible = false;
            txtSearch.Text = txtSearch.Text.Trim().ToUpper();
            BindGridView();
        }
    }


    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtSearch.Text = String.Empty;
        txtSearch.Focus();
        gvShowData.Visible = false;
    }
}