using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;

public partial class HEPC : System.Web.UI.Page
{


    //protected void Page_Load(object sender, EventArgs e)
    //{
    //    if (!Page.IsPostBack)
    //    {
    //        if (Request.Form["requestType"] != null)
    //        {

    //            if (Request.Form["requestType"] == "new" || Request.Form["requestType"] == "reApply")
    //            {
    //                hdnAction.Value = Convert.ToString(Request.Form["requestType"]);
    //                if (Convert.ToString(Request["projectid"]) != "")
    //                {
    //                    hdnHEPCProjectID.Value = Request["projectid"].ToString();
    //                    lblMess.Text = "projectid: " + Request["projectid"].ToString();
    //                }

    //                if (Convert.ToString(Request["serviceid"]) != "")
    //                {
    //                    hdnHEPCServiceID.Value = Request["serviceid"].ToString();
    //                    lblMess.Text += "serviceid: " + Request["serviceid"].ToString();
    //                }

    //                if (Request["cafpin"] != null)
    //                {
    //                    hdnCafPin.Value = Request["cafpin"].ToString();
    //                    lblMess.Text += "cafpin: " + Request["cafpin"].ToString();
    //                }

    //                if (Request["uname"] != null)
    //                {
    //                    hdnHEPCApplicantname.Value = Request["uname"].ToString();
    //                }

    //                if (Request["address"] != null)
    //                {
    //                    hdnHEPCAddress.Value = Request["address"].ToString();
    //                }

    //                if (Request["mobile"] != null)
    //                {
    //                    hdnHEPCMobile.Value = Request["mobile"].ToString();
    //                }

    //                if (Request["useremail"] != null)
    //                {
    //                    hdnHEPCApplicationemail.Value = Request["useremail"].ToString();
    //                }

    //                if (Request["projectserviceid"] != null)
    //                {
    //                    hdnHEPCProjectID_ServiceID.Value = Request["projectserviceid"].ToString();
    //                    lblMess.Text += "projectserviceid: " + Request["projectserviceid"].ToString();
    //                }

    //                if (Request["aadhar_number"] != null)
    //                {
    //                    hdnHEPCAadharNo.Value = Request["aadhar_number"].ToString();
    //                }

    //                if (Request["city"] != null)
    //                {
    //                    hdnHEPCCity.Value = Request["city"].ToString();
    //                }
    //                if (Convert.ToString(Request["serviceid"]) == "04b2a851-70f2-4223-982e-3982f6f63ea4" || Convert.ToString(Request["serviceid"]) == "71866fad-2959-447a-93bd-bd94dab54dd0")
    //                {
    //                    ddlNewConnReConn.Items.RemoveAt(0);
    //                }
    //                else
    //                {
    //                    ddlNewConnReConn.Value = "1";
    //                    ddlNewConnReConn.Disabled = true;
    //                }

    //            }
    //            else if (Request.Form["requestType"] == "track")
    //            {
    //                if (Request["projectid"] != null && Request["serviceid"] != null)
    //                {

    //                    string applicationnumber = checkHEPCConnection(Request["projectid"].ToString(), Request["serviceid"].ToString(), "");
    //                    if (applicationnumber != null && applicationnumber != "")
    //                    {

    //                        if (applicationnumber != "")
    //                        {
    //                            string ANumber = applicationnumber.Split('_')[0];
    //                            int circle = Convert.ToInt32(applicationnumber.Split('_')[1]);
    //                            if (circle <= 110)
    //                                Response.Redirect("ConnectionConsumerDashBoardHEPC.aspx?Type=1&t=uh&projectid=" + Request["projectid"].ToString() + "&ApplicationNo=" + ANumber);
    //                            else
    //                                Response.Redirect("ConnectionConsumerDashBoardHEPC.aspx?Type=1&t=dh&projectid=" + Request["projectid"].ToString() + "&ApplicationNo=" + ANumber);


    //                        }
    //                    }

    //                }
    //            }


    //        }
    //        //else
    //        //{

    //        //    hdnAction.Value = "reApply";

    //        //    hdnHEPCProjectID.Value = "3ceda6ae-d64d-49bc-acda-ea50ff619b68";

    //        //    hdnHEPCServiceID.Value = "57fa837c-0897-4c7a-8225-74323823c890";

    //        //    hdnCafPin.Value = "3687991199";

    //        //    hdnHEPCProjectID_ServiceID.Value = "58ca644f-48c6-41fb-998d-dc67944a8bbc";
    //        //}


    //    }

    //}


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            //string response = Request.Form["requestType"].ToString()+ " rejy: "+ Request["projectid"].ToString();
            // lblMess.Text = response;
            //if (Request.QueryString["requestType"] == "track")

            //if (Request.QueryString["requestType"] == "track")
            if (Request.QueryString["projectid"] != null && Request.QueryString["serviceid"] != null)
            {

                //string applicationnumber ="" ; 
				string applicationnumber =checkHEPCConnection(Request["projectid"].ToString(), Request["serviceid"].ToString(), Request["cafpin"].ToString());
                
				if (Request.QueryString["requestType"] == "track" || Convert.ToString(Request["serviceid"]) == "32d7ff3c-4347-4dc9-b558-65853108610f" || Convert.ToString(Request["serviceid"]) == "ac042b18-6c28-44a9-aea3-5a841b5a01be" || Convert.ToString(Request["serviceid"]) == "8ff2374e-2d60-4d12-9aae-e9d89a4916d3" || Convert.ToString(Request["serviceid"]) == "0577cfbb-77e3-4022-8b13-ec100e7094e0")
                {

                    if ((applicationnumber != "") )
                    {
                        string ANumber = applicationnumber.Split('_')[0];
                        int circle = Convert.ToInt32(applicationnumber.Split('_')[1]);
						int DiscardStatus = Convert.ToInt32(applicationnumber.Split('_')[2]);   //jsy
						
                        if ((circle <= 110) && (DiscardStatus != 1))
                            Response.Redirect("ConnectionConsumerDashBoardHEPC.aspx?Type=1&t=uh&projectid=" + Request["projectid"].ToString() + "&ApplicationNo=" + ANumber);
                        else if ((circle > 110) && (DiscardStatus != 1))  //jsy
                            Response.Redirect("ConnectionConsumerDashBoardHEPC.aspx?Type=1&t=dh&projectid=" + Request["projectid"].ToString() + "&ApplicationNo=" + ANumber);


                    }

                    else
                    {
                        if (Convert.ToString(Request["projectid"]) != "")
                        {
                            hdnHEPCProjectID.Value = Request.QueryString["projectid"].ToString(); ;
                        }

                        if (Convert.ToString(Request["serviceid"]) != "")
                        {
                            hdnHEPCServiceID.Value = Request.QueryString["serviceid"].ToString();
                        }

                        if (Request["cafpin"] != null)
                        {
                            hdnCafPin.Value = Request.QueryString["cafpin"].ToString();
                        }

                        if (Request["uname"] != null)
                        {
                            hdnHEPCApplicantname.Value = Request.QueryString["uname"].ToString();
                        }

                        if (Request["address"] != null)
                        {
                            hdnHEPCAddress.Value = Request.QueryString["address"].ToString();
                        }

                        if (Request["mobile"] != null)
                        {
                            hdnHEPCMobile.Value = Request.QueryString["mobile"].ToString();
                        }

                        if (Request["useremail"] != null)
                        {
                            hdnHEPCApplicationemail.Value = Request.QueryString["useremail"].ToString();
                        }

                        if (Request["projectserviceid"] != null)
                        {
                            hdnHEPCProjectID_ServiceID.Value = Request.QueryString["projectserviceid"].ToString();
                        }

                        if (Request["aadhar_number"] != null)
                        {
                            hdnHEPCAadharNo.Value = Request.QueryString["aadhar_number"].ToString();
                        }

                        if (Request["city"] != null)
                        {
                            hdnHEPCCity.Value = Request.QueryString["city"].ToString();
                        }

                        hdnAction.Value = Convert.ToString(Request.QueryString["requestType"]);
                        if (Convert.ToString(Request["serviceid"]) == "04b2a851-70f2-4223-982e-3982f6f63ea4" || Convert.ToString(Request["serviceid"]) == "71866fad-2959-447a-93bd-bd94dab54dd0")
                        {
                            ddlNewConnReConn.Items.RemoveAt(0);
                        }
                        ///Reconnection HEPC Services

                        else if (Convert.ToString(Request["serviceid"]) == "88aadb31-3f6f-4f89-b39b-20478a0428ea")
                        {

                            ddlNewConnReConn.Value = "2";
                            ddlNewConnReConn.Disabled = true;
                        }

                            ///EOL HEPC Services

                        else if (Convert.ToString(Request["serviceid"]) == "fb721b52-b0ec-460d-820e-05b741f6c34b")
                        {

                            ddlNewConnReConn.Value = "3";
                            ddlNewConnReConn.Disabled = true;
                        }
                        ///ROL HEPC Services
                        else if (Convert.ToString(Request["serviceid"]) == "c0347070-4fb8-4d5b-ae26-b05ee70fe6c4")
                        {

                            ddlNewConnReConn.Value = "4";
                            ddlNewConnReConn.Disabled = true;
                        }

                             ///Change of Name HEPC Services
                        else if (Convert.ToString(Request["serviceid"]) == "bf577a2d-2a9e-4039-9cec-1b5bd17bc079")
                        {

                            ddlNewConnReConn.Value = "5";
                            ddlNewConnReConn.Disabled = true;
                        }

                        else
                        {
                            ddlNewConnReConn.Value = "1";
                            ddlNewConnReConn.Disabled = true;
                        }
                    }
                }
                else
                {
                    if (Convert.ToString(Request["projectid"]) != "")
                    {
                        hdnHEPCProjectID.Value = Request.QueryString["projectid"].ToString(); ;
                    }

                    if (Convert.ToString(Request["serviceid"]) != "")
                    {
                        hdnHEPCServiceID.Value = Request.QueryString["serviceid"].ToString();
                    }

                    if (Request["cafpin"] != null)
                    {
                        hdnCafPin.Value = Request.QueryString["cafpin"].ToString();
                    }

                    if (Request["uname"] != null)
                    {
                        hdnHEPCApplicantname.Value = Request.QueryString["uname"].ToString();
                    }

                    if (Request["address"] != null)
                    {
                        hdnHEPCAddress.Value = Request.QueryString["address"].ToString();
                    }

                    if (Request["mobile"] != null)
                    {
                        hdnHEPCMobile.Value = Request.QueryString["mobile"].ToString();
                    }

                    if (Request["useremail"] != null)
                    {
                        hdnHEPCApplicationemail.Value = Request.QueryString["useremail"].ToString();
                    }

                    if (Request["projectserviceid"] != null)
                    {
                        hdnHEPCProjectID_ServiceID.Value = Request.QueryString["projectserviceid"].ToString();
                    }

                    if (Request["aadhar_number"] != null)
                    {
                        hdnHEPCAadharNo.Value = Request.QueryString["aadhar_number"].ToString();
                    }

                    if (Request["city"] != null)
                    {
                        hdnHEPCCity.Value = Request.QueryString["city"].ToString();
                    }

                    hdnAction.Value = Convert.ToString(Request.QueryString["requestType"]);
                    if (Convert.ToString(Request["serviceid"]) == "04b2a851-70f2-4223-982e-3982f6f63ea4" || Convert.ToString(Request["serviceid"]) == "71866fad-2959-447a-93bd-bd94dab54dd0")
                    {
                        ddlNewConnReConn.Items.RemoveAt(0);
                    }
                    ///Reconnection HEPC Services

                    else if (Convert.ToString(Request["serviceid"]) == "88aadb31-3f6f-4f89-b39b-20478a0428ea")
                    {

                        ddlNewConnReConn.Value = "2";
                        ddlNewConnReConn.Disabled = true;
                    }

                        ///EOL HEPC Services

                    else if (Convert.ToString(Request["serviceid"]) == "fb721b52-b0ec-460d-820e-05b741f6c34b")
                    {

                        ddlNewConnReConn.Value = "3";
                        ddlNewConnReConn.Disabled = true;
                    }
                    ///ROL HEPC Services
                    else if (Convert.ToString(Request["serviceid"]) == "c0347070-4fb8-4d5b-ae26-b05ee70fe6c4")
                    {

                        ddlNewConnReConn.Value = "4";
                        ddlNewConnReConn.Disabled = true;
                    }

                         ///Change of Name HEPC Services
                    else if (Convert.ToString(Request["serviceid"]) == "bf577a2d-2a9e-4039-9cec-1b5bd17bc079")
                    {

                        ddlNewConnReConn.Value = "5";
                        ddlNewConnReConn.Disabled = true;
                    }

                    else
                    {
                        ddlNewConnReConn.Value = "1";
                        ddlNewConnReConn.Disabled = true;
                    }

                }




            }


            else
            {
                if (Request.QueryString["ApnaCSC"] != null)
                {
                    string url = Decrypt3DES(Convert.ToString(Request.QueryString["ApnaCSC"]), "UhDh@cSc");
                    string[] nexllevel = url.Split('&');
                    string[] nexllevel1 = nexllevel[0].Split('=');
                    Session["vid"] = nexllevel1[1];
                    hdVid.Value = Convert.ToString(Session["vid"]);
                }
                if (Request.Form["Name"] == null)
                {


                }
                else
                {
                    string Name = Request.Form["Name"].ToString();

                    //  string type = Request.Form["type"].ToString();

                    inpApplicantName.Value = Name;



                }
                if (Request.Form["email_address"] == null)
                {


                }
                else
                {
                    string EmailId = Request.Form["email_address"].ToString();
                    inpEmailID.Value = EmailId;
                }
                if (Request.Form["mobile_no"] == null)
                {


                }
                else
                {
                    string MobileNumber = Request.Form["mobile_no"].ToString();
                    txtTelephonePermanent.Value = MobileNumber;
                }

            }


        }

    }
    public string Decrypt3DES(string autoLoginParameterValue, string PrivateKey)
    {
        DESCryptoServiceProvider DES = new DESCryptoServiceProvider();
        DES.Key = Encoding.UTF8.GetBytes(PrivateKey); DES.Mode = CipherMode.ECB;
        DES.Padding = PaddingMode.Zeros; ICryptoTransform DESDecrypt = DES.CreateDecryptor();
        byte[] Buffer = Convert.FromBase64String(autoLoginParameterValue);
        return UTF8Encoding.UTF8.GetString(DESDecrypt.TransformFinalBlock(Buffer, 0, Buffer.Length));
    }

    public string checkHEPCConnection(string projectID, string serviceID, string cafpin)
    {
        DataSet dsData;

        SqlConnection con = new SqlConnection();

        //if (serviceID == "82924c69-73fc-4071-a2a9-45e8e4fa20c5" || serviceID == "0577cfbb-77e3-4022-8b13-ec100e7094e0" || serviceID == "71866fad-2959-447a-93bd-bd94dab54dd0" || serviceID == "553240db-9c19-45c8-b63a-beb3e6a1df41" || serviceID == "ac042b18-6c28-44a9-aea3-5a841b5a01be")
        //{
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
        //}

        //else if (serviceID == "363ecdcf-90ee-4700-9fe4-9a73081517b3" || serviceID == "57fa837c-0897-4c7a-8225-74323823c890" || serviceID == "04b2a851-70f2-4223-982e-3982f6f63ea4" || serviceID == "b4bfdc90-c1cc-44f6-9a8d-35317930b58f" || serviceID== "32d7ff3c-4347-4dc9-b558-65853108610f")
        //{
        //    con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        //}

        string applicationnumber = string.Empty;
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }


            if (serviceID == "32d7ff3c-4347-4dc9-b558-65853108610f")
            {

                serviceID = "b4bfdc90-c1cc-44f6-9a8d-35317930b58f";
            }
            else if (serviceID == "ac042b18-6c28-44a9-aea3-5a841b5a01be")
            {

                serviceID = "553240db-9c19-45c8-b63a-beb3e6a1df41";
            }
            else if (serviceID == "2d8fd723-bff1-4332-bbae-0d6ed600dd77")
            {

                serviceID = "fb721b52-b0ec-460d-820e-05b741f6c34b";

            }


            SqlParameter[] Params = 
            { 
                new SqlParameter("@PROJECTID",projectID),
                new SqlParameter("@SERVICEID",serviceID),
                      new SqlParameter("@cafpin",cafpin)
            };



            dsData = new System.Data.DataSet();

            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ApplicationNumber,CircleCode,DiscardConnectionStatus from ApplicationForm where HEPCServiceID=@SERVICEID and HEPCProjectID=@PROJECTID and HEPC_CAFPin =@cafpin  order by id desc", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (dsData.Tables[0].Rows.Count > 0)
            {

                //applicationnumber = Convert.ToString(dsData.Tables[0].Rows[0][0]) + "_" + Convert.ToString(dsData.Tables[0].Rows[0][1]);
				applicationnumber = Convert.ToString(dsData.Tables[0].Rows[0][0]) + "_" + Convert.ToString(dsData.Tables[0].Rows[0][1])+ "_" + Convert.ToString(dsData.Tables[0].Rows[0][2]);   //jsy
            }
            else
            {
                applicationnumber = "";
            }
        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
        return applicationnumber;

    }

    //public string checkHEPCConnection(string projectID, string serviceID, string PServiceID)
    //{
    //    DataSet dsData;

    //    SqlConnection con = new SqlConnection();

    //    if (serviceID == "82924c69-73fc-4071-a2a9-45e8e4fa20c5" || serviceID == "0577cfbb-77e3-4022-8b13-ec100e7094e0" || serviceID == "71866fad-2959-447a-93bd-bd94dab54dd0")
    //    {
    //        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
    //    }

    //    else if (serviceID == "363ecdcf-90ee-4700-9fe4-9a73081517b3" || serviceID == "57fa837c-0897-4c7a-8225-74323823c890" || serviceID == "04b2a851-70f2-4223-982e-3982f6f63ea4")
    //    {
    //        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
    //    }

    //    string applicationnumber = string.Empty;
    //    try
    //    {
    //        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //        {
    //            con.Open();
    //        }

    //        SqlParameter[] Params = 
    //        { 
    //            new SqlParameter("@PROJECTID",projectID),
    //            new SqlParameter("@SERVICEID",serviceID)
    //        };
    //        dsData = new System.Data.DataSet();

    //        dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ApplicationNumber,CircleCode from ApplicationForm where HEPCServiceID=@SERVICEID and HEPCProjectID=@PROJECTID  union all select ApplicationNumber,CircleCode from ApplicationForm where HEPCServiceID=@SERVICEID and HEPCProjectID=@PROJECTID ", Params);

    //        if (dsData.Tables[0].Rows.Count > 0)
    //        {

    //            applicationnumber = Convert.ToString(dsData.Tables[0].Rows[0][0]) + "_" + Convert.ToString(dsData.Tables[0].Rows[0][1]);
    //        }
    //        else
    //        {
    //            applicationnumber = "";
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
    //    return applicationnumber;

    //}
}