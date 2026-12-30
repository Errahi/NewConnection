<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true" CodeFile="CSVDonload.aspx.cs" Inherits="CSVDonload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
<link rel="stylesheet" href="http://code.jquery.com/ui/1.10.3/themes/smoothness/jquery-ui.css" />
<script src="Scripts/Dashboard/MDDashBoardBind.js" type="text/javascript"></script>
<div>
 <div id="dvdownloadcsv" style="visibility:hidden"></div>
<asp:Button ID="btncsvdownload" class="btn btn-mini btn-danger no-radius pull-right" runat="server" Text="Download CSV File" OnClick="btncsvdownload_Click" />
<br />
<div id="attachment_poi" class="share_fm_dl">
<%--<a href="#" id="attachment_poi" class="dl_pop dgdrop-dropin-btn dgdrop-dropin-default">
<span class="dropin-btn-status"></span>Fetch from DigiLocker</a>
<label class="shared_link"> </label>--%>
</div>
<%--<div class="share_fm_dl" id="attachment_poi"></div> --%>

<%-- <button id="btncsvdownload" type="button" onclick="GetCSVReport();" class="btn btn-mini btn-danger no-radius pull-right">
                                <i class="icon-share-alt"></i><span>Download CSV File</span>
                            </button>--%>


</div>
<script type="text/javascript" src="https://117.239.114.217/requester/api/1/dl.js" id="dlshare" data-app-id="987654321" data-app-hash="45d9928dcb21e89c863996214937e46ded5d444c660a72b638bc7968b7f779dd" time-stamp="1447936086" data-upload-url="http://112.196.3.254/DigitalLockerApi/api/upload"></script>
<%--<script type="text/javascript" src="https://117.239.114.217/requester/api/1/dl.js" id="dlshare" data-app-id="987654321" data-app-hash="45d9928dcb21e89c863996214937e46ded5d444c660a72b638bc7968b7f779dd" time-stamp="1447936086" data-upload-url="WebService.asmx/UploadDoc"></script>--%>
<%--<script type="text/javascript" src="https://services.digitallocker.gov.in/requester/api/1/dl.js" id="dlshare" data-app-id="SHA-256" data-app-hash="YOUR_APP_HASH" time-stamp="30" data-upload-url="UploadReceipt.ashx"></script>--%>
</asp:Content>

