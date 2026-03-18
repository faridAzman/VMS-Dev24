<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Visitor.Master" CodeBehind="Dashboard.aspx.vb" Inherits="vms.Dashboard" %>

<%@ MasterType VirtualPath="~/Visitor.Master" %>
<%@ Register Assembly="DevExpress.Web.v24.1, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script type="text/javascript">
        //This is to set the commmand of Oil Blending Date grid view.
        function IsCustomToolbarCommand(command) {
            if (command == "customQuery" || command == "customNew" || command == "customEdit") {
                return true;
            }
            else {
                return false;
            }
        }

        function OnToolbarItemClick(s, e) {
            if (IsCustomToolbarCommand(e.item.name)) {
                if (e.item.name == "customNew") {
                    e.processOnServer = false;
                    e.usePostBack = false;

                    var recordID = hf.Get("val_RecordID");
                    txtVisitorID_ShowText.SetText(recordID);

                    var docNo = hf.Get("val_docNo");
                    txtDocNo_ShowText.SetText(docNo);
                    txtAction.SetText("NEW");

                    ASPxClientEdit.ClearEditorsInContainerById(popup_EditData, 'ValidateKeyGroup', true);
                    popup_EditData.SetHeaderText("New Data");
                    popup_EditData.Show();
                    popup_EditData.PerformCallback();
                }
                else {
                    if (e.item.name == "customEdit") {
                        e.processOnServer = false;
                        e.usePostBack = false;

                        var recordID = hf.Get("val_recordID");
                        txtVisitorID_ShowText.SetText(recordID);

                        var docNo = hf.Get("val_docNo");
                        txtDocNo_ShowText.SetText(docNo);
                        txtAction.SetText("EDIT");

                        ASPxClientEdit.ClearEditorsInContainerById(popup_EditData, 'ValidateKeyGroup', true);
                        popup_EditData.SetHeaderText("Edit Data");
                        popup_EditData.Show();
                        popup_EditData.PerformCallback();
                    }
                    else {
                        e.processOnServer = true;
                        e.usePostBack = true;
                    }
                }
            }
        }

        function OnClick_CancelPopup(s, e) {
            popup_EditData.Hide();
        }

        function OnClick_UpdateRefresh(s, e) {
            var act = txtAction.GetText();
            cp_Update.PerformCallback(act);
        }

        function OnCallbackComplete_cp_Update(s, e) {
            var returnString = e.result;
            var values = returnString.split('|');
            var err = values[0];
            var msg = values[1];

            if (err == '0') {
                popup_EditData.Hide();
                ASPxGridView1.Refresh();
            }
            else {
                lblPageMsg.SetText(msg);
                lblPageMsg.SetVisible(true);
                //alert(msg);
            }
        }

        function OnFocusedRowChanged(s, e) {
            ASPxGridView1.GetRowValues(ASPxGridView1.GetFocusedRowIndex(), 'VisitorID;DocNo', OnGetRowValues);
        }

        var vRecordID;
        var sDocNo;

        function OnGetRowValues(values) {
            if (values.length < 1) {
                alert("No row is selected.");
            }
            else {
                vRecordID = values[0];
                sDocNo = values[1];

                hf.Set("val_recordID", vRecordID);
                hf.Set("val_docNo", sDocNo);
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="padding: 5px;">

        <div>&nbsp;</div>

        <div class="container1">
            <dx:ASPxLabel ID="ASPxLabel5" runat="server" Text="Live Visiting Information (Summary)"
                Font-Bold="true" Theme="MetropolisBlue" Font-Size="18px">
            </dx:ASPxLabel>
        </div>

        <div>
            <dx:ASPxLabel ID="lblScreenNbr" runat="server" Text="" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblUserID" runat="server" Text="lblUserID" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblIP" runat="server" Text="lblIP" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblErrMsg" runat="server" Text="lblErrMsg" Visible="false">
            </dx:ASPxLabel>
        </div>

        <div>
            <dx:ASPxLabel ID="lblLoginUser" runat="server" Text="" ForeColor="Blue">
            </dx:ASPxLabel>
        </div>

        <div>&nbsp;</div>

        <div>
        </div>
    </div>

    <div>
    </div>

    <div>
    </div>

</asp:Content>
