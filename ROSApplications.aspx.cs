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

public partial class ROSApplications : System.Web.UI.Page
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
                BindSubdivision(hdnDivisionCode.Value);
                //    BindCircleSubDiv();
                //    BindCircleWiseDivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value));
                //    BindSubdivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value), Convert.ToInt32(hdnSubDivisionCode.Value));
                //
                loadNDAApplications("10","10");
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

    private void BindSubdivision(String DivCode)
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
            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select fsSubDivName + ' - ' + fsDescription as subName,fanSubDivCode from tblSubDivision where fanDivCode='" + DivCode + "' order by subName asc");
            ddlSubdivision.Items.Clear();
            ddlSubdivision.Items.Add(new System.Web.UI.WebControls.ListItem("All","10"));
            if (dsData.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                {
                  
                    ddlSubdivision.Items.Add(new System.Web.UI.WebControls.ListItem(dsData.Tables[0].Rows[i]["subName"].ToString(), dsData.Tables[0].Rows[i]["fanSubDivCode"].ToString()));
                }

            }
           

        }
        catch (Exception ex)
        { }

    }

    protected void LinkButton2_Click1(object sender, EventArgs e)
    {
        lblmessae.Text = "";
        loadNDAApplications(ddlSubdivision.SelectedValue, ddlStatus.SelectedValue);
        pnladd.Visible = false;
        pnlList.Visible = true;
    }
    private void loadNDAApplications(String SubDivCode,String appstatus)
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

        SqlParameter[] Params =  {           new SqlParameter("@SubDivCode",SubDivCode ),
                                              new SqlParameter("@appStatus",appstatus ),
                                              new SqlParameter("@divcode",hdnDivisionCode.Value )
                                         };
        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetROSApplications", Params);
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
        GridView1.PageIndex = e.NewPageIndex;
        loadNDAApplications(ddlSubdivision.SelectedValue, ddlStatus.SelectedValue);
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
           
            txtrem.Enabled = true;
        }
        else
        {
            
           


            chkcourtcase.Enabled = false;
            chkMCO.Enabled = false;
            chkhalfmargin.Enabled = false;
            chktheft.Enabled = false;
            chkLia.Enabled = false;

          
            lblrem.Enabled = false;
            txtrem.Enabled = false;
            lblstatus.Visible = true;
            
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
            // hide ndc first time
         


            ViewState.Add("vAppType", dsData.Tables[0].Rows[0]["applicationType"].ToString());
            ViewState.Add("vpdco_securitytype", dsData.Tables[0].Rows[0]["pdco_securitytype"].ToString());

            
            txtaccountno.Text = dsData.Tables[0].Rows[0]["accountNumber"].ToString();
            getObservations(dsData.Tables[0].Rows[0]["id"].ToString());
            //   lblpending.Text = getBalance(txtaccountno.Text.Trim());

            lblappform.Text = "<a href=" + GetCurrentFolderUrl() + "/NPR/ApplicationFormDownload.aspx?appID=" + dsData.Tables[0].Rows[0]["id"].ToString() + "  target='_blank'>View Application Form</a>";


           

            lblpdcoDetails.Text = "";
            tblpdco.Visible = false;

          
               
            if (dsData.Tables[0].Rows[0]["applicationType"].ToString() == "2" || dsData.Tables[0].Rows[0]["applicationType"].ToString() == "3")
            {
                tblpdco.Visible = true;
                StringBuilder strinfo = new StringBuilder();
                strinfo.Append("<table>");

                if (dsData.Tables[0].Rows[0]["pdco_securitytype"].ToString() == "1")
                {
                    sec_Ch.Text = "YES";
                    strinfo.Append("<tr><td  style='background-color:#EDEDED;'>Electricity Account Number:</td><td>" + dsData.Tables[0].Rows[0]["pdco_accountNumber"].ToString() + "</td><td  style='background-color:#EDEDED;'>Consumer Name:</td><td>" + dsData.Tables[0].Rows[0]["pdco_accountName"].ToString() + "</td></tr>");

                    ViewState.Add("vpdco_elAccountNo", dsData.Tables[0].Rows[0]["pdco_accountNumber"].ToString());
                }
                if (dsData.Tables[0].Rows[0]["pdco_securitytype"].ToString() == "2")
                {
                    sec_Ch.Text = "NO   " + "&nbsp;--- &nbsp;<a href='"+ GetCurrentFolderUrl() + "" + dsData.Tables[0].Rows[0]["pdco_BankCancelCheque"].ToString() + "' target = '_blank' >View Cancel Cheque</a>";

                    strinfo.Append("<tr><td style='background-color:#EDEDED;'>Bank Account Number:</td><td>" + dsData.Tables[0].Rows[0]["pdco_BankaccountNumber"].ToString() + "</td><td  style='background-color:#EDEDED;'>Bank Account Holder Name:</td><td>" + dsData.Tables[0].Rows[0]["pdco_BankaccountName"].ToString() + "</td></tr>");

                    strinfo.Append("<tr><td  style='background-color:#EDEDED;'>Bank Name:</td><td>" + dsData.Tables[0].Rows[0]["pdco_BankName"].ToString() + "</td><td  style='background-color:#EDEDED;'>Bank IFSC:</td><td>" + dsData.Tables[0].Rows[0]["pdco_BankIfsc"].ToString() + "</td></tr>");

                  
                }


                strinfo.Append("</table>");
                lblpdcoDetails.Text = strinfo.ToString();
            }

           

          

          //  txtOutstandingAmt.Text = dsData.Tables[0].Rows[0]["outStandingBal"].ToString();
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

            
           

            
            toggle("0");
            if (dsData.Tables[0].Rows[0]["applicationStatus"].ToString() == "1")
            {

                toggle("1");

                var approveDate = dsData.Tables[0].Rows[0]["approveDate"].ToString();
                DateTime parsedDate;
                string formattedDate;
                if (DateTime.TryParse(approveDate, out parsedDate))
                {
                    // Display in dd-MM-yy format
                     formattedDate = parsedDate.ToString("dd-MM-yyyy"); 

                    lblstatus.Text = "Application Submitted By Subdivision on <br /><b>" + formattedDate +"</b><br/>Amount Verified By Subdivision <br />Rs.<b> " + dsData.Tables[0].Rows[0]["ref_BankAmmountBySDO"].ToString() +"/-</b>";


                }
                
                
               
                action2.Visible = true;
               
            }
           

         

            if (dsData.Tables[0].Rows[0]["isOwner"].ToString() == "0")
            {
                String strFiles = "&nbsp;&nbsp;|&nbsp;&nbsp;<a href='" + GetCurrentFolderUrl() + "" + dsData.Tables[0].Rows[0]["idpath"].ToString() + "' target='_blank'> ID Card</a>&nbsp;&nbsp;|&nbsp;&nbsp;";

                strFiles = strFiles + "<a href='"+ GetCurrentFolderUrl() + "" + dsData.Tables[0].Rows[0]["dcpath"].ToString() + "' target='_blank'> Death Certificate</a>&nbsp;&nbsp; |&nbsp;&nbsp;";

                strFiles = strFiles + "<a href='"+ GetCurrentFolderUrl() + "" + dsData.Tables[0].Rows[0]["fdpath"].ToString() + "' target='_blank'> Affedevit Of Legel Heir</a>&nbsp;&nbsp; ";
                lbldoc.Text = strFiles.ToString();

              


            }
            else
            {
                lbldoc.Text = "";
            }

            if (dsData.Tables[0].Rows[0]["ref_BankChequeNoByXen"].ToString() != "")
            {
                txtROS_Bank_Ch.Text = dsData.Tables[0].Rows[0]["ref_BankChequeNoByXen"].ToString();
                txtROS_Bank_Amount.Text = dsData.Tables[0].Rows[0]["ref_BankAmountByXen"].ToString();

                Certificate.Text = "<a href='" + GetCurrentFolderUrl() + "" + dsData.Tables[0].Rows[0]["ref_cerByXen"].ToString() + "' target='_blank'> Certificate</a>";

                fileCertificate.Enabled = false;
                txtROS_Bank_Ch.Enabled = false;
                txtROS_Bank_Amount.Enabled = false;
                btnSave.Visible = false;
            }
            else
            {
                txtROS_Bank_Ch.Text = "";
                txtROS_Bank_Amount.Text = "";
                txtROS_Bank_Ch.Enabled = true;
                txtROS_Bank_Amount.Enabled = true;
                btnSave.Visible = true;
            }




        }


    }

   
   
    public String GetCurrentFolderUrl()
    {
        // Get the current URL
        string fullUrl = Request.RawUrl.ToString();

        // Remove the filename from the URL (everything after the last '/')
        string folderUrl = fullUrl.Substring(0, fullUrl.LastIndexOf('/'));

        return folderUrl.ToString();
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
            lbltread.Text = strData.ToString();

        }
        catch (Exception ex)
        { lbltread.Text = ""; }


    }



    protected void btnsearch_Click(object sender, EventArgs e)
    {
        loadNDAApplications(ddlSubdivision.SelectedValue, ddlStatus.SelectedValue);

    }
   
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (txtROS_Bank_Ch.Text =="" || txtROS_Bank_Amount.Text == "" || fileCertificate.PostedFile.FileName.ToString()=="")
        {
            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "Please Enter Cheque No / Amount / Certificate.";
            pnlModal.Style["display"] = "flex";
            return;
        }
        //start to upload

        if (fileCertificate.PostedFile.ContentLength > 500 * 1024)
        {
            //lblMessage.Text = "File size should be less than 500 KB.";
            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "File size should be less than 500 KB.";
            pnlModal.Style["display"] = "flex";
            return;
        }
        // Check file type
        string[] allowedFileTypes = { "pdf", "jpeg", "jpg", "png", "gif" };
        string fileExtension = System.IO.Path.GetExtension(fileCertificate.PostedFile.FileName).ToLower().Substring(1); // Get file extension without dot

        if (!allowedFileTypes.Contains(fileExtension))
        {
           
            btnClosemeonly.Visible = true;
            btnCloseModal.Visible = false;
            lblAlertInfo.Text = "Only PDF, JPEG, PNG, and GIF files are allowed.";
            pnlModal.Style["display"] = "flex";
            return;
        }

        string folderPath = Server.MapPath("~/ApplyNew/NPR_CER/" + ViewState["rID"].ToString() + "");
        //string folderPath = Server.MapPath("~/Apply/BankGurantee/" + Session["vendorID"].ToString() + "");
        // Create the folder if it doesn't exist
        if (!Directory.Exists(folderPath))
        {
            Directory.CreateDirectory(folderPath);
        }

        // Get the file name and save the file to the folder
        string fileName = Path.GetFileName(fileCertificate.PostedFile.FileName);
        String fpath = "/ApplyNew/NPR_CER/" + ViewState["rID"].ToString();
        fpath = fpath + "/" + fileName;

        string filePath = Path.Combine(folderPath, fileName);
        string[] files = Directory.GetFiles(folderPath);

        // Loop through and delete each file
        foreach (string file in files)
        {
            File.Delete(file);
        }
        // Save the file to the specified path
        fileCertificate.SaveAs(filePath);




        SqlConnection conGCRT = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        SqlParameter[] Params =
         {
                new SqlParameter("@id",ViewState["rID"].ToString()),
                 new SqlParameter("@ref_BankChequeNoByXen",txtROS_Bank_Ch.Text),
                  new SqlParameter("@ref_CerByXen",fpath),
                  new SqlParameter("@ref_BankAmountByXen",txtROS_Bank_Amount.Text)
            };

        //string Databasename = context.Session["Databasename"].ToString();
        //con = new SqlConnection(Databasename);
        Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(conGCRT, CommandType.StoredProcedure, "UpdateChequeDetailsByXen", Params));


        //alert to customer for confirmattion
        String mobileNo = "";
        if (lblAppMobile.Text != "")
        { mobileNo = lblAppMobile.Text.Trim(); }
        else
        { mobileNo = txtCustomerMobile.Text.Trim(); }
        String textmessage = "Dear Applicant, Your Application No " + lblAppnumber.Text.ToString() + " for Refund of security has been Approved-DHBVNL";
        String resSMS = SendSMS_NDC(mobileNo, textmessage, "1407173883967946712");



        btnClosemeonly.Visible = false;
        btnCloseModal.Visible = true;
        lblAlertInfo.Text = "Application Details Has been Updated!";
        pnlModal.Style["display"] = "flex";
    }

    private string ConvertDateToMMDDYY(string cdate)
    {
        string[] dateParts = cdate.Split('-');
        if (dateParts.Length == 3)
        {
            string day = dateParts[0];    // dd
            string month = dateParts[1];  // MM
            string year = dateParts[2];   // yyyy

            // Return the formatted date in MM/dd/yyyy format
            return month + "/" + day + "/" + year;// MM

        }
        else
        { return DateTime.Now.ToShortDateString(); }

    }
    

    protected void btnCloseModal_Click(object sender, EventArgs e)
    {
        // Hide the modal by setting the panel's display to none
        pnlModal.Style["display"] = "none";
        Response.Redirect("ROSApplications.aspx");
    }

    protected void btnClosemeonly_Click(object sender, EventArgs e)
    {
        // Hide the modal by setting the panel's display to none
        pnlModal.Style["display"] = "none";
        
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


}


