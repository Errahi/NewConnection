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

public partial class _Default : System.Web.UI.Page
{
   SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
   public string constr = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
   SqlCommand cmd;
   SqlDataAdapter sda; 
   DataSet ds,ds1;
   string[] segments;
   int n,i,j;
   string query,result,jrefid,jRefundID,jtxn;
   
   public static DataTable dt,dt2,dt3,dt4,dt5 ;
   
	 protected void Page_Load(object sender, EventArgs e)
    {
		// if (Convert.ToString(Session["ITDH"]) != System.String.Empty)
      // {
		if (!Page.IsPostBack)
        {
			
		}
		Lblcount.Text="";
		Label2.Text="";
		//CheckRefundPrag();
	   //}
	  // else
	  // {
		//   Response.Redirect("login.aspx");
	   //}
	}
	
	public override void VerifyRenderingInServerForm(Control control)
	{
    //base.VerifyRenderingInServerForm(control);
	}

	protected void ImportExcel(object sender, EventArgs e)
    {
	
	try
    {
		ExcelUpload();
		CreateMasterTable();
		ValidateMasterTable();
		
		GridView1.DataSource = dt2;
		GridView1.DataBind();
		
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
				ds=new DataSet();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
					
					if ( dt4.Rows[i][8].Equals("") || dt4.Rows[i][8].Equals("Net Metering") )
					{
						DataRow dr = dt4.Rows[i];
						dr.Delete();
					}
				}
				
		//dt4.Columns.RemoveAt(2);
		dt4.Columns.RemoveAt(5);
		dt4.Columns.RemoveAt(6);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(7);
		dt4.Columns.RemoveAt(8);
		dt4.Columns.RemoveAt(8);
		dt4.Columns.RemoveAt(8);
		dt4.Columns.RemoveAt(8);
		dt4.Columns.RemoveAt(9);
		dt4.Columns.RemoveAt(9);
		dt4.AcceptChanges();
		
		Lblcount.Text=dt4.Rows.Count.ToString();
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
	
	protected void searchportal(object sender, EventArgs e)
    {
	
	try
    {
		dt2= new DataTable();
		dt2.Columns.Add("Customer ID");      //0
		dt2.Columns.Add("Registration No");  //1
		dt2.Columns.Add("TXN ID");           //2
		dt2.Columns.Add("Order_ID");     
		dt2.Columns.Add("Received Amount");    //3
		dt2.Columns.Add("Refund Amount");    //4
		//dt2.Columns.Add("refid");            
		dt2.Columns.Add("Category");        //5
		dt2.Columns.Add("Txn Date");    //6
		dt2.Columns.Add("Refund Request Date");    //7
		dt2.Columns.Add("API Response");  //8		
        
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
											
				ds = new DataSet();  //ds.Clear();
				ds = SqlHelper.ExecuteDataset(constr, CommandType.StoredProcedure, "Anaylysis_2", Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					for (int jsy = 0; jsy < ds.Tables[0].Rows.Count; jsy++)
					{
						string order_id = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString()+"_"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString()+"_"+ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();
						
						DataRow dr = dt2.NewRow();
						dr[0] = ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();     //Customer ID
						dr[1] = "'"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString();      //RegistrationNo
						dr[2] = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString();     //Txn ID
						dr[3] = order_id;   
						dr[4] = ds.Tables[0].Rows[jsy]["TotalAmount"].ToString();     //ActualAmount
						dr[5] = ds.Tables[0].Rows[jsy]["SendRefundAmount"].ToString();    //RefundAmount
						//dr[5] = order_id;                     //Order ID /refid
						dr[6] = ds.Tables[0].Rows[jsy]["ConnectionType"].ToString();  // + " - "+ds.Tables[0].Rows[jsy]["AdditionalInfo6"].ToString();    //Refund No/ RefundID
						//dr[6] = ds.Tables[0].Rows[jsy]["Gateway_Refund_Status"].ToString();   //Portal_Status
						dr[7] = ds.Tables[0].Rows[jsy]["TxnDate"].ToString();   //Txn date
						dr[8] = ds.Tables[0].Rows[jsy]["sendrefunddate"].ToString();     //Refund Intimated 
						dr[9] = ValidateMasterTable2(ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString());    //API response
						dt2.Rows.Add(dr);				
					}
					
					Lblcount.Text=dt2.Rows.Count.ToString();		
					GridView1.DataSource = dt2;
					GridView1.DataBind();
					
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
	 }
     catch (Exception ex)
     {
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
     }
	  
    }
	
	protected void searchportal2(object sender, EventArgs e)
    {
	
	try
    {
		dt5= new DataTable();
		dt5.Columns.Add("Customer ID");      //0
		dt5.Columns.Add("Registration No");  //1
		dt5.Columns.Add("TXN ID");           //2
		dt5.Columns.Add("Actual Amount");    //3
		dt5.Columns.Add("Refund Amount");    //4
		dt5.Columns.Add("Type");        	 //5
		dt5.Columns.Add("Status");           //6
		
		
        
			query = "select distinct TxnReferenceNo,isnull(PaymentType,'') as PaymentType,CustomerID,AF.CategoryConnection,isnull(Convert(date,AF.DiscardConnectionDate),'1900-01-01') as CancelledDate,cast(case when AF.CategoryConnection='Saubhagya' then 150.00 ELSE (CONVERT(decimal, REPLACE(TxnAmount, ',', '.'))-CONVERT(decimal, REPLACE(applicationFee, ',', '.')))  end as varchar(20))  RefundAmount,convert(date,TxnDate) TxnDate,case when AF.CategoryConnection='Saubhagya' then cast(CONVERT(money, REPLACE(50.00, ',', '.')) as varchar(20)) else cast(CONVERT(money, REPLACE(applicationFee, ',', '.')) as varchar(20)) end applicationFee,cast(CONVERT(money, REPLACE(TxnAmount, ',', '.'))as varchar(20))  TxnAmount,BilldeskOrderID,1 as RefundType,CASE WHEN bd.IsChargeBack = 0 THEN 'Pending' WHEN bd.IsChargeBack = 1 THEN 'Refunded to Consumer' WHEN bd.IsChargeBack = 2 THEN 'Refund Dispute/Duplicate' ELSE 'Old S/D Refund' END AS Gateway_Refund_Status from applicationform AF inner join Billdesk BD ON AF.ApplicationNumber=BD.CustomerID  and BD.AdditionalInfo6='1' AND BD.AuthStatus='0300' where isnull(discardconnectionstatus,0)=1  and isnull(ApplicationFeePaymentMode,0)=2 and isnull(PaymentAlreadyRefunded,0)=0 and (BD.PaymentType like '%credit%' OR BD.PaymentType like '%paytm%') and (((AF.CategoryConnection='AP' and AF.NewConnReConnection='New connection' and isnull(af.AdditionalPayment,0)=0 and isnull(af.DemandNoticeAmount,0)=0) or (AF.CategoryConnection='AP' and AF.NewConnReConnection='Extension of Load')) or AF.CategoryConnection<>'AP') and isnull(IsTestingConnection,0)=0 and isnull(AF.IsChargeBack,0)=0  and ISNULL(BD.IsChargeBack,0)=0 AND Convert(date,DiscardConnectionDate) <= '2019-09-09'and Convert(date,DiscardConnectionDate) <= Convert(date,getdate()-4) and (cast(BD.TxnAmount as numeric(18,0)) - (case when AF.CategoryConnection='Saubhagya' THEN 50 ELSE cast(AF.ApplicationFee as numeric(18,0)) END)) > 0 UNION All select TxnReferenceNo,isnull(PaymentType,'') as PaymentType,CustomerID,AF.CategoryConnection,isnull(Convert(date,AF.DiscardConnectionDate),'1900-01-01') as CancelledDate,(cast(BD.TxnAmount as numeric(18,0))) AS RefundAmount,convert(date,TxnDate) TxnDate,cast(CONVERT(money, REPLACE(0, ',', '.')) as varchar(20)) AS applicationFee,(cast(TxnAmount as numeric(18,0))) TxnAmount,BilldeskOrderID,2 as RefundType,CASE WHEN bd.IsChargeBack = 0 THEN 'Pending' WHEN bd.IsChargeBack = 1 THEN 'Refunded to Consumer' WHEN bd.IsChargeBack = 2 THEN 'Refund Dispute/Duplicate' ELSE 'Old S/D Refund' END AS Gateway_Refund_Status from applicationform AF INNER JOIN Billdesk BD ON AF.DemandNoticeReceiptNumber=BD.TxnReferenceNo  and BD.AdditionalInfo6='2' AND BD.AuthStatus='0300' where isnull(discardconnectionstatus,0)=1  and isnull(DemandNoticeFeePaymentMode,0)=2 AND isnull(PaymentAlreadyRefunded,0)=0 and (BD.PaymentType like '%credit%' OR BD.PaymentType like '%paytm%') and ((AF.CategoryConnection='AP' and AF.NewConnReConnection<>'New connection') or AF.CategoryConnection<>'AP') and isnull(IsTestingConnection,0)=0  and ISNULL(BD.IsChargeBack,0)=0  AND Convert(date,DiscardConnectionDate) <= '2019-09-01'  and Convert(date,DiscardConnectionDate) <= Convert(date,getdate()-4) and (cast(BD.TxnAmount as numeric(18,0))) > 0 UNION All select TxnReferenceNo,isnull(PaymentType,'') as PaymentType,CustomerID,AF.CategoryConnection,isnull(Convert(date,AF.DiscardConnectionDate),'1900-01-01') as CancelledDate,(cast(BD.TxnAmount as numeric(18,0))) AS RefundAmount,convert(date,TxnDate) TxnDate,cast(CONVERT(money, REPLACE(0, ',', '.')) as varchar(20)) AS applicationFee,(cast(TxnAmount as numeric(18,0))) TxnAmount,BilldeskOrderID,3 as RefundType,CASE WHEN bd.IsChargeBack = 0 THEN 'Pending' WHEN bd.IsChargeBack = 1 THEN 'Refunded to Consumer' WHEN bd.IsChargeBack = 2 THEN 'Refund Dispute/Duplicate' ELSE 'Old S/D Refund' END AS Gateway_Refund_Status from applicationform AF INNER JOIN Billdesk BD ON AF.AdditionalPaymentReceipt=BD.TxnReferenceNo  and BD.AdditionalInfo6='4' AND BD.AuthStatus='0300' where isnull(discardconnectionstatus,0)=1  and isnull(AdditionalPaymentReceipt,'') <> '' AND isnull(PaymentAlreadyRefunded,0)=0 AND (BD.PaymentType like '%credit%' OR BD.PaymentType like '%paytm%') and ((AF.CategoryConnection='AP' and AF.NewConnReConnection<>'New connection') or AF.CategoryConnection<>'AP') and isnull(IsTestingConnection,0)=0 and ISNULL(BD.IsChargeBack,0)=0  AND Convert(date,DiscardConnectionDate) <= '2019-09-01'  and Convert(date,DiscardConnectionDate) <= Convert(date,getdate()-4) and (cast(BD.TxnAmount as numeric(18,0))) > 0 "; 
        
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params =
											{
											
											};
											
				ds = new DataSet();  //ds.Clear();
				ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					for (int jsy = 0; jsy < ds.Tables[0].Rows.Count; jsy++)
					{
						
						DataRow dr = dt5.NewRow();
						dr[0] = ds.Tables[0].Rows[jsy]["customerid"].ToString();     //Customer ID
						dr[1] = ds.Tables[0].Rows[jsy]["BilldeskOrderID"].ToString();      //RegistrationNo
						dr[2] = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString();     //Txn ID
						dr[3] = ds.Tables[0].Rows[jsy]["TxnAmount"].ToString();     //ActualAmount
						dr[4] = ds.Tables[0].Rows[jsy]["RefundAmount"].ToString();    //RefundAmount
						dr[5] = ds.Tables[0].Rows[jsy]["categoryConnection"].ToString();  //Category
						dr[6] = ds.Tables[0].Rows[jsy]["Gateway_Refund_Status"].ToString();   //Portal_Status 
						dt5.Rows.Add(dr);				
					}
					Lblcount.Text=dt5.Rows.Count.ToString();		
					GridView1.DataSource = dt5;
					GridView1.DataBind();
					
					dt5.Clear();
					dt5.Dispose();
					dt5 = null;
					GC.Collect();
				
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
	 }
     catch (Exception ex)
     {
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
     }
	  
    }
	
	protected void searchportal3(object sender, EventArgs e)
    {
	
	try
    {
		dt2= new DataTable();
		dt2.Columns.Add("Customer ID");      //0
		dt2.Columns.Add("Registration No");  //1
		dt2.Columns.Add("TXN ID");           //2
		dt2.Columns.Add("Order_ID");         
		dt2.Columns.Add("Received Amount");    //3
		dt2.Columns.Add("Refund Amount");    //4
		//dt2.Columns.Add("refid");            
		dt2.Columns.Add("Category");        //5
		dt2.Columns.Add("Txn Date");    //6
		dt2.Columns.Add("Refund Request Date");    //7
		dt2.Columns.Add("API Response");  //8		
        
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
											
				ds = new DataSet();  //ds.Clear();
				ds = SqlHelper.ExecuteDataset(constr, CommandType.StoredProcedure, "Anaylysis_1", Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					for (int jsy = 0; jsy < ds.Tables[0].Rows.Count; jsy++)
					{
						string order_id = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString()+"_"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString()+"_"+ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();
						
						DataRow dr = dt2.NewRow();
						dr[0] = ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();     //Customer ID
						dr[1] = "'"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString();      //RegistrationNo
						dr[2] = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString();     //Txn ID
						dr[3] = order_id;   
						dr[4] = ds.Tables[0].Rows[jsy]["TotalAmount"].ToString();     //ActualAmount
						dr[5] = ds.Tables[0].Rows[jsy]["SendRefundAmount"].ToString();    //RefundAmount
						//dr[5] = order_id;                     //Order ID /refid
						dr[6] = ds.Tables[0].Rows[jsy]["ConnectionType"].ToString();  // + " - "+ds.Tables[0].Rows[jsy]["AdditionalInfo6"].ToString();    //Refund No/ RefundID
						//dr[6] = ds.Tables[0].Rows[jsy]["Gateway_Refund_Status"].ToString();   //Portal_Status
						dr[7] = ds.Tables[0].Rows[jsy]["TxnDate"].ToString();   //Txn date
						dr[8] = ds.Tables[0].Rows[jsy]["sendrefunddate"].ToString();     //Refund Intimated 
						dr[9] = ValidateMasterTable2(ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString());    //API response
						dt2.Rows.Add(dr);				
					}
					
					Lblcount.Text=dt2.Rows.Count.ToString();		
					GridView1.DataSource = dt2;
					GridView1.DataBind();
					
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
	 }
     catch (Exception ex)
     {
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
     }
	  
    }
	
	protected void searchportal4(object sender, EventArgs e)
    {
	
	try
    {
		dt2= new DataTable();
		dt2.Columns.Add("Customer ID");      //0
		dt2.Columns.Add("Registration No");  //1
		dt2.Columns.Add("TXN ID");           //2
		dt2.Columns.Add("Order_ID");      
		dt2.Columns.Add("Received Amount");    //3
		dt2.Columns.Add("Refund Amount");    //4
		//dt2.Columns.Add("refid");            
		dt2.Columns.Add("Category");        //5
		dt2.Columns.Add("Txn Date");    //6
		dt2.Columns.Add("Refund Request Date");    //7
		dt2.Columns.Add("API Response");  //8		
        
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
											
				ds = new DataSet();  //ds.Clear();
				ds = SqlHelper.ExecuteDataset(constr, CommandType.StoredProcedure, "Anaylysis_3", Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					for (int jsy = 0; jsy < ds.Tables[0].Rows.Count; jsy++)
					{
						string order_id = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString()+"_"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString()+"_"+ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();
						
						DataRow dr = dt2.NewRow();
						dr[0] = ds.Tables[0].Rows[jsy]["ApplicationNumber"].ToString();     //Customer ID
						dr[1] = "'"+ds.Tables[0].Rows[jsy]["RegistrationNumber"].ToString();      //RegistrationNo
						dr[2] = ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString();     //Txn ID
						dr[3] = order_id;   
						dr[4] = ds.Tables[0].Rows[jsy]["TotalAmount"].ToString();     //ActualAmount
						dr[5] = ds.Tables[0].Rows[jsy]["SendRefundAmount"].ToString();    //RefundAmount
						//dr[5] = order_id;                     //Order ID /refid
						dr[6] = ds.Tables[0].Rows[jsy]["ConnectionType"].ToString();  // + " - "+ds.Tables[0].Rows[jsy]["AdditionalInfo6"].ToString();    //Refund No/ RefundID
						//dr[6] = ds.Tables[0].Rows[jsy]["Gateway_Refund_Status"].ToString();   //Portal_Status
						dr[7] = ds.Tables[0].Rows[jsy]["TxnDate"].ToString();   //Txn date
						dr[8] = ds.Tables[0].Rows[jsy]["sendrefunddate"].ToString();     //Refund Intimated 
						dr[9] = ValidateMasterTable2(ds.Tables[0].Rows[jsy]["TxnReferenceNo"].ToString());    //API response
						dt2.Rows.Add(dr);					
					}
					
					Lblcount.Text=dt2.Rows.Count.ToString();		
					GridView1.DataSource = dt2;
					GridView1.DataBind();
					
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
	 }
     catch (Exception ex)
     {
            Label2.ForeColor = System.Drawing.Color.Red;
            Label2.Text = "Error:- "+ex.ToString();
     }
	  
    }
	
	public void RefundPrag(object sender, EventArgs e)
    {
        try 
		{
           if (dt2.Rows.Count > 0)
           {
                for (i = 0; i < dt2.Rows.Count; i++)
				//for (i = 5; i < 10; i++)
                {
					 
					if (dt2.Rows[i][6] != "Already Refunded") // && dt2.Rows[i][6] != "Not Found" )
					{						  
						ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                        using (WebClient client = new WebClient())
                        {
                            NameValueCollection vals = new NameValueCollection();
							vals.Add("RegistrationNo",dt2.Rows[i][1].ToString());
                            vals.Add("ID", dt2.Rows[i][2].ToString());
							vals.Add("ActualAmount", dt2.Rows[i][3].ToString());
                            vals.Add("RefundAmount", dt2.Rows[i][4].ToString());
							
							var response = client.UploadValues("https://epayment.dhbvn.org.in/NonEnergyRefundAPI.aspx","POST",vals);
							result = System.Text.Encoding.UTF8.GetString(response);
							
							//dt2.Rows[i][8] = result.ToString();
							console_response();
                        }
					}
					else
					{
						dt2.Rows[i][6] = "";	
					}  
						
				}
			
				for(i = dt2.Rows.Count-1; i >= 0; i--)
				{
						DataRow dr = dt2.Rows[i];
						if (dr["Portal Status"] == "")
							dr.Delete();
				}
				dt2.AcceptChanges();
				
				if (dt2.Rows.Count>0)
				{
					Lblcount.Text=dt2.Rows.Count.ToString();
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="No Records";
				}
            GridView1.DataSource = dt2;
			GridView1.DataBind();
            //dt2.Clear();
			//dt2.Dispose();
			//dt2 = null;
			//GC.Collect();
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
        Label2.Text = ex.Message.ToString();  
		}  
    }
	
	protected  void CheckRefundPrag(object sender, EventArgs e)
    {
        try 
		{
			if (dt2.Rows.Count > 0)
            {
                
				
				for (i = 0; i < dt2.Rows.Count; i++) 
				{
					if (dt2.Rows[i][6] != "Already Refunded" && dt2.Rows[i][6] != "Not Found" )
					{
						//jrefid = dt2.Rows[i][5].ToString();
						//jRefundID = dt2.Rows[i][6].ToString();
						jtxn = dt2.Rows[i][2].ToString();
						string responseData=Fire_API();
						//dt2.Rows[i][7] =Fire_API();
							segments = responseData.Split('|');
							dt2.Rows[i][7]  = responseData.Substring(responseData.IndexOf("value"),100);
							//n = segments.Length;
							//if (segments[0] == "0136")
                           //{
                                
								//dt2.Rows[i][8] = segments[3].ToString(); //103
							//	dt2.Rows[i][8] =responseData.Substring(0, 201);
                          // }
                          // else
                          // {
                          //    dt2.Rows[i][8]  = responseData.Substring(responseData.IndexOf("value"),50); 
								//segments = response.Split('"');
                                //n = segments.Length;
                               
                               // if (segments[41].Equals("10"))
                               // {
                               //     dt2.Rows[i][8] = segments[45].ToString()+" - "+segments[65].ToString();
									
                               // }
                               // else
                               // {
                               //      dt2.Rows[i][8] = segments[41].ToString();   //segments[79]; 
									 
                               // }
                           // }

					}
				}

			GridView1.DataSource = dt2;
			GridView1.DataBind();				
			
			dt2.Clear();
			dt2.Dispose();
			dt2 = null;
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
        Label2.Text = ex.Message.ToString();  
		}  
	}
	
	private string Fire_API()
	{
								ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
								using (WebClient client = new WebClient())
								{
								NameValueCollection vals = new NameValueCollection();   
							    //vals.Add("refid", jrefid);
								//vals.Add("RefundID", jRefundID);
								
								//var response = client.UploadValues("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST", vals);
								//var response = await client.UploadValuesAsync("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST",vals);
								//var response = client.UploadValuesTaskAsync("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST",vals);
								var  response = client.UploadValues("https://epayment.dhbvn.org.in/NonEnergyRefundAPI.aspx?checkstatus=1&Id=" + jtxn + "","POST", vals);
				
								result = Encoding.UTF8.GetString(response);
								//dt2.Rows[i][8] = result.ToString();
                                //lblresult.Text= result.ToString();
								//console_response_stat();
								
								//Task.Delay(1000).Wait();    //milliseconds
								//await Task.Delay(10000);
								//System.Threading.Thread.Sleep(3000);
								}
								
		 return result.ToString();
	}

	public void Fire_API2()
	{
		var uri = "https://epayment.dhbvn.org.in/checkRefundPaytm.aspx";
        
		var client = new HttpClient();                               //using System.Net.Http;
		try
		{
		   var values = new List<KeyValuePair<string, string>>();    //using System.Collections.Generic;
		 
		   // add values to data for post
		   values.Add(new KeyValuePair<string, string>("refid", jrefid));
		   values.Add(new KeyValuePair<string, string>("RefundID", jRefundID));
		  
		   FormUrlEncodedContent content = new FormUrlEncodedContent(values);
		  
		   // Post data
		   var task = client.PostAsync(uri, content);
		   
		   
		   //var response1 = await response.Content.ReadAsStringAsync();
		   // Access content as stream which you can read into some string
		   Console.WriteLine(task);
		   
		   //Console.WriteLine(response1.Content);

		   // Access the result status code
		   //Console.WriteLine(result.StatusCode);
		   
		   //result = Encoding.UTF8.GetString(response);
		   console_response_stat();
		}
		catch(AggregateException ex)
		{
			// get all possible exceptions which are thrown
			foreach (var item in ex.Flatten().InnerExceptions)
			{
				Console.WriteLine(item.Message);
			}
		}
	}
	
	public async Task Fire_API3()
	{
		
					await Task.Run(() =>
					{
								ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
								using (WebClient client = new WebClient())
								{
								NameValueCollection vals = new NameValueCollection();   
							    vals.Add("refid", jrefid);
								vals.Add("RefundID", jRefundID);
								
								var response = client.UploadValues("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST", vals);
								//var response = await client.UploadValuesAsync("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST",vals);
								//byte[] response = client.UploadValuesTaskAsync("https://epayment.dhbvn.org.in/checkRefundPaytm.aspx","POST",vals);
								
								result = Encoding.UTF8.GetString(response);
								//dt2.Rows[i][8] = result.ToString();
                                console_response_stat();
								
								//Task.Delay(1000).Wait();    //milliseconds
								//await Task.Delay(10000);
								
								}
								//UpdatePanel1.Update();
				
						});
			
			    //return lblresult.Text;	
		
		
	}
	
	public static async Task<string> Fire_API4()
	{
		using (var webClient = new WebClient())
            {
                _Default p = new _Default();
				var requestParameters = new NameValueCollection();
                
                requestParameters.Add("refid", p.jrefid);
                requestParameters.Add("RefundID", p.jRefundID);
               
                var url = "https://epayment.dhbvn.org.in/checkRefundPaytm.aspx";
                var responsebytes = await webClient.UploadValuesTaskAsync(url, "POST", requestParameters);
                var responsebody = Encoding.UTF8.GetString(responsebytes);
                //var obj = JsonConvert.DeserializeObject<JObject>(responsebody);
                //var token = obj["access_token"].Value<string>();
			    Console.WriteLine(responsebody);
				return responsebody;	

                
            }
		
	}
	
	public void console_response()
	{
                            
                            segments = result.Split('|');
							n = segments.Length;
							if (segments[0] == "0136")
                            {
                                dt2.Rows[i][7] = segments[3].ToString(); 

                               // pr1.Text = segments[19] + " - " + segments[23];   //Status Message
                               // pr2.Text = segments[4] + " & " + segments[11];     //Order Id & Refund ID  98 , 69
                              //  pr3.Text = segments[6];     //Refund Type
                              //  pr4.Text = segments[9];    //Refund Requested
                              //  pr5.Text = segments[13];    //Refund Date
                              //  pr6.Text = "Billdesk";   //Gateway
                               // pr7.Text = segments[7] + " on " + segments[5];   //Amount Received
                               // pr8.Text = segments[8];    //Amount Refunded  //53
                               // pr9.Text = segments[2];     //Refund Refrenece ID
                               // pr10.Text = "Billdesk";   //Refund Pay Method
                               // pr11.Text = segments[12] + ", Ref Status - " + segments[10];		  //RRN
                            }
                            else
                            {
                                segments = result.Split('"');
                                n = segments.Length;
                                dt2.Rows[i][7] = segments[13].ToString();   
                                
                              //  pr1.Text = segments[37] + " - " + segments[45];   //Status Message
                              //  pr2.Text = segments[7] + " & " + segments[11];     //Order Id & Refund ID  98 , 69
                              //  pr3.Text = segments[89];     //Refund Type
                              //  pr4.Text = segments[57];    //Refund Requested
                              //  pr5.Text = segments[65];    //Refund Date
                              //  pr6.Text = segments[77] ;   //Gateway
                              //  pr7.Text = segments[33];   //Amount Received
                              //  pr8.Text = segments[61];    //Amount Refunded  //53
                              //  pr9.Text = segments[85];     //Refund Refrenece ID
                              //  pr10.Text = segments[81];   //Refund Pay Method
                              //  pr11.Text = segments[21] + ", BANK TXN ID - " + segments[73];		  //RRN
                            }

							
	}

    public void console_response_stat()
	{
                            
                            segments = result.Split('|');
							n = segments.Length;
							if (segments[0] == "0136")
                            {
                                dt2.Rows[i][8] = segments[3].ToString(); //103
								lblresult.Text= segments[3].ToString();

                            }
                            else
                            {
                                segments = result.Split('"');
                                n = segments.Length;
                               
                                if (segments[41].Equals("10"))
                                {
                                    dt2.Rows[i][8] = segments[45].ToString()+" - "+segments[65].ToString();
									lblresult.Text= segments[45].ToString()+" - "+segments[65].ToString();
                                }
                                else
                                {
                                     dt2.Rows[i][8] = segments[41].ToString();   //segments[79]; 
									 lblresult.Text= segments[41].ToString();   //segments[79];
                                }
                            }

							
	}

	public void ExcelUpload()
	{
		dt= new DataTable();
		//dt.Clear();
		//Open the Excel file using ClosedXML.
        using (XLWorkbook workBook = new XLWorkbook(FileUpload2.PostedFile.InputStream))   //FileUpload1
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
			//dt.Columns.Add("API Response");    //dt.Columns.Add("APIResponse", typeof(string));
			//GridView1.DataSource = dt;
            //GridView1.DataBind();
        }
	}

	public void ExcelUpload2()
	{
		dt4= new DataTable();
		//dt4.Clear();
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
                        dt4.Rows[dt4.Rows.Count - 1][i] = cell.Value.ToString();
                        i++;
                    }
                }
			 
            }
			//dt4.Columns.Add("API Response");    //dt.Columns.Add("APIResponse", typeof(string));
        }
	}

	public void CreateMasterTable()
	{
		//dt2=dt1.Copy();
		dt2= new DataTable();
		dt2.Clear();
		dt2.Columns.Add("Customer ID");      //0
		dt2.Columns.Add("Registration No");  //1
		dt2.Columns.Add("TXN ID");           //2
		dt2.Columns.Add("Actual Amount");    //3
		dt2.Columns.Add("Refund Amount");    //4
		//dt2.Columns.Add("refid");          
		dt2.Columns.Add("Refund No");        //5
		dt2.Columns.Add("Portal Status");    //6
		dt2.Columns.Add("API Response");     //7
		
		if (dt.Rows.Count > 0)
        {
			for (int i = 0; i < dt.Rows.Count; i++)
            {
				string regno = dt.Rows[i][2].ToString();
				//string order_id = dt.Rows[i][0].ToString()+"_"+regno.Substring(1)+"_"+dt.Rows[i][1].ToString();
				
				DataRow dr = dt2.NewRow();
				dr[0] = dt.Rows[i][1].ToString();     //Customer ID
				dr[1] = regno.Substring(1);           //RegistrationNo
				dr[2] = dt.Rows[i][0].ToString();     //Txn ID
				dr[3] = dt.Rows[i][5].ToString();     //ActualAmount
				dr[4] = dt.Rows[i][10].ToString();    //RefundAmount
				//dr[5] = order_id;                     //Order ID /refid
				dr[5] = dt.Rows[i][8].ToString();    //Refund No/ RefundID
				dr[6] = "";    						  //Portal_Status
				dr[7] = "";    						  //API response
				dt2.Rows.Add(dr);
			}
			
		}
		Lblcount.Text=dt2.Rows.Count.ToString();	
	}
	
	public void ValidateMasterTable()
	{
		ds = new DataSet();
        
		if (dt2.Rows.Count > 0)
        {
			for (int i = 0; i < dt2.Rows.Count; i++)
            {
				query = "select bd.IsChargeBack from applicationform AF inner join Billdesk BD ON AF.ApplicationNumber=BD.CustomerID AND BD.AuthStatus = '0300' where AF.discardconnectionstatus=1 AND AF.ApplicationFeePaymentMode=2 and ISNULL(AF.istestingconnection,0)=0 and af.ApplicationNumber='" + dt2.Rows[i][0].ToString() + "'"; 
        
				//CASE WHEN AF.discardconnectionstatus = 1 THEN 'Cancelled/Rejected' WHEN af.discardconnectionstatus = 0 THEN 'Connection Approved/Released' ELSE 'In Progress' END AS Discard_Status
				//CASE WHEN af.PaymentMode = 2 and AF.ApplicationFeePaymentMode=2 THEN 'Online' ELSE 'Offline' END AS Payment_Mode
				//CASE WHEN af.IsChargeBack = 0 THEN 'Not Yet' WHEN af.IsChargeBack = 1 THEN 'Refund Initiated/Pending' WHEN af.IsChargeBack = 3 THEN 'Refunded by Gateway' ELSE 'Sub Division Manual Payment' END AS App_Refund_Status
				//CASE WHEN bd.IsChargeBack = 0 THEN 'Not Yet' WHEN bd.IsChargeBack = 1 THEN 'Refunded to Consumer' WHEN bd.IsChargeBack = 2 THEN 'Refund Dispute/Duplicate' ELSE 'Old S/D Refund' END AS Gateway_Refund_Status
				//CASE WHEN bd.AdditionalInfo6 = 1 THEN 'Initial Payment' WHEN bd.AdditionalInfo6 = 2 THEN 'Demand Notice Payment' WHEN bd.AdditionalInfo6 = 4 THEN 'Other payment' ELSE 'Others' END AS AdditionalInfo6
		
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params =
											{
											
											};
				ds.Clear();
				ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
						if (ds.Tables[0].Rows[0]["IsChargeBack"].ToString()=="0")
						{
							dt2.Rows[i][6] = "Pending";
						}
						else if(ds.Tables[0].Rows[0]["IsChargeBack"].ToString()=="1")
						{
							dt2.Rows[i][6] = "Already Refunded";
						}
					
				}
				else
				{
				dt2.Rows[i][7] = "Not Found";	
				
				}
				
				
			}
			
		}
	}
	
	public string ValidateMasterTable2(string txn)
	{
				query = "SELECT  top 1 response FROM RefundResponse WHERE txnrefid = '" + txn + "' and response not like '%Request already Received, Kindly Wait%' order by date desc"; 
				
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
				ds1 = new DataSet();
				ds1 = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close(); 
				
				if (ds1.Tables.Count > 0 && ds1.Tables[0].Rows.Count > 0)
				{
					return ds1.Tables[0].Rows[0]["response"].ToString();
				}
				else
				{
					return "Not Found";	
				
				}
		
	}
	
	protected void ValidatePayment(object sender, EventArgs e)
	{
	   try
	   {
			if (dt4.Rows.Count > 0)
			{
				ds=new DataSet();
				dt4.Columns.RemoveAt(9);
				dt4.Columns.RemoveAt(9);
				dt4.Columns.Add("Payment Demanded");
				dt4.Columns.Add("Difference");
				dt4.AcceptChanges();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
					if ( (dt4.Rows[i][6].ToString().Trim() != string.Empty) && (dt4.Rows[i][6].ToString().Trim() != "Net Metering") )
					{
					
					//NOte: demand notice at pragyware is 3 where in Billdesk table it is 2          
					
					if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params =	{
											 new SqlParameter("@AppID",dt4.Rows[i][3]) ,
                                             new SqlParameter("@info",dt4.Rows[i][7]) ,
                                             new SqlParameter("@txn",dt4.Rows[i][1])  
                                         };
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "Anaylysis_4", Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								dt4.Rows[i][9] = ds.Tables[0].Rows[0]["AmountDue"].ToString();	
								decimal diff = Convert.ToDecimal(ds.Tables[0].Rows[0]["AmountDue"].ToString()) - Convert.ToDecimal(dt4.Rows[i][4].ToString());	
								if (diff==0.00M )
								{
									dt4.Rows[i][10]="";
								}
								else
								{
								dt4.Rows[i][10] = diff.ToString();
								}
								
					
						}
							
					}
					else
					{
						dt4.Rows[i][10]="";
					}
					
				}
				  
				for(i = dt4.Rows.Count-1; i >= 0; i--)
				{
					DataRow dr = dt4.Rows[i];
					if (dr["Difference"] == "")
					dr.Delete();
				}
				dt4.AcceptChanges();
				
				if (dt4.Rows.Count>0)
				{
					Lblcount.Text=dt4.Rows.Count.ToString();
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All Payments are Updated in the System and No Discrepancy Observed ";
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
				Label2.Text = "Error:- "+ex.Message.ToString();
		}
	  
	}
	
	protected void ValidatePayment2(object sender, EventArgs e)
	{
	   try
	   {
			if (dt4.Rows.Count > 0)
			{
				ds=new DataSet();
				dt4.Columns.RemoveAt(9);
				dt4.Columns.RemoveAt(9);
				dt4.Columns.Add("Payment Demanded");
				dt4.Columns.Add("Difference");
				dt4.AcceptChanges();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
					if ( (dt4.Rows[i][6].ToString().Trim() != string.Empty) && (dt4.Rows[i][6].ToString().Trim() != "Net Metering") )
					{
									
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params =	{
											 new SqlParameter("@AppID",dt4.Rows[i][3]) ,
                                             new SqlParameter("@info",dt4.Rows[i][7]) ,
                                             new SqlParameter("@txn",dt4.Rows[i][1])  
                                         };
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "Anaylysis_4", Params);
						con.Close();    
						      
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								//dt4.Rows[i][4] = ds.Tables[0].Rows[0]["AmountDue"].ToString()+" - "+ds.Tables[0].Rows[0]["TxnAmount"].ToString()+" - "+ds.Tables[0].Rows[0]["TxnReferenceNo"].ToString()+" - "+ds.Tables[0].Rows[0]["additionalinfo6"].ToString();	
								
								dt4.Rows[i][9] = ds.Tables[0].Rows[0]["AmountDue"].ToString();	
								decimal diff = Convert.ToDecimal(ds.Tables[0].Rows[0]["AmountDue"].ToString()) - Convert.ToDecimal(dt4.Rows[i][4].ToString());	
								dt4.Rows[i][10] = diff.ToString();
								
					
						}
						
					}
					
				}
				  
				if (dt4.Rows.Count>0)
				{
					Lblcount.Text=dt4.Rows.Count.ToString();
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All Payments Already Updated in System";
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
				Label2.Text = "Error:- "+ex.Message.ToString();
		}
	  
	}
	
	protected void ValidatePayment3(object sender, EventArgs e)
	{
	   try
	   {
			if (dt4.Rows.Count > 0)
			{
				dt2= new DataTable();
				dt2.Columns.Add("Date Time");      //0
				dt2.Columns.Add("ID");  //1
				dt2.Columns.Add("Registration No");           //2
				dt2.Columns.Add("Application No");     //3    
				dt2.Columns.Add("Received Amount");    //4
				dt2.Columns.Add("Agency");    //5
				dt2.Columns.Add("Mode");       //6     
				dt2.Columns.Add("Type");        //7
				dt2.Columns.Add("CaseID");    //8
				dt2.Columns.Add("API Time");    //9
				dt2.Columns.Add("Posting Time");  //10	
				dt2.Columns.Add("PostMsg");  //11
				
				
				//dt4.Columns.Add("API_EXECUTED");
				//dt4.AcceptChanges();
				string regno;
				ds=new DataSet();
				
				for (i = 0; i < dt4.Rows.Count; i++)
				{
					if ( (dt4.Rows[i][6].ToString().Trim() != string.Empty) && (dt4.Rows[i][6].ToString().Trim() != "Net Metering") )
					{
					regno = dt4.Rows[i][2].ToString();
					//NOte: demand notice at pragyware is 3 where in Billdesk table it is 2          
					
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					     
						SqlParameter[] Params =	{
											 new SqlParameter("@AppID",dt4.Rows[i][3]) ,
                                             new SqlParameter("@txn",dt4.Rows[i][1]), 
											 new SqlParameter("@reg",regno.Substring(1))
                                         };
						ds.Clear();
						ds = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "Anaylysis_4_A", Params);
						con.Close();        
						     
						if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
						{
								//dt4.Rows[i][11] = ds.Tables[0].Rows[0]["dtcreated"].ToString();	
								
								DataRow dr = dt2.NewRow();
								dr[0] = dt4.Rows[i][0].ToString();    
								dr[1] = dt4.Rows[i][1].ToString();      
								dr[2] = dt4.Rows[i][2].ToString();    
								dr[3] = dt4.Rows[i][3].ToString();  
								dr[4] = dt4.Rows[i][4].ToString();  
								dr[5] = dt4.Rows[i][5].ToString();
								dr[6] = dt4.Rows[i][8].ToString();
								dr[7] = dt4.Rows[i][6].ToString();
								dr[8] = dt4.Rows[i][7].ToString();
								dr[9] = ds.Tables[0].Rows[0]["dtcreated"].ToString();	
								dr[10] = dt4.Rows[i][9].ToString();
								dr[11] = dt4.Rows[i][10].ToString();
								dt2.Rows.Add(dr);		
						}
						
					}
					//else
					//{
					//	dt4.Rows[i][11]="";
					//}
					
				}
				  
				//for(i = dt4.Rows.Count-1; i >= 0; i--)
				//{
				//	DataRow dr = dt4.Rows[i];
				//	if (dr["API_EXECUTED"] == "")
				//	dr.Delete();
				//}
				//dt4.AcceptChanges();
				
				if (dt2.Rows.Count>0)  
				{
					Lblcount.Text=dt2.Rows.Count.ToString();
				}
				else
				{
					Lblcount.ForeColor = System.Drawing.Color.Red;
					Lblcount.Text="All Payments are Updated in the System and No Discrepancy Observed ";
				}
				
				GridView1.DataSource = dt2;
				GridView1.DataBind();
				dt4.Clear();
				dt4.Dispose();
				dt4 = null;
				dt2.Clear();
				dt2.Dispose();
				dt2 = null;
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
				Label2.Text = "Error:- "+ex.Message.ToString();
		}
	  
	}
	
	protected void collectionMismatch1(object sender, EventArgs e)
	{
		try
		{
						if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params =	{};
						ds=new DataSet();
						ds = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "Anaylysis_5", Params);
						con.Close();        
						      
						if (ds.Tables[0].Rows.Count > 0)
						{
							Lblcount.Text=ds.Tables[0].Rows.Count.ToString();		
							
							GridView1.DataSource = ds;
							GridView1.DataBind();
					
						}
						else
						{
							 Response.Write("<script>alert('No Records Found')</script>");
						}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.Message.ToString();
		}
	  
	}
	
	protected void collectionMismatch2(object sender, EventArgs e)
	{
		try
		{
				     	if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
						con.Open();
					
						SqlParameter[] Params =	{};
						ds=new DataSet();
						ds = SqlHelper.ExecuteDataset(constr,  CommandType.StoredProcedure, "Anaylysis_6", Params);
						con.Close();        
						      
						if (ds.Tables[0].Rows.Count > 0)
						{
							Lblcount.Text=ds.Tables[0].Rows.Count.ToString();		
							
							GridView1.DataSource = ds;
							GridView1.DataBind();
					
						}
						else
						{
							 Response.Write("<script>alert('No Records Found')</script>");
						}
			
		}
		catch (Exception ex)
		{
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.Message.ToString();
		}
	  
	}
	
	protected void Billdeskpayment(object sender, EventArgs e)
    {
	
		try
		{
			dt3= new DataTable();
			dt3.Clear();
			
			query = " SELECT AF.[DATE],AF.ApplicationNumber, AF.TOTALINITIALPAYMENTAMOUNT as Payment , AF.ConnectionType, AF.receiptnumber,'' as Response,'' as Dated FROM  applicationform AS AF  left outer JOIN BillDesk AS BD  ON  AF.ApplicationNumber=BD.CustomerID and BD.AuthStatus = '0300'  WHERE  bd.customerid is null AND AF.Cscstatus =0 AND Isnull(AF.IsTestingConnection,0)=0 and isnull(AF.DiscardConnectionStatus,0)=0 and isnull(AF.ApplicationFeePaymentMode,0)=0  and AF.ApplicationStatus=1 and AF.DocumentUploadedStatus=1 and af.Mode=1 and AF.TOTALINITIALPAYMENTAMOUNT is not null and AF.PaymentMode is null and Convert(date,AF.[Date]) >= Convert(date,getdate()-7) order by AF.[DATE] desc"; 
            //and AF.PaymentMode is null  and  Convert(date,AF.[Date]) >= Convert(date,getdate()-7) 
			
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
				ds = new DataSet(); 
				ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					dt3=ds.Tables[0];
					Lblcount.Text=ds.Tables[0].Rows.Count.ToString();		
					//pay_verify();
					GridView1.DataSource = dt3;
					GridView1.DataBind();
				
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
		 }
		 catch (Exception ex)
		 {
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.Message.ToString();
		 }
	  
    }
	
	protected void CSCpayment(object sender, EventArgs e)
    {
		
		try
		{
			dt3= new DataTable();
			dt3.Clear();
			query = "SELECT AF.[DATE],AF.ApplicationNumber,AF.TOTALINITIALPAYMENTAMOUNT as Payment,AF.ConnectionType, AF.receiptnumber FROM  applicationform AS AF  left outer JOIN CSCPAyment AS CS  ON  AF.ApplicationNumber=CS.APPLICATIONNO  WHERE CS.APPLICATIONNO is null AND AF.Cscstatus =1 AND isnull(AF.ApplicationFeePaymentMode,0)=0 and AF.ApplicationStatus=1 AND AF.DocumentUploadedStatus=1 AND isnull(AF.DiscardConnectionStatus,0)=0  and af.Mode=1 AND Isnull(AF.IsTestingConnection,0)=0 and AF.TOTALINITIALPAYMENTAMOUNT is not null order by AF.[DATE] desc"; 
        
				if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
				
				SqlParameter[] Params ={};
											
				ds = new DataSet(); 
				ds = SqlHelper.ExecuteDataset(constr, CommandType.Text, query, Params);
				con.Close();        
				if (ds.Tables[0].Rows.Count > 0)
				{
					dt3=ds.Tables[0];
					Lblcount.Text=ds.Tables[0].Rows.Count.ToString();		
					GridView1.DataSource = dt3;
					GridView1.DataBind();
				
				}
				else
				{
				 Response.Write("<script>alert('No Records Found')</script>");
						
				}
			
		 }
		 catch (Exception ex)
		 {
				Label2.ForeColor = System.Drawing.Color.Red;
				Label2.Text = "Error:- "+ex.Message.ToString();
		 }
	  
    }

	public void pay_verify()
	{
		
        
		if (dt3.Rows.Count > 0)
        {
			//for (i = 0; i < dt3.Rows.Count; i++)
			for (i = 0; i < 25; i++)
            {
					if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
					con.Open();
					
					cmd = new SqlCommand("SELECT  *   FROM billdeskResponse WHERE RegistrationNumber LIKE '%" + dt3.Rows[i][1].ToString() + "'", con);
					cmd.CommandType = CommandType.Text;
					 //cmd.Parameters.AddWithValue("@SOCIETYID", SqlDbType.NVarChar).Value=Session["SOCIETYID"].ToString();
					cmd.CommandTimeout = 0; 
					sda = new SqlDataAdapter(cmd);
					 ds1=new DataSet();
					 sda.Fill(ds1);
					 con.Close();
			
					if (ds1.Tables[0].Rows.Count > 0)
					{
						string rno = ds1.Tables[0].Rows[0]["response"].ToString();
						string[] segment_s = rno.Split('|');
						
						dt3.Rows[i][6] = segment_s[1]+"-"+segment_s[4]+"-"+segment_s[5];	
						dt3.Rows[i][7] = ds1.Tables[0].Rows[0]["datecreated"].ToString();					
					}
				
			}
			
		}
	
	}

	protected void ExportToExcel(object sender, EventArgs e) //(DataTable dt, string FileName)
    {

       // DataGrid dgGrid = new DataGrid();
       // dgGrid.DataSource = dt;

        //dgGrid.DataBind();
        //dgGrid.RenderControl(hw);
		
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
	
	
}
