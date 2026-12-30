using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;
using DatabaseLayer.Conn;
using System.Globalization;
using System.Net;
using System.Security.Principal;
using Microsoft.Reporting.WebForms;
using System.Web.Services;
using System.Web.Script.Services;
using System.Text.RegularExpressions;
using System.Web.UI.HtmlControls;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using System.Net.Mail;
using System.Threading;
using System.Web.Script.Serialization;
using System.Net.Http;
using APINew;
using System.Net.Http.Headers;
using Citizen.EncriptDataRepository;
using RestSharp;
using Newtonsoft.Json;
using System.Security.Cryptography;
using Newtonsoft.Json.Linq;
using System.Security.AccessControl;

public partial class NdcApplications : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();

            if (!Page.IsPostBack)
            {
                //    BindCircleSubDiv();
                //    BindCircleWiseDivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value));
                //    BindSubdivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value), Convert.ToInt32(hdnSubDivisionCode.Value));
                //
                loadNDAApplications("1","0");
            }
            else
            {
                //BindCircleSubDiv();
            }

            if (hdnType.Value == "16")
            {
                //A1.Visible = false;
                lnkHome.HRef = "javascript:void(0)";
            }
            else
            {
                //A1.Visible = true;
            }
            if (Request.QueryString["t"] != null)
            {
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
            }
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            GetLastLogin();
        }
        else
        {
            Response.Redirect("logout.aspx", true);
        }
    }
    protected void LinkButton2_Click1(object sender, EventArgs e)
    {
        lblmessae.Text = "";
        loadNDAApplications(ddltype.SelectedItem.Value,ddlStatus.SelectedItem.Value);
        pnladd.Visible = false;
        pnlList.Visible = true;
    }
    private void loadNDAApplications(String atype,String aStatus)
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
                                               new SqlParameter("@atype",atype),
                                              new SqlParameter("@status",aStatus),
                                              new SqlParameter("@sdocode",hdnSubDivisionCode.Value )
                                         };
        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetNDCApplications", Params);
        dbConnection.Dispose(con);
        if (dsData.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = dsData.Tables[0];
            GridView1.DataBind();
        }

        else
        {
            GridView1.DataSource = null;
            GridView1.DataBind();
            //  ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
        }


    }
    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }




    [Serializable]
    public sealed class MyReportServerCredentials : IReportServerCredentials
    {
        public WindowsIdentity ImpersonationUser
        {
            get
            {
                // Use the default Windows user.  Credentials will be
                // provided by the NetworkCredentials property.
                return null;
            }
        }

        public ICredentials NetworkCredentials
        {
            get
            {
                // Read the user information from the Web.config file.  
                // By reading the information on demand instead of 
                // storing it, the credentials will not be stored in 
                // session, reducing the vulnerable surface area to the
                // Web.config file, which can be secured with an ACL.

                // User name
                //string userName =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerUser"];

                //string userName = System.Configuration.ConfigurationSettings.AppSettings["usrname"];
                string userName = ConfigurationManager.AppSettings["usrname"];
                if (string.IsNullOrEmpty(userName))
                    throw new Exception(
                        "Missing user name from web.config file");

                // Password
                //string password =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerPassword"];

                string password = System.Configuration.ConfigurationSettings.AppSettings["password"];

                if (string.IsNullOrEmpty(password))
                    throw new Exception(
                        "Missing password from web.config file");

                // Domain

                //string domain =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerDomain"];

                // string domain ="";

                //if (string.IsNullOrEmpty(domain))
                //    throw new Exception(
                //        "Missing domain from web.config file");

                return new NetworkCredential(userName, password, "");
            }
        }

        public bool GetFormsCredentials(out Cookie authCookie,
                    out string userName, out string password,
                    out string authority)
        {
            authCookie = null;
            userName = null;
            password = null;
            authority = null;

            // Not using form credentials
            return false;
        }
    }



    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {

    }



    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        lblmessae.Text = "";
        int itemID = Convert.ToInt32(GridView1.DataKeys[e.NewEditIndex].Value.ToString());
        ViewState.Add("rID", itemID);
        pnladd.Visible = true;
        pnlList.Visible = false;
        txtrem.Text = "";
      
        btnSave.Enabled = true;
        btnSave.Visible = true;
        getRequestData(itemID.ToString());
    }
    private void uncheckall()
    {
        chkcourtcase.Enabled = false;
        chkMCO.Enabled = false;
        chkhalfmargin.Enabled = false;
        chktheft.Enabled = false;
        chkLia.Enabled = false;
    }
    private void toggle(String Status)
    {
        if (Status == "0")
        {
            ddlstatusaction.Visible = true;
            btnSave.Visible = true;

            chkcourtcase.Enabled = true;
            chkMCO.Enabled = true;
            chkhalfmargin.Enabled = true;
            chktheft.Enabled = true;
            chkLia.Enabled = true;

           
            lblAlertInfo.Visible = true;

            lblrem.Visible = true;
            txtrem.Visible = true;
            lblstatus.Visible = false;
            lblrem.Text = "Remarks";
            lblbillhead.Visible = true;
            txtrem.Enabled = true;
        }
        else
        {
            ddlstatusaction.Visible = false;
            btnSave.Visible = false;


            chkcourtcase.Enabled = false;
            chkMCO.Enabled = false;
            chkhalfmargin.Enabled = false;
            chktheft.Enabled = false;
            chkLia.Enabled = false;

            lblbillhead.Visible = false;
            lblrem.Enabled = false;
            txtrem.Enabled = false;
            lblstatus.Visible = true;
            if (Status == "1")
            {
                
                btnSMS.Visible = false;
               // txtOutstandingAmt.Visible = false;
                lblAlertInfo.Visible = false;
            }
            else
            {
              
                lblAlertInfo.Visible = false;
                
            }
        }


    }
    private void getRequestData(String id)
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

                                              new SqlParameter("@id",id)
                                         };
        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "get_NDCApplicationByID", Params);
        dbConnection.Dispose(con);
        uncheckall();

        if (dsData.Tables[0].Rows.Count > 0)
        {
            txtaccountno.Text = dsData.Tables[0].Rows[0]["accountNumber"].ToString();
            getObservations(dsData.Tables[0].Rows[0]["id"].ToString());
         //   lblpending.Text = getBalance(txtaccountno.Text.Trim());

            //if (txtOutstandingAmt.Text == "")
            //{ btnSMS.Visible = true; }

            //if (dsData.Tables[0].Rows[0]["isAlertSent"].ToString() == "0")
            //{
            //    lblAlertInfo.Text = "";
              
            //}
            //else
            //{
            //    lblAlertInfo.Text = "Alert Sent to Applicant On:-" + dsData.Tables[0].Rows[0]["AlertSentDate"].ToString(); 
            //}


            if (dsData.Tables[0].Rows[0]["isOutstandingBal"].ToString() == "0")
            {   rdoNo.Checked = false;
                rdoYes.Checked = false;
            }
            if (dsData.Tables[0].Rows[0]["isOutstandingBal"].ToString() == "2")
            {
                rdoNo.Checked = true;
                rdoYes.Checked = false;

            }
            if (dsData.Tables[0].Rows[0]["isOutstandingBal"].ToString() == "1")
            {
                rdoNo.Checked = false;
                rdoYes.Checked = true;
                action2.Visible = true;
            }

            ViewState.Add("alertSentST", dsData.Tables[0].Rows[0]["isAlertSent"].ToString());

            DoActivePAnels();

            txtOutstandingAmt.Text = dsData.Tables[0].Rows[0]["outStandingBal"].ToString();
            lblAppnumber.Text= dsData.Tables[0].Rows[0]["ApplicationNumber"].ToString();
            txtCustomerMobile.Text = dsData.Tables[0].Rows[0]["Mobile"].ToString();
            txtemail.Text = dsData.Tables[0].Rows[0]["Email"].ToString();
            txtname.Text = dsData.Tables[0].Rows[0]["Name"].ToString();
            txtdate.Text = dsData.Tables[0].Rows[0]["dateApplication"].ToString();
            txtrem.Text = dsData.Tables[0].Rows[0]["remarks"].ToString();

            if (dsData.Tables[0].Rows[0]["applicantName"].ToString() != "")
            {
                lblAppName.Text = dsData.Tables[0].Rows[0]["applicantName"].ToString();
            }
            else
            { lblAppName.Text = dsData.Tables[0].Rows[0]["Name"].ToString(); }


            if (dsData.Tables[0].Rows[0]["applicantMobile"].ToString() != "")
            {
                lblAppMobile.Text = dsData.Tables[0].Rows[0]["applicantMobile"].ToString();
            }
            else
            { lblAppMobile.Text = dsData.Tables[0].Rows[0]["Mobile"].ToString(); }


            if (dsData.Tables[0].Rows[0]["appEmail"].ToString() != "")
            {
                lblAppEmail.Text = dsData.Tables[0].Rows[0]["appEmail"].ToString();
            }
            else
            { lblAppEmail.Text = dsData.Tables[0].Rows[0]["Email"].ToString(); }


            if (dsData.Tables[0].Rows[0]["appAddress"].ToString() != "")
            {
                lblappaddress.Text = dsData.Tables[0].Rows[0]["appAddress"].ToString();
            }
            else
            { lblappaddress.Text = dsData.Tables[0].Rows[0]["address"].ToString(); }

            AppRelation.Text = dsData.Tables[0].Rows[0]["appRelation"].ToString();


            if (dsData.Tables[0].Rows[0]["isOwner"].ToString() == "0")
            {
                lblappBy.Text = "Legel Heir";
            }
            else
            { lblappBy.Text = "Self"; }




            if (dsData.Tables[0].Rows[0]["mcoPending"].ToString() == "0")
            {
                chkMCO.Checked = false;
            }
            else
            { chkMCO.Checked = true; }



            if (dsData.Tables[0].Rows[0]["halfMarginPending"].ToString() == "0")
            {
                chkhalfmargin.Checked = false;
            }
            else
            { chkhalfmargin.Checked = true;
            }


          


            if (dsData.Tables[0].Rows[0]["theftAmountPending"].ToString() == "0")
            {
                chktheft.Checked = false;
            }
            else
            { chktheft.Checked = true; }
            


            if (dsData.Tables[0].Rows[0]["courtCasePending"].ToString() == "0")
            {
                chkcourtcase.Checked = false;
            }

            else
            { chkcourtcase.Checked = true; }



            if (dsData.Tables[0].Rows[0]["anyLiabilityPending"].ToString() == "0")
            {
                chkLia.Checked = false;
            }
        
            else
            { chkLia.Checked = true; }

            
           

            action1.Visible = true;
            toggle("0");
            if (dsData.Tables[0].Rows[0]["applicationStatus"].ToString() == "1")
            {

                toggle("1");
                lblstatus.Text = "Approved on :-" + dsData.Tables[0].Rows[0]["approveDate"].ToString();
                action1.Visible = false;
            }
            if (dsData.Tables[0].Rows[0]["applicationStatus"].ToString() == "3")
            {

                toggle("1");
                lblstatus.Text = "Rejected";
                action1.Visible = false;

            }

            ddlstatusaction.SelectedValue = dsData.Tables[0].Rows[0]["applicationStatus"].ToString();

            if (dsData.Tables[0].Rows[0]["isOwner"].ToString() == "0")
            {
                String strFiles = "<a href='https://econnection.dhbvn.org.in/" + dsData.Tables[0].Rows[0]["idpath"].ToString() + "' target='_blank'> ID Card</a><br /> ";

                strFiles = strFiles + "<a href='https://econnection.dhbvn.org.in/" + dsData.Tables[0].Rows[0]["dcpath"].ToString() + "' target='_blank'> Death Certificate</a><br /> ";

                strFiles = strFiles + "<a href='https://econnection.dhbvn.org.in/" + dsData.Tables[0].Rows[0]["fdpath"].ToString() + "' target='_blank'> Affedevit Of Legel Heir</a><br /> ";
                lbldoc.Text = strFiles.ToString();
            }
            else
            {
                lbldoc.Text = "";
            }
        }


    }

    public void getObservations(string id)
    {

        try
        {
            SqlConnection con = new SqlConnection();
            con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            DataSet dsData = new DataSet();
            dsData = new System.Data.DataSet();
            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select * from [tbl_AppPaymentTrack] where appID='" + id + "' order by id desc");
            StringBuilder strData = new StringBuilder();
            strData.Append("<table>");
            if (dsData.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                {
                    if (dsData.Tables[0].Rows[i]["comments"].ToString() != "")
                    {
                        strData.Append("<tr><td>" + dsData.Tables[0].Rows[i]["comments"].ToString() + "</td></tr>");
                    }
                }

            }
            strData.Append("</table>");
            lblAlertInfo.Text = strData.ToString();

        }
        catch (Exception ex)
        { lblAlertInfo.Text = ""; }


    }


    private String getBalance(String accountno)
    {
        string json1 = "";
        WebClient wc = new WebClient();
        try
        {
            if (Regex.IsMatch(accountno, @"^\d+$"))
            {
                string AccontNO = accountno;
                if (AccontNO.Length < 10)
                {
                    AccontNO = "0" + accountno;
                }
                else
                {
                    AccontNO = accountno;
                }

                var client = new RestClient("https://www.dhbvn.org.in/RAPDRP/ProxyServices/OnlineServices/API/AccountDetails");
                client.Timeout = -1;
                var request = new RestRequest(Method.POST);
                request.AddHeader("Authorization", "Basic V2VFeGNlbFVzZXI6V2VsIzAzMDI=");
                request.AddHeader("Content-Type", "application/json");
                request.AddHeader("Cookie", "c0BxxYOKmE=MDAwM200IyNzM0MjgwMDAwMDAwMDgwRCAhDkMxNjE1Mzc3OTA3");
                request.AddParameter("application/json", "{\r\n\"AcctID\":\"" + AccontNO + "\"\r\n}", ParameterType.RequestBody);
                ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
                IRestResponse response = client.Execute(request);
                string jsonAppend = response.Content.ToString();
                json1 = jsonAppend.ToString();

                Regex reg1 = new Regex("{");
                json1 = reg1.Replace(json1, "{ConsumerDetails:[{");
                Regex reg2 = new Regex("}");
                json1 = reg2.Replace(json1, "}]}");
                //return jsonAppend;


                if (json1.Contains("ResCode"))
                {
                    json1 = "100";

                }
                else
                {
                    json1 = "API not working";
                }
            }


            else
            {
                json1 = "API not working";

            }



        }
        catch (Exception ex)
        {
            LogWriter lw = new LogWriter(ex.ToString() + "_GetRegisterValues_" + accountno);
            con.Close();
        }
        finally
        {
            con.Close();
        }
        return json1.ToString();

    }
    protected void GridView1_RowCreated(object sender, GridViewRowEventArgs e)
    {

    }

    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }

    protected void btnsearch_Click(object sender, EventArgs e)
    {
        loadNDAApplications(ddltype.SelectedItem.Value, ddlStatus.SelectedItem.Value);

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        String mcoPending = "0";
        String halfMargin = "0";
        String courtCase = "0";
        String Liab = "0";
        String theftAmount = "0";
        String statusCheck = "0";
        String noCheck = "0";
        String isOutstandingBal = "0";

        if (rdoYes.Checked)
        { isOutstandingBal = "1"; }

        if (rdoNo.Checked)
        { isOutstandingBal = "2"; }

        if ((!chkMCO.Checked) || (!chkhalfmargin.Checked) || (!chkcourtcase.Checked) || (!chkLia.Checked) || (!(chktheft.Checked)))
        {statusCheck = "1"; noCheck = "1"; }

        if (chkMCO.Checked)
          { mcoPending = "1"; }
        if (chkhalfmargin.Checked)
        { halfMargin = "1"; }
        if (chkcourtcase.Checked)
        { courtCase = "1"; }
        if (chkLia.Checked)
        { Liab = "1"; }
        if (chktheft.Checked)
        { theftAmount = "1"; }

        try
        { if ((statusCheck == "1") && (ddlstatusaction.SelectedValue == "1"))
            {
               lblmessae.Text = "NDC Can not be Approved Till Any Pending Amount!";
             

            }
            else
            {
                
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                    con = new SqlConnection(Databasename);
                    if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                        con.Open();
                    SqlParameter[] Params =
                     { 
                //new SqlParameter("@OfficeType",Convert.ToInt32(Session["OfficeType"])),
                //new SqlParameter("@UserCode",Convert.ToInt32(Session["SerialCode"])),
                new SqlParameter("@id",ViewState["rID"].ToString()),
                new SqlParameter("@mcoPending",mcoPending),
                new SqlParameter("@halfMarginPending",halfMargin),
                  new SqlParameter("@theftAmountPending",theftAmount),
                new SqlParameter("@courtCasePending",courtCase),
                new SqlParameter("@anyLiabilityPending",Liab),
                new SqlParameter("@isOutstandingBal",isOutstandingBal),
                  new SqlParameter("@applicationStatus",ddlstatusaction.SelectedValue),
                new SqlParameter("@remarks",txtrem.Text)

             };

                    String resuResultdatalt = SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_NDC_UPDATE", Params).ToString();//
                 lblmessae.Text = "Application Details Has been Updated!";
                    btnSave.Enabled = false;
                    btnSave.Visible = false;
                  //string customMessage = "Application Details Has been Updated!";
                  // Use ScriptManager to execute JavaScript function and show the alert
                  // ScriptManager.RegisterStartupScript(this, this.GetType(), "showAlert",
                  //    "showAlert('" + customMessage.Replace("'", "\\'") + "');", true);

               
                

            }
        }
        catch (Exception ex)
        { 
         Response.Write(ex.Message.ToString());
        }

    }

    protected void btnSMS_Click(object sender, EventArgs e)
    {
        if (txtOutstandingAmt.Text != "")
        {
            lblmessae.Text = "";
            String mobileNo = "";
            if (lblAppMobile.Text != "")
            { mobileNo = lblAppMobile.Text.Trim(); }
            else
            { mobileNo = txtCustomerMobile.Text.Trim(); }
            string Resultdata = string.Empty;
            System.Text.StringBuilder strCities = new System.Text.StringBuilder();
            try
            {



                String textmessage = "Dear Applicant, Rs." + txtOutstandingAmt.Text + "/- is pending against your A/c No. " + txtaccountno.Text.ToString() + ". Please clear your dues by using link https://epayment.dhbvn.org.in/ before applying for No Dues Certificate (NDC) application-DHBVNL";

                String res = SendSMS_NDC(mobileNo, textmessage, "1407173883967946712");

                if (res == "1")
                {
                    updateAlert();
                    btnSMS.Visible = false;
                    lblAlertInfo.Visible = true;
                    lblAlertInfo.Text = "Alert Sent to Applicant!";
                  //  string customMessage = "Alert Sent to Applicant!";
                    // Use ScriptManager to execute JavaScript function and show the alert
                  //  ScriptManager.RegisterStartupScript(this, this.GetType(), "showAlert",
                  //      "showAlert('" + customMessage.Replace("'", "\\'") + "');", true);

                }
                else
                {
                    lblmessae.Text = "Error To send Alert To Applicant";
                }



            }
            catch (Exception ex)
            {

            }
        }
        else
        {
            lblmessae.Text = "Outstanding Billing Amount can not be blank";
        }

    }

    private void updateAlert()
    {
        String paystatus = "0";
        if (rdoYes.Checked)
        { paystatus = "1"; }

        if (rdoNo.Checked)
        { paystatus = "2"; }
        SqlConnection conGCRT = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        SqlParameter[] Params =
         {
                new SqlParameter("@id",ViewState["rID"].ToString()),
                 new SqlParameter("@outstandingstatus",paystatus),
                  new SqlParameter("@outstandingAmt",txtOutstandingAmt.Text)
            };

        //string Databasename = context.Session["Databasename"].ToString();
        //con = new SqlConnection(Databasename);
        Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(conGCRT, CommandType.StoredProcedure, "UpdateNDCForAlert", Params));


    }
    public static string SendSMS_NDC(string recipientNumber, string message, string templateId)
    {
        string username = "dhbvnltr1";
        string password = "KF8UeceE";
        //string username = "dhbvnlotp2";
        //string password = "kCpRgQZc";
        string apiUrl = "https://bsnlgrg8.sms24hours.com/SMSApi/send?userid=" + username + "&password=" + password + "&sendMethod=quick&mobile=" + recipientNumber + "&msg=" + message + "&senderid=DHBVNL&msgType=unicode&dltEntityId=1101645150000023259&dltTemplateId=" + templateId + "&duplicatecheck=true&output=json";
        try
        {
            using (WebClient client = new WebClient())
            {
                string response = client.DownloadString(apiUrl);
                return "1";
            }
        }
        catch (Exception ex)
        {
            return "0";
        }
    }


    //protected void chpendingAmout_CheckedChanged(object sender, EventArgs e)
    //{
    //    if (chpendingAmout.Checked)
    //    { txtOutstandingAmt.Visible = true; btnSMS.Visible = true;action1.Visible = true;action2.Visible = false; }
    //    else
    //    { txtOutstandingAmt.Visible = false; btnSMS.Visible = false;action1.Visible =true;action2.Visible = true; }

    //    if (ViewState["alertCheck"].ToString() == "1")
    //    {
    //        btnSMS.Visible = false;
    //    }
    //}

    private void DoActivePAnels()
    {
     

        if (rdoYes.Checked)
        {
            txtOutstandingAmt.Visible = true;
            btnSMS.Visible = true;
            action2.Visible = false;
            if (ViewState["alertSentST"].ToString() == "1")
            {
               // txtOutstandingAmt.Enabled = false;
              //  txtOutstandingAmt.BorderWidth = 0;
              //  btnSMS.Visible = false;
            }
           

        }
        else
        {
            txtOutstandingAmt.Visible = false;
            btnSMS.Visible = false;
            action2.Visible = true;
        }
    }

    protected void rdoYes_CheckedChanged(object sender, EventArgs e)
    {
        DoActivePAnels();
    }

    protected void rdoNo_CheckedChanged(object sender, EventArgs e)
    {
        DoActivePAnels();
    }
}


