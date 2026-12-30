<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RefundResponseDH.aspx.cs" Inherits="RefundResponseDH" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html" />
    <title>UHBVN APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL</title>
    <meta name="author" content="Jake Rocheleau" />
    <%--<link rel="stylesheet" type="text/css" href="bootstrap/css/bootstrap.min.css" />--%>
    <style type="text/css">
        .datatable
        {
            width: 99%;
        }
        .submitbtn
        {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            height: 35px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            text-shadow: 1px 1px 0px rgba(0,0,0,0.3);
            overflow: hidden;
            outline: none;
            width: 200px;
        }
        
        .submitbtnNew
        {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            border-radius: 6px;
            color: #fff;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            height: 35px;
            outline: medium none;
            overflow: hidden;
            text-shadow: 1px 1px 0 rgba(0, 0, 0, 0.3);
            width: 100px;
        }
        
        .modal.fade.in
        {
            top: 5%;
        }
        
        .modal.fade
        {
            top: -25%;
            transition: opacity 0.3s linear 0s, top 0.3s ease-out 0s;
        }
        
        .fade.in
        {
            opacity: 1;
        }
        
        .modal
        {
            background-clip: padding-box;
            background-color: #fff;
            border: 1px solid rgba(0, 0, 0, 0.3);
            border-radius: 6px;
            box-shadow: 0 3px 7px rgba(0, 0, 0, 0.3);
            left: 50%;
            margin-left: -487px;
            outline: 0 none;
            position: fixed;
            top: 10%;
            width: 971px;
            z-index: 1050;
        }
        
        .fade
        {
            opacity: 0;
            transition: opacity 0.15s linear 0s;
        }
        
        .modal-header
        {
            background: #006dcc none repeat scroll 0 0;
            border-bottom: 3px solid #000000;
            padding: 9px 15px;
        }
        
        .btn:first-child
        {
        }
        
        button.btn, input.btn[type="submit"]
        {
            left: 0;
            top: 0;
        }
        
        .pull-right
        {
            float: right;
        }
        
        .btn-danger
        {
            background-color: #da4f49;
            background-image: linear-gradient(to bottom, #ee5f5b, #bd362f);
            background-repeat: repeat-x;
            border-color: #bd362f #bd362f #802420;
            color: #fff;
            text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.25);
        }
        
        .btn
        {
            background-color: #f5f5f5;
            background-image: linear-gradient(to bottom, #fff, #e6e6e6);
            background-repeat: repeat-x;
            border-bottom: 0 none #b3b3b3;
            border-radius: 4px;
            border-right: 0 none #e6e6e6;
            border-top: 0 none #e6e6e6;
            box-shadow: 0 1px 0 rgba(255, 255, 255, 0.2) inset, 0 1px 2px rgba(0, 0, 0, 0.05);
            color: #333;
            cursor: pointer;
            display: inline;
            font-size: 14px;
            line-height: 20px;
            margin-bottom: 0;
            padding: 0px 12px;
            text-align: center;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.75);
            vertical-align: middle;
        }
        
        .modal-body
        {
            max-height: 400px;
            overflow-y: auto;
            padding: 15px;
            position: relative;
        }
        
        label
        {
            display: block;
            margin-bottom: 5px;
            padding-top: 10px;
        }
    </style>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <link href="css/NewConStyle.css" rel="Stylesheet" type="text/css" />
    <link href="css/CalendarControl.css" rel="stylesheet" type="text/css" />
    <link href="css/wss.css" rel="stylesheet" type="text/css" />
    <link href="../css/bootstrap.css" rel="stylesheet" />
    <link href="../css/PaymentResponse/paymentResponse.css" rel="stylesheet" />
    <script type ="text/jscript" >
        $(document).ready(function () {
           // window.close();
        });
    
    
    </script>
</head>
<body>
   <div>
 

   <asp:Label runat ="server" ID ="lblMsg" ></asp:Label>
   </div>


</body>
</html>
