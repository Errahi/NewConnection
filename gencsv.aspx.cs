using System;
using System.Web;
using System.IO;
using System.Data;
using ClosedXML.Excel;
using System.Configuration;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Threading.Tasks;
using System.Web.UI;
using Anthem;

public partial class _Default : System.Web.UI.Page
{
   SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
   public string constr = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
   SqlCommand cmd;
   SqlDataAdapter sda; 
   DataSet ds,ds1;
   string[] segments;
   int n,i,j;
   string query,result,activity_time;
   
   public static DataTable dt,dt2,dt3,dt4,dt5 ;
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
   
	 protected void Page_Load(object sender, EventArgs e)
    {
	   if ((Session["SerialCode"].ToString()== "151670" ) && (Session["OfficeType"] != null || Session["SerialCode"] != null))
       {
			if (!Page.IsPostBack)
			{
			//	con = dbConnection.GetConnection();
			activity_time=DateTime.Now.ToString();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();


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
			Lblcount.Text="";
			Label2.Text="";
		
	   }
	   else
	   {
		  Response.Redirect("login.aspx");
	   }
	}
	
	public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
	
	protected void ImportExcel1(object sender, EventArgs e)
    {
	
		try
		{
			ExcelUpload();
			if (dt.Rows.Count > 0)
			{
				//DataRow dr = dt.Rows[dt.Rows.Count-1];
				//dr.Delete();
				//dt.AcceptChanges();
				DataTable uniq_Cols = dt.DefaultView.ToTable(true, "applicationnumber");
				int uniq = uniq_Cols.Rows.Count;
				uniq_Cols=null;
				
				Lblcount.Text="Total :-"+dt.Rows.Count.ToString()+", Unique Records :-"+uniq;
				GridView1.DataSource = dt;
				GridView1.DataBind();
			}
		
		
		}
		catch (Exception ex)
		{
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
		}
	  
    }
	
	protected void ImportExcel2(object sender, EventArgs e)
    {
	
		try
		{
			ExcelUpload2();
			if (dt4.Rows.Count > 0)
			{
				Lblcount.Text="Total-"+dt4.Rows.Count.ToString();
				GridView1.DataSource = dt4;
				GridView1.DataBind();
			}
		
		
		}
		catch (Exception ex)
		{
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
		}
	  
    }
	
	public void ExcelUpload()
	{
		dt= new DataTable();
		
		//Open the Excel file using ClosedXML.
        using (XLWorkbook workBook = new XLWorkbook(FileUpload1.PostedFile.InputStream))   
        {
            //Read the first Sheet from Excel file.
            IXLWorksheet workSheet = workBook.Worksheet(1);

            //Create a new DataTable.
            //DataTable dt = new DataTable();
			
            //Loop through the Worksheet rows.
            bool firstRow = true;
            foreach (IXLRow row in workSheet.Rows())
            {
                //Use the first row to add columns to DataTable.
                if (firstRow)
                {
                    foreach (IXLCell cell in row.Cells())
                    {
                        dt.Columns.Add(cell.Value.ToString());
                    }
                    firstRow = false;
                }
                else
                {
                    //Add rows to DataTable.
                    dt.Rows.Add();
                    int i = 0;
                    foreach (IXLCell cell in row.Cells())
                    {
                        dt.Rows[dt.Rows.Count - 1][i] = cell.Value.ToString();
                        i++;
                    }
                }
			 
            }
			
        }
	}
	
	public void ExcelUpload2()
	{
		dt4= new DataTable();
		
		//Open the Excel file using ClosedXML.
        using (XLWorkbook workBook = new XLWorkbook(FileUpload2.PostedFile.InputStream))
        {
            //Read the first Sheet from Excel file.
            IXLWorksheet workSheet = workBook.Worksheet(1);

            //Create a new DataTable.
            //DataTable dt = new DataTable();
			
            //Loop through the Worksheet rows.
            bool firstRow = true;
            foreach (IXLRow row in workSheet.Rows())
            {
                //Use the first row to add columns to DataTable.
                if (firstRow)
                {
                    foreach (IXLCell cell in row.Cells())
                    {
                        dt4.Columns.Add(cell.Value.ToString());
                    }
                    firstRow = false;
                }
                else
                {
                  
					//Add rows to DataTable.
                    dt4.Rows.Add();
                    int i = 0;
					
					foreach (IXLCell cell in row.Cells())
                    {
                        
						if ((i==6) || (i==35) || (i==41) || (i==45))
						{
							//var cell = workbook.Sheets[0].Rows[0].Cells[0];
							//var value = Double.Parse(cell.Value.ToString());
							//var myDate = DateTime.FromOADate(value);
							//myDate.ToString("dd/MM/yyyy");
							
							dt4.Rows[dt4.Rows.Count - 1][i] = DateTime.FromOADate(Double.Parse(cell.Value.ToString())).ToString("yyyy/MM/dd"); 
						}
						else
						{
							 dt4.Rows[dt4.Rows.Count - 1][i] = cell.Value.ToString();
						}
								 				
                        i++;
                    }
                }
			 
            }
			//dt4.Columns.Add("API Response");    //dt.Columns.Add("APIResponse", typeof(string));
        }
	}

	protected void ValidateofflineAP(object sender, EventArgs e)
	{
	  try
	  {
			if (dt4.Rows.Count > 0)
			{
				ds=new DataSet();
				
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
				con.Open();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
						query = "select ApplicationNumber,Case When ApplicationStatus=2 Then 'Accept' When ApplicationStatus=1 Then 'Pending' Else 'Reject' END AS ApplicationStatusIst from ApplicationFormAPOffline where ApplicationNumber='" + dt4.Rows[i][4].ToString().Trim() +"'  "; 
						SqlParameter[] Params =	{};
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						      
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0 )  //ds.Tables[0].Rows[0][0] != DBNull.Value
						{
								if (ds.Tables[0].Rows[0]["ApplicationStatusIst"].ToString()=="Reject")
								{
									dt4.Rows[i][0]=ds.Tables[0].Rows[0]["ApplicationStatusIst"].ToString();
									
								}
								else
								{
								dt4.Rows[i][9]="Found";  
								}
							
						}
						else
						{
							dt4.Rows[i][0]="Not Found";
						}
							
				}
				con.Close();  	
			
				  
				for(i = dt4.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt4.Rows[i];
					if (dr["EmailID"] == "Found")
					{
						dr.Delete();
					}
					
				}
				dt4.AcceptChanges();
				
				if (dt4.Rows.Count>0)
				{
					Label2.ForeColor = System.Drawing.Color.Red;
					Label2.Text = " Below mentioned records are Invalid - ";  
					Lblcount.Text=dt4.Rows.Count.ToString();
					Lblcount.ForeColor = System.Drawing.Color.Red;
					
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All AP Offline Applications are Valid !!";
				}
				
				GridView1.DataSource = dt4;
				GridView1.DataBind();
				dt4.Clear();
				dt4.Dispose();
				dt4 = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.ToString();
		}
	  
	}
	
	protected void GenerateCSV(object sender, EventArgs e)
	{
	   try
	   {
			if (dt4.Rows.Count > 0)
			{
				ds=new DataSet();
				
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
				con.Open();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
						query = "select ApplicationNumber,Case When ApplicationStatus=2 Then 'Accept' When ApplicationStatus=1 Then 'Pending' Else 'Reject' END AS ApplicationStatusIst from ApplicationFormAPOffline where ApplicationNumber='" + dt4.Rows[i][4].ToString().Trim() +"'  "; 
						SqlParameter[] Params =	{};
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						      
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0 )  
						{
								if (ds.Tables[0].Rows[0]["ApplicationStatusIst"].ToString()=="Reject")
								{
									dt4.Rows[i][0]="";
									
								}
								
							
						}
						else
						{
							dt4.Rows[i][0]="";
						}
							
				}
				con.Close();  	
				
				for(i = dt4.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt4.Rows[i];
					if (dr[0] == "")  //(dr["EmailID"] == "")
					dr.Delete();
				}
				dt4.AcceptChanges();
				
				if (dt4.Rows.Count>0)
				{
					ds1=new DataSet();
					ds1.Tables.Add(dt4.Copy());
					InsertAPData(ds1);    //log and release connection
					//string StartDate = DateTime.Now.AddDays(-1).ToString("dd-MM-yyyy");
					string StartDate = DateTime.Now.ToString("dd-MM-yyyy");
					String[] substrings = StartDate.Split('-');
					string file_name = "";            //DH_RAPDRPNewCon_03_07_2022_missing.csv
					file_name = "DH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + "_missing.csv";   
					createcsv(ds1, StartDate, file_name);
					
					Label2.ForeColor = System.Drawing.Color.Red;
					Label2.Text = "CSV Generated Successfully for below mentioned records at FTP folder - ";  
					Lblcount.Text=dt4.Rows.Count.ToString();
					Lblcount.ForeColor = System.Drawing.Color.Red;
					
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All AP Offline Applications are Not Valid !!";
				}
				
				GridView1.DataSource = dt4;
				GridView1.DataBind();
				dt4.Clear();
				dt4.Dispose();
				dt4 = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.ToString();
		}
	  
	}
	
	public void createcsv(DataSet ds, string StartDate, string filename)
    {
            string csv = string.Empty;
            
            csv += "syncNewConnection" + ';' + ds.Tables[0].Rows.Count + ";WX;" + ds.Tables[0].Columns.Count;
            csv += "\r\n";
            foreach (DataColumn column in ds.Tables[0].Columns)
            {
                //Add the Header row for CSV file.
                csv += column.ColumnName + ';';
            }
            csv = csv.Remove(csv.Length - 1, 1);
            //Add new line.
            csv += "\r\n";

            foreach (DataRow row in ds.Tables[0].Rows)
            {
                foreach (DataColumn column in ds.Tables[0].Columns)
                {
                    //Add the Data rows.
                    csv += row[column.ColumnName].ToString().Replace(",", ";") + ';';
                }
                csv = csv.Remove(csv.Length - 1, 1);
                //Add new line.
                csv += "\r\n";
            }

            //String[] substrings = StartDate.Split('-');
            //string filename = "";            //DH_RAPDRPNewCon_03_07_2022
           // filename = "DH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + "_missing.csv";    //AP offline
			string result = "D:\\RAPDRPNEWCONDATA\\";//AppDomain.CurrentDomain.BaseDirectory;
            System.IO.File.WriteAllText(result + filename, csv.ToString());
            

      }
        
	public void InsertAPData(DataSet ds2)
    {
	
		for (i = 0; i < ds2.Tables[0].Rows.Count; i++)
		{
		   #region  //insert  
		   query="INSERT INTO [ApplicationFormAPOffline_CSV]"
           + "([InterfaceName]"
           + " ,[sdocode]"
           + " ,[Circle Name]"
           + " ,[Subdivision Name]"
           + " ,[applicationnumber]"
           + " ,[name]"
           + " ,[AppliedDate]"
           + " ,[Father/Husband Name]"
           + " ,[Name & Designation]"
           + " ,[EmailID]"
           + " ,[Identity Proof]"
           + " ,[House]"
           + " ,[Address Line1]"
           + " ,[Landmark]"
           + " ,[City/Village]"
           + " ,[Pincode]"
           + " ,[Address]"
           + " ,[ContactNumber]"
           + " ,[Profession]"
           + " ,[Category]"
           + " ,[TypeofSupply]"
           + " ,[TypeofConnection]"
           + " ,[PurposeOfSupply]"
           + " ,[Load]"
           + " ,[Supply Metering Equipment]"
           + " ,[ApplicationFee]"
           + " ,[ACDCharges]"
           + " ,[MeterInstallationCharges]"
           + " ,[MeterCupBoardCharge]"
           + " ,[MeterSecurityCharges]"
           + " ,[MeterTestingCharges]"
           + " ,[ServiceConnectionCharges]"
           + " ,[TotalInitialPaymentAmount]"
           + " ,[PaymentMode]"
           + " ,[InitialPayReceiptNo]"
           + " ,[InitialPayReceiptDate]"
           + " ,[OtherPaymentAmount]"
           + " ,[OtherPayReceiptNo]"
           + " ,[OtherPaymentDescription]"
           + " ,[OtherPayReceiptDate]"
           + " ,[SCONumber]"
           + " ,[SCOIssueDate]"
           + " ,[MeterMake]"
           + " ,[MeterSerialNo]"
           + " ,[MeterType]"
           + " ,[DateOfConnectionRelease]"
           + " ,[AuthorizedArea]"
           + " ,[LocationType]"
           + " ,[GovtFlag]"
           + " ,[HSIIDC]"
           + " ,[Bulder_Developer_Colonizer]"
           + " ,[ContractDemand]"
           + " ,[EstimateNumber]"
           + " ,[SupplyVoltage]"
           + " ,[MeteringVoltage]"
           + " ,[DwellingUnit]"
           + " ,[PeakLoadPercentage]"
           + " ,[IndustryType]"
           + " ,[Rapdrp]"
           + " ,[PER_ID_NBR]"
           + " ,[LATITUDE]"
           + " ,[LONGITUDE]"
           + " ,[PRE_POST]"
           + " ,[GOVT_DEPART]"
           + " ,[PPP_ID])"
     + " VALUES (" 
            + "  '" + activity_time + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["sdocode"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Circle Name"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Subdivision Name"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["applicationnumber"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["name"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["AppliedDate"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Father/Husband Name"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Name & Designation"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["EmailID"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Identity Proof"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["House"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Address Line1"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Landmark"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["City/Village"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Pincode"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Address"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["ContactNumber"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Profession"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Category"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["TypeofSupply"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["TypeofConnection"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PurposeOfSupply"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Load"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Supply Metering Equipment"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["ApplicationFee"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["ACDCharges"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterInstallationCharges"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterCupBoardCharge"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterSecurityCharges"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterTestingCharges"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["ServiceConnectionCharges"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["TotalInitialPaymentAmount"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PaymentMode"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["InitialPayReceiptNo"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["InitialPayReceiptDate"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["OtherPaymentAmount"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["OtherPayReceiptNo"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["OtherPaymentDescription"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["OtherPayReceiptDate"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["SCONumber"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["SCOIssueDate"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterMake"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterSerialNo"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeterType"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["DateOfConnectionRelease"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["AuthorizedArea"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["LocationType"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["GovtFlag"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["HSIIDC"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Bulder_Developer_Colonizer"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["ContractDemand"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["EstimateNumber"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["SupplyVoltage"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["MeteringVoltage"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["DwellingUnit"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PeakLoadPercentage"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["IndustryType"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["Rapdrp"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PER_ID_NBR"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["LATITUDE"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["LONGITUDE"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PRE_POST"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["GOVT_DEPART"].ToString() + "'  ," 
            + "  '" +ds2.Tables[0].Rows[i]["PPP_ID"].ToString() + "' )" ;
		   
		     if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
			con.Open();
					
			SqlParameter[] Params =	{};
			ds.Clear();
			ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
			#endregion
			 
			#region  //insert in missing table
			
			query = "Insert into tbl_missing_csvAP values ('" + ds2.Tables[0].Rows[i]["applicationnumber"].ToString() +"',Getdate(),0) ";
			if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
			con.Open();
			SqlParameter[] Params1 =	{};
			ds.Clear();
			ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params1);
			
			#endregion			
						
			#region  //Update 
			query="update ApplicationFormAPOffline set FinalApprovalStatus=2,approved=2,DateOfConnectionRelease='"+ activity_time +"',ApplicationStatus=2 where applicationnumber='" + ds2.Tables[0].Rows[i]["applicationnumber"].ToString() +"' ";
			
			if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
			con.Open();
					
			SqlParameter[] Params2 =	{};
			ds.Clear();
			ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params2);
			
			#endregion
			
			
		}
		con.Close();  
		
		   
	}
	
	public void APcancelled(object sender, EventArgs e)
	{
			query = "SELECT  * FROM ApplicationFormCancelled WHERE ApplicationNumber = '" + TextBox1.Text + "' "; 
				
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
				ds1 = new DataSet();
				ds1 = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close(); 
				
				if (ds1.Tables.Count > 0 && ds1.Tables[0].Rows.Count > 0)
				{
					GridView1.Visible=true;
					GridView1.DataSource = ds1;
					GridView1.DataBind();
				}
				else
				{
					 GridView1.Visible=false;
					 Label2.ForeColor = System.Drawing.Color.Red;
					 Label2.Text = "Record Not Found";
				
				}
	}
	
	public void ValidateChangeName(object sender, EventArgs e)
	{
	   try
	   {
			if (dt.Rows.Count > 0)
			{
				ds=new DataSet();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					    
						query = "select ApplicationNumber from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' and isnull(NewConnReConnectionType,0)=5 and isnull(FinalApprovalStatus,0)=2 and isnull(Approved,0)=2 and Isnull(Istestingconnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 and DateOfConnectionRelease IS NOT NULL and convert(date,DateOfConnectionRelease) <> '1900-01-01' and ISNULL(CircleCode,0) > 110 and ISNULL(IsRAPDRP,0) !=0 "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								dt.Rows[i][3] = "Valid";	
								
						}
							
				}
					
			
				  
				for(i = dt.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt.Rows[i];
					if (dr[3] == "Valid")  //(dr["Status"] == "Valid")
					dr.Delete();
				}
				dt.AcceptChanges();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						query = "select ApplicationNumber,NewConnReConnection,CASE WHEN FinalApprovalStatus!=2 THEN 'CONNECTION NOT RELEASED' ELSE '' END AS CStatus  ,CASE WHEN DiscardConnectionStatus = 1 THEN 'Cancelled/Rejected' WHEN DiscardConnectionStatus = 0 THEN '' ELSE 'In Progress' END AS Discard_Status  from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
							dt.Rows[i][3]=ds.Tables[0].Rows[0]["NewConnReConnection"].ToString()+"_"+ds.Tables[0].Rows[0]["CStatus"].ToString()+"_"+ds.Tables[0].Rows[0]["Discard_Status"].ToString();	
								
						}
						else
						{
							dt.Rows[i][3]="Not Found";
						}
						
				}
					
				
				if (dt.Rows.Count>0)
				{
					Label2.ForeColor = System.Drawing.Color.Red;
					Label2.Text = " Below mentioned records are Invalid - ";  
					Lblcount.Text=dt.Rows.Count.ToString();
					Lblcount.ForeColor = System.Drawing.Color.Red;
					
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All Uploaded Data is Valid ";
				}
				
				GridView1.DataSource = dt;
				GridView1.DataBind();
				dt.Clear();
				dt.Dispose();
				dt = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.ToString();
		}
	  
	}
	
	public void GenerateChangeNameCSV(object sender, EventArgs e)
	{
	
	   try
	   {
			if (dt.Rows.Count > 0)
			{
				ds=new DataSet();
				ds1=new DataSet();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						query = "select ApplicationNumber from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' and isnull(NewConnReConnectionType,0)=5 and isnull(FinalApprovalStatus,0)=2 and isnull(Approved,0)=2 and Isnull(Istestingconnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 and DateOfConnectionRelease IS NOT NULL and convert(date,DateOfConnectionRelease) <> '1900-01-01' and ISNULL(CircleCode,0) > 110 and ISNULL(IsRAPDRP,0) !=0 "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								//
						}
						else
						{
							dt.Rows[i][0]="InValid";
						}
							
				}
					
				for(i = dt.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt.Rows[i];
					if (dr[0] == "InValid")
					dr.Delete();
				}
				dt.AcceptChanges();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
						string valdata="";
					
						if ((dt.Columns.Count>2) && (dt.Rows[i][1].ToString().Trim()!="") && (dt.Rows[i][2].ToString().Trim()!=""))
						{
							query="";
							valdata=dt.Rows[i][1].ToString().Trim() +"_"+ dt.Rows[i][2].ToString().Trim() ;
							
							if (dt.Rows[i][1].ToString().Trim()=="EMAIL")
							{
								query = "Update applicationform set EmailID ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="MOBILENO")
							{
								query = "Update applicationform set PhoneNumberPermanent ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="IDNUM")
							{
								query = "Update applicationform set IdentityCardNumber ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="ACCT_ID")
							{
								query = "Update applicationform set ExistingAccountNumber ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							//else if (dt.Rows[i][1].ToString().Trim()=="PPP_ID")
							//{
							//	query = "Update applicationform set PPPID ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							//}
							
							
							if (query!="")
							{
							SqlParameter[] Params1 =	{};
							ds.Clear();
							ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params1);
							}
							
						}
						
						query = "Insert into tblRAPDRPCSVSendData values ('" + dt.Rows[i][0].ToString().Trim() +"',5,'"+ valdata +"',Getdate() ) ";  //5=change of name
						SqlParameter[] Params2 =	{};
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params2);
						
						con.Close();        
							
				}
			
				if (dt.Rows.Count>0)
				{
					
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params3 =	{
											 //new SqlParameter("@EFormNumber",dt4.Rows[i][4]) ,
                                               };
						
						ds1 = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "SendRAPDRP_ChangeOfName_ReleasedConnectionDataManual", Params3);
						con.Close();     
					
						string StartDate = DateTime.Now.ToString("dd-MM-yyyy");
						String[] substrings = StartDate.Split('-');
						string file_name = "";           
						file_name = "DH_RAPDRPNameChange_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + "_missing.csv";    //DH_RAPDRPNameChange_31_08_2023_missing.csv
					
					if (ds1.Tables.Count > 0 )
					{
						createcsv(ds1, StartDate, file_name);
						Label2.ForeColor = System.Drawing.Color.Red;
						Label2.Text = "CSV Generated Successfully for below mentioned records at FTP folder - ";  
						Lblcount.Text="Total :-"+dt.Rows.Count.ToString()+", Unique Records :-"+ds1.Tables[1].Rows[0]["Total"].ToString();
						Lblcount.ForeColor = System.Drawing.Color.Red;
					}
					else					
					{
						Label2.ForeColor = System.Drawing.Color.Red;
						Label2.Text = "CSV Not Generated - No Records Found !!";  
					}
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="Uploaded data is InValid ";
				}
				
				GridView1.DataSource = dt;
				GridView1.DataBind();
				dt.Clear();
				dt.Dispose();
				dt = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
			Label2.ForeColor = System.Drawing.Color.Red;
			Label2.Text = "Error:- "+ex.ToString();
		}
						
				
	}
	
	public void ValidateNew(object sender, EventArgs e)
	{
	   try
	   {
			if (dt.Rows.Count > 0)
			{
				ds=new DataSet();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					    
						query = "select ApplicationNumber from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' and isnull(NewConnReConnectionType,0)=1 and isnull(FinalApprovalStatus,0)=2 and isnull(Approved,0)=2 and Isnull(Istestingconnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 and DateOfConnectionRelease IS NOT NULL and convert(date,DateOfConnectionRelease) <> '1900-01-01' and ISNULL(CircleCode,0) > 110 and ISNULL(IsRAPDRP,0) !=0 "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								dt.Rows[i][3] = "Valid";	
								
						}
							
				}
					
			
				  
				for(i = dt.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt.Rows[i];
					if (dr[3] == "Valid")  //(dr["Status"] == "Valid")
					dr.Delete();
				}
				dt.AcceptChanges();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						query = "select ApplicationNumber,NewConnReConnection,CASE WHEN FinalApprovalStatus!=2 THEN 'CONNECTION NOT RELEASED' ELSE '' END AS CStatus  ,CASE WHEN DiscardConnectionStatus = 1 THEN 'Cancelled/Rejected' WHEN DiscardConnectionStatus = 0 THEN '' ELSE 'In Progress' END AS Discard_Status  from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
							dt.Rows[i][3]=ds.Tables[0].Rows[0]["NewConnReConnection"].ToString()+"_"+ds.Tables[0].Rows[0]["CStatus"].ToString()+"_"+ds.Tables[0].Rows[0]["Discard_Status"].ToString();	
								
						}
						else
						{
							dt.Rows[i][3]="Not Found";
						}
				}
					
				
				if (dt.Rows.Count>0)
				{
					Label2.ForeColor = System.Drawing.Color.Red;
					Label2.Text = " Below mentioned records are Invalid - ";  
					Lblcount.Text=dt.Rows.Count.ToString();
					Lblcount.ForeColor = System.Drawing.Color.Red;
					
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All Uploaded Data is Valid ";
				}
				
				GridView1.DataSource = dt;
				GridView1.DataBind();
				dt.Clear();
				dt.Dispose();
				dt = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.ToString();
		}
	  
	}
	
	public void GenerateNewCSV(object sender, EventArgs e)
	{
	   try
	   {
			if (dt.Rows.Count > 0)
			{
				ds=new DataSet();
				ds1=new DataSet();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						query = "select ApplicationNumber from applicationform where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim() +"' and isnull(NewConnReConnectionType,0)=1 and isnull(FinalApprovalStatus,0)=2 and isnull(Approved,0)=2 and Isnull(Istestingconnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 and DateOfConnectionRelease IS NOT NULL and convert(date,DateOfConnectionRelease) <> '1900-01-01' and ISNULL(CircleCode,0) > 110 and ISNULL(IsRAPDRP,0) !=0 "; 
						
						SqlParameter[] Params =	{};
						
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								//
						}
						else
						{
							dt.Rows[i][0]="InValid";
						}
							
				}
					
				for(i = dt.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt.Rows[i];
					if (dr[0] == "InValid")
					dr.Delete();
				}
				dt.AcceptChanges();
				
				for (i = 0; i < dt.Rows.Count; i++)
				{
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
						string valdata="";
					
						if ((dt.Columns.Count>2) && (dt.Rows[i][1].ToString().Trim()!="") && (dt.Rows[i][2].ToString().Trim()!=""))
						{
							query="";
							valdata=dt.Rows[i][1].ToString().Trim() +"_"+ dt.Rows[i][2].ToString().Trim() ;
							
							if (dt.Rows[i][1].ToString().Trim()=="EmailID")
							{
								query = "Update applicationform set EmailID ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="ContactNumber")
							{
								query = "Update applicationform set PhoneNumberPermanent ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="PurposeOfSupply")
							{
								query = "Update applicationform set ApplicantPurposeOfSupply ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="MeterType") 
							{
								query = "Update applicationform set MeterType =" + dt.Rows[i][2].ToString().Trim()  +"   where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="MeterMake") 
							{
								query = "Update applicationform set MeterMake ='" + dt.Rows[i][2].ToString().Trim()  +"', MeterMakeCode ='" + dt.Rows[i][2].ToString().Trim()  +"'   where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="Rapdrp")
							{
								query = "Update applicationform set israpdrp ='4'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="PER_ID_NBR")
							{
								query = "Update applicationform set IdentityCardNumber ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="GOVT_DEPART")
							{
								query = "Update applicationform set StateGovtDeptCode ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="PPP_ID")
							{
								query = "Update applicationform set PPPID ='" + dt.Rows[i][2].ToString().Trim()  +"'  where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							else if (dt.Rows[i][1].ToString().Trim()=="Pincode")
							{
								query = "Update applicationform set PinCode ='" + dt.Rows[i][2].ToString().Trim()  +"',PinCodePermanent ='" + dt.Rows[i][2].ToString().Trim()  +"' where ApplicationNumber='" + dt.Rows[i][0].ToString().Trim()  +"' ";
							}
							
							
							if (query!="")
							{
							SqlParameter[] Params1 =	{};
							ds.Clear();
							ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params1);
							}
							
						}
						
						query = "Insert into tbl_missing_csv values ('" + dt.Rows[i][0].ToString().Trim() +"',Getdate(),0,'" + valdata +"' ) ";  
						SqlParameter[] Params2 =	{};
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params2);
						
						con.Close();        
							
				}
			
				if (dt.Rows.Count>0)
				{
					
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params3 =	{
											 //new SqlParameter("@EFormNumber",dt4.Rows[i][4]) ,
                                               };
						
						ds1 = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "SendRAPDRPReleasedConnectionData_MissingConnection_DHBVN", Params3);
						con.Close();     
					
						string StartDate = DateTime.Now.ToString("dd-MM-yyyy");
						String[] substrings = StartDate.Split('-');
						string file_name = "";           
						file_name = "DH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + "_missing.csv";    //DH_RAPDRPNewCon_03_07_2022_missing.csv
					
					if (ds1.Tables.Count > 0 )
					{
						createcsv(ds1, StartDate, file_name);
						Label2.ForeColor = System.Drawing.Color.Red;
						Label2.Text = "CSV Generated Successfully for below mentioned records at FTP folder - ";  
						Lblcount.Text="Total :-"+dt.Rows.Count.ToString()+", Unique Records :-"+ds1.Tables[1].Rows[0]["Total"].ToString();
						Lblcount.ForeColor = System.Drawing.Color.Red;
					}
					else					
					{
						Label2.ForeColor = System.Drawing.Color.Red;
						Label2.Text = "CSV Not Generated - No Records Found !!";  
					}
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="Uploaded data is InValid ";
				}
				
				GridView1.DataSource = dt;
				GridView1.DataBind();
				dt.Clear();
				dt.Dispose();
				dt = null;
				GC.Collect(); 	
		
			}
			else
			{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Please Load Records";  
			}
			
		}
		catch (Exception ex)
		{
			Label2.ForeColor = System.Drawing.Color.Red;
			Label2.Text = "Error:- "+ex.ToString();
		}
		
	}
	
	protected void ExportToExcel(object sender, EventArgs e) //(DataTable dt, string FileName)
    {

        Response.Clear();  
		Response.Buffer = true;  
		Response.ClearContent();  
		Response.ClearHeaders();  
		Response.Charset = "";  
		string FileName ="Data_"+DateTime.Now+".xls";  
		System.IO.StringWriter strwritter = new System.IO.StringWriter();  
		System.Web.UI.HtmlTextWriter htmltextwrtter = new System.Web.UI.HtmlTextWriter(strwritter);    
		Response.Cache.SetCacheability(HttpCacheability.NoCache);  
		Response.ContentType ="application/vnd.ms-excel";    
		Response.AddHeader("Content-Disposition","attachment;filename=" + FileName);  
		//GridView1.GridLines = GridLines.Both;  
		GridView1.HeaderStyle.Font.Bold = true;  
		GridView1.RenderControl(htmltextwrtter);  
		Response.Write(strwritter.ToString());  
		Response.End();      
  

    }
	
	public override void VerifyRenderingInServerForm(Control control)
	{
    //base.VerifyRenderingInServerForm(control);
	}
}
