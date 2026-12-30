using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using ConnectPayment;
public partial class testpay : System.Web.UI.Page
{

    static Random random = new Random();
    //  common objcommon = new common();
    protected void Page_Load(object sender, EventArgs e)
    {
        string para1 = string.Empty;
        string Circle = string.Empty;
        string connStr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        SqlConnection con = new SqlConnection();
        if (Request.QueryString["name"] != null)
        {
            para1 = Convert.ToString(Request.QueryString["name"]);
            Circle = Request.QueryString["Circle"];
        }
        if (Convert.ToInt32(Circle) > 110)
        {
            string Databasename = HttpContext.Current.Session["Databasename"].ToString();
            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
        }

        else
        {
            //string Databasename = HttpContext.Current.Session["Databasename"].ToString();
            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            // con = new SqlConnection(Databasename);
        }

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_get_databilldesk", new SqlParameter("@registrationNumber", para1));

        string AccountNumber = (dsData.Tables[0].Rows[0][1]).ToString() + "_" + Circle;
        string RegistrationNumber = (dsData.Tables[0].Rows[0][0]).ToString();
        string AdditionalInfo1 = dsData.Tables[0].Rows[0]["NewConnReConnection"].ToString();

        BridgePGUtil objBridgePGUtil = new BridgePGUtil();
        string merchant_id = ConfigurationManager.AppSettings["MERCHANT_ID"];
        string productid="";
        string productname="";
        if (Convert.ToInt32(Circle) <= 110)
        {
            productid = ConfigurationManager.AppSettings["product_id1"];
            productname = ConfigurationManager.AppSettings["product_name1"];
        }
        else
        {
            productid = ConfigurationManager.AppSettings["product_id2"];
            productname = ConfigurationManager.AppSettings["product_name1"];
        }
        string csc_id = string.Empty;
        if (Request.QueryString["VID"] != null)
        {
            csc_id = Convert.ToString(Request.QueryString["VID"]);
        }
        else
        {
             csc_id = "500100100013";
        }
        DateTime merchant_receipt_date = DateTime.Now;
       //string txn_amount = (Convert.ToDecimal(dsData.Tables[0].Rows[0][2]) + 20).ToString();
        string txn_amount = (Convert.ToDecimal(Convert.ToDecimal(Request.QueryString["Demand"]) + 20)).ToString();
        //string txn_amount = "100";
        string merchant_receipt_no = merchant_id + merchant_receipt_date.Year.ToString().PadLeft(4, '0') + merchant_receipt_date.Month.ToString().PadLeft(2, '0') + merchant_receipt_date.Day.ToString().PadLeft(2, '0') + merchant_receipt_date.Hour.ToString().PadLeft(2, '0') + merchant_receipt_date.Minute.ToString().PadLeft(2, '0') + merchant_receipt_date.Second.ToString().PadLeft(2, '0') + merchant_receipt_date.Millisecond.ToString().PadLeft(4, '0');
        string return_url = ConfigurationManager.AppSettings["SUCCESS_URL"];
        string cancel_url = ConfigurationManager.AppSettings["FAILURE_URL"];
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            //Update txn status,oxitrxid in your transaction table.
            DataSet ResponseDS = new DataSet();
            SqlParameter[] Params = 
                { 
                new SqlParameter("@AccountNumber",dsData.Tables[0].Rows[0][1]),
                new SqlParameter("@merchant_receipt_date",merchant_receipt_date),
                new SqlParameter("@merchant_receipt_no",merchant_receipt_no),
            };

            SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "updateAPPLICATIONFORM", Params);
        }
        catch
        {

        }
        finally
        {
            con.Close();
        }
        string message = objBridgePGUtil.CreateMessage(merchant_id, csc_id, txn_amount, merchant_receipt_no, return_url, cancel_url, productid, productname, RegistrationNumber, AccountNumber, AdditionalInfo1);
        message = ConfigurationManager.AppSettings["MERCHANT_ID"] + "|" + message;
        Response.Clear();
        StringBuilder sb = new StringBuilder();
        sb.Append("<html>");
        sb.AppendFormat(@"<body onload='document.forms[""form""].submit()'>");
        sb.AppendFormat("<form name='form' action='{0}' method='post'>", objBridgePGUtil.CreateURLappendString());
        sb.AppendFormat("<input type='hidden' name='message' value='{0}'>", message);
        // Other params go here
        sb.Append("</form>");
        sb.Append("</body>");
        sb.Append("</html>");
        Response.Write(sb.ToString());
        Response.End();
    }
}