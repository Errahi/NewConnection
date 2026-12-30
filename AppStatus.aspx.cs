using Microsoft.ApplicationBlocks.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using Newtonsoft.Json.Linq;
//using System.Web.UI.WebControls;

using iTextSharp.text;
using iTextSharp.text.pdf;

using DatabaseLayer.Conn;
public partial class AppStatus : System.Web.UI.Page
{
    SqlConnection con = dbConnection.GetConnection();

    protected void Page_Load(object sender, EventArgs e)
    {
        string rawxml = "";
        if (Request.QueryString["AppNo"] != "")
        {
            {
                // DataSet ds=new DataSet();

                SqlParameter[] Params = {
                                            new SqlParameter("@ApplicationNumber", Request.QueryString["AppNo"]),
                                           // new SqlParameter("@Password", password)
                                  };

                DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetApplicationCHS", Params);
                con.Close();


                if (ds != null && ds.Tables[0].Rows.Count > 0)
                {
                    if (ds.Tables[0].Rows[0][0].ToString() != "")
                    {
                        string TypeOfServices = ds.Tables[0].Rows[0]["Type_Of_Service"].ToString();
                        string Subtype_of_Service = ds.Tables[0].Rows[0]["Subtype_of_Service"].ToString();
                        string Status = ds.Tables[0].Rows[0]["Status"].ToString();
                        string Date_Of_Application = ds.Tables[0].Rows[0]["Date_Of_Application"].ToString();
                        string Connection_Type = ds.Tables[0].Rows[0]["Connection_Type"].ToString();
                        string Consumer_Name = ds.Tables[0].Rows[0]["Consumer_Name"].ToString();
                        string Father_Name = ds.Tables[0].Rows[0]["Father_Name"].ToString();
                        string Mobile_Number = ds.Tables[0].Rows[0]["Mobile_Number"].ToString();
                        string Load_in_KW = ds.Tables[0].Rows[0]["Load_in_(KW)"].ToString();
                        string Address = ds.Tables[0].Rows[0]["Address"].ToString();
                        string CurrentStatus = ds.Tables[0].Rows[0]["CurrentStatus"].ToString();
                        string Delay_At = ds.Tables[0].Rows[0]["Delay_At"].ToString();
                        //string Substation = ds.Tables[0].Rows[0]["Substation"].ToString();
                        string Closing_Date = ds.Tables[0].Rows[0]["Closing_Date"].ToString();
                        string Remark = ds.Tables[0].Rows[0]["Remark"].ToString();
                        rawxml = "{\"Status\":\"true\",\"Msg\":\"Success\",\"Response\":{\"TypeOfServices\":\"" + TypeOfServices + "\",\"Subtype_of_Service\":\"" + Subtype_of_Service + "\",\"Status\":\"" + Status + "\", \"Date_Of_Application\":\"" + Date_Of_Application + "\", \"Connection_Type\":\"" + Connection_Type + "\", \"Consumer_Name\":\"" + Consumer_Name + "\", \"Father_Name\":\"" + Father_Name + "\", \"Mobile_Number\":\"" + Mobile_Number + "\", \"Load_in_KW\":\"" + Load_in_KW + "\", \"Address\":\"" + Address + "\", \"CurrentStatus\":\"" + CurrentStatus + "\",\"Delay_At\":\"" + Delay_At + "\",\"Closing_Date\":\"" + Closing_Date + "\",\"Remark\":\"" + Remark + "\"}}";

                    }

                    else
                    {
                        rawxml = "{\"Status\":\"false\",\"Msg\":\"Failure\",\"Response\":{\"no data found\"}";

                    }

                }
                else
                {
                    rawxml = "{\"Status\":\"false\",\"Msg\":\"Failure\",\"Response\":null}";
                }



                HttpResponse response = base.Response;
                response.ContentType = "application/json";
                string ResponseJSON = rawxml;
                Response.Write(ResponseJSON);
            }



        }
    }


protected void RespondWithJSON(string jsonResponse)
    {
        HttpResponse response = base.Response;
        response.ContentType = "application/json";
        response.Write(jsonResponse);
    }
}
