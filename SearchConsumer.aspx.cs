using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class SearchConsumer : System.Web.UI.Page
{
    string Str;
    SqlConnection con = null;
    Int32 cmpcode, sessioncode;
    System.Data.SqlClient.SqlTransaction trans;

    public String strshowData = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();
            cmpcode = Convert.ToInt32(Session["cmpcode"]);
            sessioncode = Convert.ToInt32(Session["sessioncode"]);
            hdnType.Value = Session["OfficeType"].ToString();
            if (Page.IsPostBack == false)
            {
                FillDistrict();
                FillSubDivision();
                //FillCycles();
                //ddSubDivision.SelectedValue = Session["SubDiv"].ToString();
                //grdnew.DataSource = "";
                //grdnew.DataBind();
                FillBillCategory();
                FillBillStatus();
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    private void FillBillCategory()
    {
            DataSet dsBill = new DataSet();
            dsBill = FillData("Select * from tblBillCategory");
            ddBillCategory.DataTextField = "fsBCName";
            ddBillCategory.DataValueField = "fanBCcode";
            ddBillCategory.DataSource = dsBill;
            ddBillCategory.DataBind();
    }
    private void FillBillStatus()
    {
        DataSet dsBill = new DataSet();
        dsBill = FillData("select -1 fnStatus,'-' fsDescription union select fnStatus,fsDescription  from tblBillStatus order by fnStatus");
        ddBillstatus.DataTextField = "fsDescription";
        ddBillstatus.DataValueField = "fnStatus";
        ddBillstatus.DataSource = dsBill;
        ddBillstatus.DataBind();
    }

    private DataSet FillData(string sp)
    {
        DataSet ds = new DataSet();
        SqlCommand cmd = new SqlCommand();
        try
        {

            //con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            cmd = new SqlCommand(sp, con);
            cmd.CommandType = CommandType.Text;

            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);

            adp.Fill(ds);
        }
        catch (Exception ex)
        {
            ex.ToString();
        }
        finally
        {
            cmd.Dispose();
            con.Close();
        }
        return ds;

    }
    protected void ddDistrict_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (ddDistrict.SelectedItem.Text == " ALL")
        {
            Session["distOffice"] = ddDistrict.SelectedItem.Text;
        }
        else
        {
            Session["distOffice"] = ddDistrict.SelectedValue;
        }
        FillSubDivision();

    }

    private void FillDistrict()
    {
        SqlCommand cmd = new SqlCommand();
        try
        {
            //if (con.State == ConnectionState.Closed)
            //{
            //    con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;

            //    con.Open();
            //}

            cmd = new SqlCommand("spfillDistricts", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            ddDistrict.DataSource = ds;
            if (ds.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataTextField = "fsDistrictName";
                ddDistrict.DataValueField = "fanserialcode";
                ddDistrict.DataBind();
            }
        }
        catch (Exception ex)
        {
            ex.ToString();
        }
        finally
        {
            cmd.Dispose();
            con.Close();
        }
    }

    private void FillSubDivision()
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            if (Session["OfficeTypeCode"].ToString() == "2")
            {
                if (ddDistrict.SelectedItem.Text != " ALL")
                {
                    SqlCommand cmd = new SqlCommand("spfillsub", con);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@sdcode", SqlDbType.VarChar).Value = ddDistrict.SelectedItem.Value;

                    cmd.ExecuteNonQuery();
                    SqlDataAdapter adp = new SqlDataAdapter(cmd);
                    DataSet ds = new DataSet();
                    adp.Fill(ds);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        ddSubDivision.DataSource = ds;
                        ddSubDivision.DataValueField = "fanSubDivCode";
                        ddSubDivision.DataTextField = "fsSubDivName";

                        ddSubDivision.DataBind();
                        //  ddSubDivision.Items.Insert(0, new ListItem("All", "0"));

                    }
                    else
                    {
                        ddSubDivision.Items.Clear();
                        ddSubDivision.Items.Insert(0, new ListItem("-", "0"));
                        cmd.Dispose();

                    }
                    //if (Session["OfficeTypeCode"].ToString() == "4" || Session["officeTypeCode"].ToString() == "2")
                    //{
                    //    ddSubDivison.Items.Add(" ALL");
                    //}
                    cmd.Dispose();
                }
                else
                {
                    ddSubDivision.Items.Clear();
                    // ddSubDivision.Items.Add(" ALL");
                }

            }
            else if (Session["OfficeTypeCode"].ToString() == "3")
            {
                //con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
                //if (con.State == ConnectionState.Closed)
                //{
                //    con.Open();
                //}

                SqlCommand cmd = new SqlCommand("splocksub", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@sdcode", SqlDbType.VarChar, 100).Value = ddDistrict.SelectedItem.Value;//Session["UserName"].ToString();
                // cmd.Parameters.Add("@sDistCode", SqlDbType.VarChar, 50).Value = Convert.ToInt32(Session["distOffice"].ToString());
                cmd.ExecuteNonQuery();
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivision.DataSource = ds;
                    ddSubDivision.DataTextField = "fsSubDivName";
                    ddSubDivision.DataValueField = "fanSubDivCode";
                    ddSubDivision.Enabled = false;
                    lblSubdivision.Visible = true;
                    ddSubDivision.DataBind();
                    FillDistrict();
                    ddDistrict.Enabled = false;
                    lblDistrict.Visible = true;
                }
               
                cmd.Dispose();

            }
            else if (Session["officeTypeCode"].ToString() == "4")
            {
                //con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
                //if (con.State == ConnectionState.Closed)
                //{
                //    con.Open();
                //}
                SqlCommand cmd = new SqlCommand("spfillsub", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add("@sdcode", SqlDbType.VarChar).Value = ddDistrict.SelectedItem.Value;//Session["username"].ToString();

                cmd.ExecuteNonQuery();
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivision.DataSource = ds;
                    ddSubDivision.DataTextField = "fsSubDivName";
                    ddSubDivision.DataValueField = "fansubdivcode";
                    ddSubDivision.DataBind();
                    //   ddSubDivision.Items.Insert(0, new ListItem("All", "0"));

                    if (Session["officeTypeCode"].ToString() == "4")
                    {
                        //     ddSubDivision.Items.Add(" ALL");
                    }
                }
                else
                {
                    ddSubDivision.Items.Clear();
                    ddSubDivision.Items.Insert(0, new ListItem("ALL", "0"));
                }
                cmd.Dispose();
                ddDistrict.Enabled = false;
            }
            else if (Session["officeTypeCode"].ToString() == "5")
            {
                SqlCommand cmd = new SqlCommand("spfillsub", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add("@sdcode", SqlDbType.VarChar).Value = ddDistrict.SelectedItem.Value;//Session["username"].ToString();

                cmd.ExecuteNonQuery();
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivision.DataSource = ds;
                    ddSubDivision.DataTextField = "fsSubDivName";
                    ddSubDivision.DataValueField = "fansubdivcode";
                    ddSubDivision.DataBind();
                    //   ddSubDivision.Items.Insert(0, new ListItem("All", "0"));
                }
                else
                {
                    ddSubDivision.Items.Clear();
                    ddSubDivision.Items.Insert(0, new ListItem("ALL", "0"));
                }
                cmd.Dispose();
            }
        }
        catch (Exception ex)
        {
            ex.ToString();
        }
        finally
        {
            con.Close();
        }
    }

    //protected void btnsearch_Click(object sender, EventArgs e)
    //{
    //    dvloader.Visible = true;
    //    SqlDataAdapter adp = new SqlDataAdapter();
    //    StringBuilder strLoadMode = new StringBuilder();

    //    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    //    if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //    {
    //        con.Open();
    //    }

    //    Int32 BillCategory  = Convert.ToInt32(ddBillCategory.SelectedItem.Value);
    //    Int32 BillStatus = 0;
    //    if (ddBillstatus.SelectedItem.Value == "-1")
    //    {
    //        BillStatus = 0;
    //    }
    //    else
    //    {
    //        BillStatus = Convert.ToInt32(ddBillstatus.SelectedItem.Value);
    //    }

    //    Int32 SubDivision =Convert.ToInt32(ddSubDivision.SelectedItem.Value);
    //    String LedgerCode =txtledger.Text;

    //    int AccountNumber = 0;
    //    if (txtaccno.Text == "")
    //    {
    //        AccountNumber = 0;
    //    }
    //    else
    //    {
    //        AccountNumber = Convert.ToInt32(txtaccno.Text);
    //    }
    //    String Name = txtname.Text;
    //    String MobileNo =txtmob.Text;
    //    int KNONumber = 0;
    //    if (txtkno.Text == "")
    //    {
    //        KNONumber = 0;
    //    }
    //    else
    //    {
    //        KNONumber = Convert.ToInt32(txtkno.Text);
    //    }
    //    String Address =txtaddress.Text;
    //    String ConnectionLoadFrom =txtloadFrom.Text;
    //    String ConnectionLoadTo =txtloadTo.Text;
    //    String AmountFrom =txtamountFrom.Text;
    //    String AmountTo=txtamountTo.Text;
    //    int Group =Convert.ToInt32(ddGroup.SelectedItem.Value);
    //    int Cycle=Convert.ToInt32(ddCycle.SelectedItem.Value);

    //    SqlParameter[] PassParams = 
    //        { 
    //            new SqlParameter("@fsSubDiv",ddSubDivision.SelectedItem.Value),
    //            new SqlParameter("@fnCycle",ddCycle.SelectedItem.Value)

    //        };

    //    DataSet getTableName = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetTableNameBySubDivAndCycle ", PassParams);

    //    DataSet DTExceptionDetail = new System.Data.DataSet();

    //    System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("spsearchconsumerNew", con);
    //    cmd.CommandType = System.Data.CommandType.StoredProcedure;
    //    cmd.Connection = con;
    //    cmd.CommandTimeout = 500;
    //    cmd.Parameters.Add("@TableName", SqlDbType.VarChar, 50).Value = getTableName.Tables[0].Rows[0]["TableName"];
    //    cmd.Parameters.Add("@billcat", SqlDbType.VarChar, 50).Value = BillCategory;
    //    cmd.Parameters.Add("@billStatus", SqlDbType.VarChar, 50).Value = BillStatus;
    //    cmd.Parameters.Add("@sdcode", SqlDbType.VarChar, 50).Value = SubDivision;
    //    cmd.Parameters.Add("@ledcode", SqlDbType.VarChar, 50).Value = LedgerCode;
    //    cmd.Parameters.Add("@accno", SqlDbType.VarChar, 50).Value = AccountNumber;
    //    cmd.Parameters.Add("@name", SqlDbType.VarChar, 50).Value = Name;
    //    cmd.Parameters.Add("@phone", SqlDbType.VarChar, 50).Value = MobileNo;
    //    cmd.Parameters.Add("@uniqid", SqlDbType.VarChar, 50).Value = KNONumber;
    //    cmd.Parameters.Add("@addres", SqlDbType.VarChar, 50).Value = Address;
    //    cmd.Parameters.Add("@connloadf", SqlDbType.VarChar, 50).Value = ConnectionLoadFrom;
    //    cmd.Parameters.Add("@connloadT", SqlDbType.VarChar, 50).Value = ConnectionLoadTo;
    //    cmd.Parameters.Add("@amountF", SqlDbType.VarChar, 50).Value = AmountFrom;
    //    cmd.Parameters.Add("@amountT", SqlDbType.VarChar, 50).Value = AmountTo;
    //    cmd.Parameters.Add("@group", SqlDbType.VarChar, 50).Value = Group;
    //    cmd.Parameters.Add("@cycle", SqlDbType.VarChar, 50).Value = Cycle;
    //    adp = new System.Data.SqlClient.SqlDataAdapter(cmd);
    //    adp.Fill(DTExceptionDetail);

    //    if (DTExceptionDetail.Tables[0].Rows.Count > 0)
    //    {
    //        strLoadMode.Append("<table class='table table-bordered table-striped' id='tblConsumerDetail'> <thead> <tr><th>Sr. No </th> <th>Name </th> <th> Village </th><th> Address </th><th> Phone Number </th><th> Group </th><th> Account Number </th><th> Ledger </th><th> SubDivision </th></tr> </thead><tbody>");


    //        int Sro = 1;
    //        for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
    //        {
    //            strLoadMode.Append("<tr><td>" + Sro + "</td><td><a href='javascript:void(0)' title='" + DTExceptionDetail.Tables[0].Rows[i]["fsRecKey"] + "' onclick='BindBillDetail(this);' >" + DTExceptionDetail.Tables[0].Rows[i]["Name"] + "</a></td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["Village"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["Address"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["PhoneNo"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["Grop"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["AccountNo"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["Ledger"] + "</td><td class='green'>" + DTExceptionDetail.Tables[0].Rows[i]["SubDivision"] + "</td></tr>");

    //            Sro++;

    //        }
    //        strLoadMode.Append("</tbody></table>");
    //        strshowData = strLoadMode.ToString();
    //        dvloader.Visible = false;
    //        //JavaScriptSerializer serializer = new JavaScriptSerializer();
    //        //serializer.Serialize(strshowData);
    //    }
    //    else
    //    {
    //        strLoadMode.Append("<div style='margin-top: 20px; margin-left: 397px;font-weight:bold; font-size:14px;'>No Data Found</div>");
    //        strshowData = strLoadMode.ToString();
    //        dvloader.Visible = false;
    //    }
    //}

    public System.Data.DataSet FillDataFromProc(string Proc, params string[] values)
    {
        HttpContext.Current.Session["Con"] = ConfigurationManager.AppSettings["cn"].ToString();
        System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(HttpContext.Current.Session["Con"].ToString());
        System.Data.DataSet ds = new System.Data.DataSet();
        int i;
        System.Data.SqlClient.SqlDataAdapter adp;
        try
        {
            con.Open();
            System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand(Proc);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = con;
            cmd.CommandTimeout = 500;
            SqlCommandBuilder.DeriveParameters(cmd);
            for (i = 1; i <= cmd.Parameters.Count - 1; i++)
            {
                cmd.Parameters[i].Value = values[i - 1];
            }
            adp = new System.Data.SqlClient.SqlDataAdapter(cmd);
            adp.Fill(ds);
        }
        finally
        {
            con.Close();
        }
        return ds;
    }

    //protected void grdnew_SelectedIndexChanged1(object sender, EventArgs e)
    //{
    //    string strName = ddSubDivision.SelectedItem.Text;
    //    string strLedger = ((Label)grdnew.SelectedRow.FindControl("Ledger")).Text;
    //    string accno = ((Label)grdnew.SelectedRow.FindControl("AccountNo")).Text;
    //    string Group = ((Label)grdnew.SelectedRow.FindControl("Group")).Text;
    //    string SubdivCode = ((Label)grdnew.SelectedRow.FindControl("fsSubdiv")).Text;
    //    string ledgercode = ((Label)grdnew.SelectedRow.FindControl("fsLedger")).Text;
    //    Response.Redirect(string.Format("frmBillreport.aspx?param1={0}&param2={1}&param3={2}&param4={3}&param5={4}&param6={5}", strName, strLedger, accno, Group, SubdivCode, ledgercode));
    //}


    //protected void btnsearch_Click(object sender, EventArgs e)
    //{
    //    StringBuilder strLoadMode = new StringBuilder();

    //}


}