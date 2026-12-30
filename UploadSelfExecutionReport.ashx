<%@ WebHandler Language="C#" Class="UploadSelfExecutionReport" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadSelfExecutionReport : IHttpHandler, System.Web.SessionState.IRequiresSessionState 
{
    
    bool flag = false;
    SqlConnection con = new SqlConnection();
    
    public void ProcessRequest (HttpContext context) {

        try
        {
            context.Response.ContentType = "text/plain";
            // Get Image
            String image = context.Request.Form["result"];
            image = image.Substring(image.IndexOf(',') + 1);


            // Allowed extensions
            String[] allowedExtensions = { ".gif", ".jpg", ".jpeg", ".png", ".pdf" };
            // Get file name
            String filename = context.Request.Form["name"].ToString();
            String ID = filename.Split('-')[1].Replace(" ", "");
            String Reason = "";
            String DocName = "";
            if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 50 || Convert.ToInt32(filename.Split('-')[2].ToString()) == 51)
            {
                Reason = filename.Split('-')[3];
                DocName = filename.Split('-')[4];
            }

            //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
            String serverPath = "";
            String FileName = filename.Split('-')[0];
            // path to store images
            // Create the directory if needed...
            if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 1)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Photo/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Photo/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/Photo/" + ID + "/");
            }
            //else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 2)
            //{
            //    if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Sign/" + ID)))
            //    {
            //        System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Sign/" + ID));
            //    }
            //    serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/Sign/" + ID + "/");
            //}
            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 3)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Ownership/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Ownership/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/Ownership/" + ID + "/");
            }
            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 4)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Identity/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Identity/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/Identity/" + ID + "/");
            }
            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 6)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TestReport/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TestReport/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/TestReport/" + ID + "/");
            }


            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 8)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEIFiles/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEIFiles/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEIFiles/" + ID + "/");
            }


            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 101)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/SiteVerificationReport/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/SiteVerificationReport/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/SiteVerificationReport/" + ID + "/");
            }

            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 10)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/RefundOrder/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/RefundOrder/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/RefundOrder/" + ID + "/");
            }

            else
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/SelfExecution/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/SelfExecution/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/SelfExecution/" + ID + "/");
            }
            // Get the file extensions form the file name   
            String fileExtension = System.IO.Path.GetExtension(filename.Split('-')[0]).ToLower();

            if (allowedExtensions.Contains(fileExtension))
            {
                File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
                byte[] bytes = System.Convert.FromBase64String(image);

                string FullPath = string.Empty;

                if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 1)
                {
                    FullPath = "/ApplyNew/Photo/" + ID + "/" + FileName;
                }
                //else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 2)
                //{
                //    FullPath = "/ApplyNew/Sign/" + ID + "/" + FileName;
                //}
                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 3)
                {
                    FullPath = "/ApplyNew/Ownership/" + ID + "/" + FileName;
                }
                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 4)
                {
                    FullPath = "/ApplyNew/Identity/" + ID + "/" + FileName;
                }

                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 6)
                {
                    FullPath = "/ApplyNew/TestReport/" + ID + "/" + FileName;
                }

                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 8)
                {
                    FullPath = "/ApplyNew/CEIFiles/" + ID + "/" + FileName;
                }

                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 101)
                {
                    FullPath = "/ApplyNew/SiteVerificationReport/" + ID + "/" + FileName;
                }

                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 10)
                {
                    FullPath = "/ApplyNew/RefundOrder/" + ID + "/" + FileName;
                }
                else
                {
                    FullPath = "/ApplyNew/SelfExecution/" + ID + "/" + FileName;
                }

                //if (UploadedBy == "SDO")
                //{
                //    PicApprovedStatus = 2;
                //}


                SqlParameter[] Params = 
            { 
                new SqlParameter("@ApplicationFormID",Convert.ToInt32(ID)),
                new SqlParameter("@DocumentName",FileName),
                new SqlParameter("@FilePath",FullPath),
                new SqlParameter("@UploadedDate",DateTime.Now),
                new SqlParameter("@DocumentType",filename.Split('-')[2]),
                new SqlParameter("@DocumentTitle",FileName),
                new SqlParameter("@Reason",Reason),
                new SqlParameter("@DocName",DocName),
               new SqlParameter("@fileData",bytes)
                
            };

                string Databasename = context.Session["Databasename"].ToString();
                con = new SqlConnection(Databasename);
                //if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
                //{
                //    string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                //    con = new SqlConnection(Databasename);

                //}
                //else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
                //{
                //    string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                //    con = new SqlConnection(Databasename);


                //}



                //Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "sp_UHBVN_UploadDocumentTEstSelfNew", Params));
                Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "saveDocument", Params));
                con.Close();

                if (res > 0)
                {
                    flag = true;
                }
                else
                {
                    flag = false;
                }
                context.Response.Write(flag);
            }
            else
            {
                context.Response.Write(flag);
            }

        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            LogWriter lw = new LogWriter(ex.Message);

        }
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}