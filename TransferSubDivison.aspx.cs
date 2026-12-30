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
using System.Collections.Specialized;
using uploadimage;

public partial class NewConnectionStatusRpt : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;
    static HttpWebRequest request;
    static String username = "username";
    static String password = "password";
    static String senderid = "senderid";
    static String message = "message";
    static String mobileNo = "9856XXXXX";
    static String scheduledTime = "20110819 13:26:00";
    static Stream dataStream;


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
                BindCircleSubDiv();
                BindSubdivisionFrom(0, Convert.ToInt32(hdnSubDivisionCode.Value));
                BindSubdivisionTo(0);
            }
            else
            {
                //BindCircleSubDiv();
            }
            if (hdnType.Value == "16")
            {
                A1.Visible = false;
                lnkHome.HRef = "javascript:void(0)";
            }
            else
            {
                A1.Visible = true;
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

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }


    public void BindCircleSubDiv()
    {
        try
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
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircleNew.DataSource = dsData.Tables[0];
                ddlCircleNew.DataValueField = "CircleOffice";
                ddlCircleNew.DataTextField = "fsCircleName";
                ddlCircleNew.DataBind();
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15")
                {
                    ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
                
            }

            if (Session["OfficeType"].ToString() == "3")
            {
                ddlCircleNew.Enabled = false;
            }
            else
            {
                ddlCircleNew.Enabled = true;
            }

            BindSubdivisionFrom(0, Convert.ToInt32(hdnSubDivisionCode.Value));
            BindSubdivisionTo(0);

        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }


    public void BindSubdivisionFrom(int CircleCode, int Subdivcode)
    {
        try
        {
            CircleCode = Convert.ToInt32(ddlCircleNew.SelectedValue);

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



            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@CircleCode",CircleCode),
                                             new SqlParameter("@SubDivCode",Subdivcode)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByCircleCodeForTransferSubdivisonFrom", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlSubDivisionFrom.DataSource = dsData.Tables[0];
                ddlSubDivisionFrom.DataValueField = "fanSubDivCode";
                ddlSubDivisionFrom.DataTextField = "fsSubDivName";
                ddlSubDivisionFrom.DataBind();
            }

            else
            {
                ddlSubDivisionFrom.Items.Insert(0, new ListItem("ALL", "0"));
            }

            if (Session["OfficeType"].ToString() == "3")
            {
                ddlSubDivisionFrom.Enabled = false;
            }
            else
            {
                ddlSubDivisionFrom.Items.Insert(0, new ListItem("ALL", "0"));
                ddlSubDivisionFrom.Enabled = true;
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }


    public void BindSubdivisionTo(int CircleCode)
    {
        try
        {
            CircleCode = Convert.ToInt32(ddlCircleNew.SelectedValue);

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



            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@CircleCode",CircleCode)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByCircleCodeForTransferSubdivison", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {

                ddlSubDivisionTo.DataSource = dsData.Tables[0];
                ddlSubDivisionTo.DataValueField = "fanSubDivCode";
                ddlSubDivisionTo.DataTextField = "fsSubDivName";
                ddlSubDivisionTo.DataBind();
                ddlSubDivisionTo.Items.Insert(0, new ListItem("ALL", "0"));
            }

            else
            {
                ddlSubDivisionTo.Items.Insert(0, new ListItem("ALL", "0"));
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }

    protected void ddlCircleNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindSubdivisionFrom(CircleID, Convert.ToInt32(hdnSubDivisionCode.Value));
        BindSubdivisionTo(CircleID);

    }
    protected void ddlSubDivisionFrom_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void ddlSubDivisionTo_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void btnupdatesubdivison_Click(object sender, EventArgs e)
    {

        string message = string.Empty;
        DataSet dsData = new DataSet();

        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            if (Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
                HttpContext.Current.Session["Databasename"] = "cnnew";

                

                SqlParameter[] Params =  { 
                                             new SqlParameter("@circleid",ddlCircleNew.SelectedValue) ,
                                             new SqlParameter("@fromsubdiv",ddlSubDivisionFrom.SelectedValue) ,
                                             new SqlParameter("@tosubdiv",ddlSubDivisionTo.SelectedValue) ,
                                             new SqlParameter("@applicationnumber",txtApplicationNumber.Text)
                                           
                                         };
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "TransferToNewSubdivisionLAt", Params);

            }
            else if (Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
                HttpContext.Current.Session["Databasename"] = "cnnewdh";

                int check = 1;
                if (FileUpload.HasFile == false)
                {


                    check = 0;
                }
                else
                {

                    string extension = System.IO.Path.GetExtension(FileUpload.FileName);

                    if (extension == ".jpg" || extension == ".jpeg" || extension == ".png" || extension == ".pdf" || extension == ".PDF" || extension == ".gif" || extension == ".JPG" || extension == ".JPEG" || extension != ".PNG" || extension == ".GIF")
                    {

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Only .jpg,.png,.jpeg,.gif,.pdf Files are allowed.');", true);


                        return;
                    }
                    if (FileUpload.FileBytes.Length > 1048576)
                    {

                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('File size must be less than 1 Mb ');", true);
                        return;
                    }



                }

                SqlParameter[] Params =  { 
                                             new SqlParameter("@circleid",ddlCircleNew.SelectedValue) ,
                                             new SqlParameter("@fromsubdiv",ddlSubDivisionFrom.SelectedValue) ,
                                             new SqlParameter("@tosubdiv",ddlSubDivisionTo.SelectedValue) ,
                                             new SqlParameter("@applicationnumber",txtApplicationNumber.Text),
                                              new SqlParameter("@check",check)
                                           
                                         };

                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "TransferToNewSubdivisionLAt", Params);
            }

            dbConnection.Dispose(con);

            if (dsData.Tables[0].Rows.Count > 0)
            {
                if (dsData.Tables[0].Rows[0]["ischeck"].ToString() == "0")
                {
                    lblFileUpload.Visible = true;
                    FileUpload.Visible = true;

                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('please upload Transfer order.');", true);

                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowDiv", "document.getElementById('tdupTO').style.display=''", true);


                }
                else if (dsData.Tables[0].Rows[0]["ischeck"].ToString() == "-1")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Application number cannot be transferred on same day.');", true);
                }
                else if (dsData.Tables[0].Rows[0]["ischeck"].ToString() == "-2")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Application number can be transferred within same apply month.');", true);
                }

                else if (dsData.Tables[0].Rows[0]["IsAlreadyTransfer"].ToString() != "0")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Application number has been already transferred.');", true);
                }

                else
                {
                    if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "0")
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Application cannot be transferred at this stage.');", true);
                    }
                    else if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "1")
                    {
                        if (FileUpload.HasFile == true)
                        {
                            string extension = System.IO.Path.GetExtension(FileUpload.FileName).ToLower();
                            int length = FileUpload.PostedFile.ContentLength;

                            byte[] imgbyte = new byte[length];

                            HttpPostedFile image = FileUpload.PostedFile;
                            image.InputStream.Read(imgbyte, 0, length);
                            string name = FileUpload.FileName + "-" + dsData.Tables[0].Rows[0]["ID"].ToString() + "-79-Transfer Order-Transfer Order";
                            string ContentType;


                            switch (extension) { case ".jpg":ContentType = "image/jpeg"; break; case ".jpeg": ContentType = "image/jpeg"; break; case ".png": ContentType = "image/png"; break; case ".gif": ContentType = "image/gif"; break; default:ContentType = "application/pdf"; break; }


                            using (var stream = new MemoryStream(imgbyte))
                            using (var client = new WebClient())
                            {
                                var files = new[]
    {
        new UploadFile
        {
            Name = "image",
            Filename = name,
            ContentType =ContentType,
            Stream = stream
        }
    };
                                var result = uploadimage.WebClientExtensions.UploadFiles(client, "https://econnection.dhbvn.org.in/uploadimage.ashx", files, new NameValueCollection());
                                //Console.WriteLine(Encoding.Default.GetString(result));
                            }

                        }



                        request = (HttpWebRequest)WebRequest.Create("http://msdgweb.mgov.gov.in/esms/sendsmsrequest");
                        request.ProtocolVersion = HttpVersion.Version10;
                        //((HttpWebRequest)request).UserAgent = ".NET Framework Example Client";
                        ((HttpWebRequest)request).UserAgent = "Mozilla/4.0 (compatible; MSIE 5.0; Windows 98; DigExt)";
                        request.Method = "POST";
                        username = ConfigurationManager.AppSettings["smsusername"].ToString();
                        password = ConfigurationManager.AppSettings["smspassword"].ToString();
                        senderid = ConfigurationManager.AppSettings["sender"].ToString();
                        mobileNo = dsData.Tables[0].Rows[0]["MobileNumber"].ToString();
                        message = "Application number " + dsData.Tables[0].Rows[0]["OldApplicationNumber"].ToString() + " has successfully transferred from subdivision  " + dsData.Tables[0].Rows[0]["FromSubdivName"].ToString() + " to subdivision  " + dsData.Tables[0].Rows[0]["SubDivName"].ToString() + "  with new generated application number  " + dsData.Tables[0].Rows[0]["NewApplicationNumber"].ToString() + ". ";
                        request = (HttpWebRequest)WebRequest.Create("http://121.241.247.144:7501/failsafe/HttpLink?aid=" + username + "&pin=" + password + "&mnumber=" + mobileNo + "&message=" + message + "&signature=UHBVNL");
                        request.ProtocolVersion = HttpVersion.Version10;
                        ((HttpWebRequest)request).UserAgent = "Mozilla/4.0 (compatible; MSIE 5.0; Windows 98; DigExt)";
                        request.Method = "POST";
                        WebResponse response = ((HttpWebRequest)request).GetResponse();
                        StreamReader streamReader = new StreamReader(response.GetResponseStream());
                        string sTransLatedText = streamReader.ReadToEnd();
                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('" + message + "');", true);
                    }

                    else if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "2")
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Duplicate record found for this application number.');", true);
                    }
                }

            }

        }

        catch (Exception ex)
        {

            dbConnection.Dispose(con);
        }
        


    }

    //protected void btnupdatesubdivison_Click(object sender, EventArgs e)
    //{
    //    string message = string.Empty;
    //    try
    //    {
    //        if (Session["AreaType"].ToString() == "1")
    //        {
    //            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    //            con = new SqlConnection(Databasename);
    //        }
    //        else if (Session["AreaType"].ToString() == "2")
    //        {
    //            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
    //            con = new SqlConnection(Databasename);
    //        }


    //        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //            con.Open();

    //        SqlParameter[] Params =  { 
    //                                         new SqlParameter("@circleid",ddlCircleNew.SelectedValue) ,
    //                                         new SqlParameter("@fromsubdiv",ddlSubDivisionFrom.SelectedValue) ,
    //                                         new SqlParameter("@tosubdiv",ddlSubDivisionTo.SelectedValue) ,
    //                                         new SqlParameter("@applicationnumber",txtApplicationNumber.Text)
    //                                     };
    //        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "TransferToNewSubdivision", Params);

    //        if (dsData.Tables[0].Rows.Count > 0)
    //        {
    //            if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "0")
    //            {
    //                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('No record found for this application number.');", true);
    //            }
    //            else if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "1")
    //            {
    //                request = (HttpWebRequest)WebRequest.Create("http://msdgweb.mgov.gov.in/esms/sendsmsrequest");
    //                request.ProtocolVersion = HttpVersion.Version10;
    //                //((HttpWebRequest)request).UserAgent = ".NET Framework Example Client";
    //                ((HttpWebRequest)request).UserAgent = "Mozilla/4.0 (compatible; MSIE 5.0; Windows 98; DigExt)";
    //                request.Method = "POST";
    //                username = ConfigurationManager.AppSettings["smsusername"].ToString();
    //                password = ConfigurationManager.AppSettings["smspassword"].ToString();
    //                senderid = ConfigurationManager.AppSettings["sender"].ToString();
    //                mobileNo = dsData.Tables[0].Rows[0]["MobileNumber"].ToString();
    //                message = "Application number " + dsData.Tables[0].Rows[0]["OldApplicationNumber"].ToString() + " has successfully transferred from subdivision  " + dsData.Tables[0].Rows[0]["FromSubdivName"].ToString() + " to subdivision  " + dsData.Tables[0].Rows[0]["SubDivName"].ToString() + "  with new generated application number  " + dsData.Tables[0].Rows[0]["NewApplicationNumber"].ToString() + ". ";
    //                request = (HttpWebRequest)WebRequest.Create("http://121.241.247.144:7501/failsafe/HttpLink?aid=" + username + "&pin=" + password + "&mnumber=" + mobileNo + "&message=" + message + "&signature=UHBVNL");
    //                request.ProtocolVersion = HttpVersion.Version10;
    //                ((HttpWebRequest)request).UserAgent = "Mozilla/4.0 (compatible; MSIE 5.0; Windows 98; DigExt)";
    //                request.Method = "POST";
    //                WebResponse response = ((HttpWebRequest)request).GetResponse();
    //                StreamReader streamReader = new StreamReader(response.GetResponseStream());
    //                string sTransLatedText = streamReader.ReadToEnd();
    //                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('" + message + "');", true);
    //            }

    //            else if (dsData.Tables[0].Rows[0]["countApplicationNumber"].ToString() == "2")
    //            {
    //                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Duplicate record found for this application number.');", true);
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {

    //        throw new Exception(ex.ToString());
    //    }
    //    finally
    //    {
    //        con.Close();
    //    }


    //}
 
}