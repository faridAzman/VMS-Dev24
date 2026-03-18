<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Visitor.Master" CodeBehind="Visitor_History.aspx.vb" Inherits="vms.Visitor_History" %>

<%@ MasterType VirtualPath="~/Visitor.Master" %>
<%@ Register Assembly="DevExpress.Web.v24.1, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script type="text/javascript">
        //This is to set the commmand of grid view.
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

                    //var recordID = hf.Get("val_RecordID");
                    //txtVisitorID_ShowText.SetText(recordID);

                    var ID = hf.Get("val_ID");
                    txtDocNo_ShowText.SetText(ID);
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

                        //var recordID = hf.Get("val_recordID");
                        //txtVisitorID_ShowText.SetText(recordID);

                        var ID = hf.Get("val_ID");
                        txtDocNo_ShowText.SetText(ID);
                        txtAction.SetText("EDIT");

                        ASPxClientEdit.ClearEditorsInContainerById(popup_EditData, 'ValidateKeyGroup', true);
                        popup_EditData.SetHeaderText("Edit Data");
                        popup_EditData.Show();
                        popup_EditData.PerformCallback({ id: ID });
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
            ASPxGridView1.GetRowValues(ASPxGridView1.GetFocusedRowIndex(), 'ID', function (values) {
                if (values) {
                    vID = values;
                    hf.Set("val_ID", vID);
                } else {
                    hf.Set("val_ID", null);
                }
            });
        }


    </script>

    <script type="text/javascript">

        var needToSendCallback_NoID = false;

        function OnSelectedIndexChanged_NoID(s, e) {
            if (!cb_NoID.InCallback()) {
                cb_NoID.PerformCallback();
            }
            else {
                needToSendCallback_NoID = true;
            }
        }

        function OnCallbackComplete_NoID(s, e) {
            if (needToSendCallback_NoID == true) {
                needToSendCallback_NoID = false;
                cb_NoID.PerformCallback();
            }
            else {
                var resultString = e.result;
                txtVisitorName.SetValue(resultString);
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="padding: 5px;">

        <div>&nbsp;</div>

        <div class="container1">
            <dx:ASPxLabel ID="ASPxLabel5" runat="server" Text="Visitor History List"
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
            <dx:ASPxGridView ID="ASPxGridView1" runat="server" ClientInstanceName="ASPxGridView1"
                AutoGenerateColumns="False" DataSourceID="SqlDataSource1" KeyFieldName="ID" Theme="MetropolisBlue"
                OnToolbarItemClick="ASPxGridView1_ToolbarItemClick" Width="100%">

                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" FocusedRowChanged="OnFocusedRowChanged" />

                <SettingsAdaptivity>
                    <AdaptiveDetailLayoutProperties ColCount="1">
                    </AdaptiveDetailLayoutProperties>
                </SettingsAdaptivity>

                <SettingsBehavior AllowFocusedRow="True" EnableCustomizationWindow="true" AllowEllipsisInText="true"></SettingsBehavior>
                <SettingsDataSecurity AllowDelete="False" AllowEdit="True" AllowInsert="True" />
                <SettingsEditing Mode="PopupEditForm"></SettingsEditing>

                <SettingsPager Position="Bottom" ShowDisabledButtons="true" ShowNumericButtons="true">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    <Summary Visible="true" />
                </SettingsPager>

                <SettingsPopup>
                    <EditForm Modal="true" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter"></EditForm>
                    <HeaderFilter Height="300">
                        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="400" />
                    </HeaderFilter>
                </SettingsPopup>

                <SettingsResizing ColumnResizeMode="Control" Visualization="Live" />

                <Settings ShowFilterRow="True" AutoFilterCondition="Contains" HorizontalScrollBarMode="Auto" />
                <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                <Toolbars>
                    <dx:GridViewToolbar>
                        <Items>
                            <dx:GridViewToolbarItem Command="Custom" Text="Refresh" Name="customQuery" BeginGroup="true">
                                <Image IconID="richedit_updatefield_16x16">
                                </Image>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Custom" Text="New" Name="customNew" BeginGroup="true" Visible="false">
                                <Image IconID="actions_new_16x16">
                                </Image>
                            </dx:GridViewToolbarItem>
                            <%--<dx:GridViewToolbarItem Command="Custom" Text="Edit" Name="customEdit" BeginGroup="true">
                                <Image IconID="edit_edit_16x16">
                                </Image>
                            </dx:GridViewToolbarItem>--%>
                            <dx:GridViewToolbarItem Command="ExportToXlsx" Text="Export" BeginGroup="true" AdaptivePriority="2">
                                <Image IconID="export_exporttoxlsx_16x16office2013"></Image>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search..." Height="100%" Width="200" Theme="MetropolisBlue">
                                        <Buttons>
                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                        </Buttons>
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>

                <Columns>
                    <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Caption="No" Width="50px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="NoID" VisibleIndex="1" Caption="ID No">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TypeID" VisibleIndex="2" Caption="ID Type">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="VisitorName" VisibleIndex="3" Caption="Name">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Company" VisibleIndex="4" Caption="Company">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PhoneNo" VisibleIndex="5" Caption="Phone No">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Gender" VisibleIndex="6" Caption="Gender">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Category" VisibleIndex="7" Caption="Category" Width="130px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SubCategory" VisibleIndex="8" Caption="Sub Category" Width="130px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="VehicleType" VisibleIndex="9" Caption="Vehicle Type" Width="130px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="VehicleNo" VisibleIndex="10" Caption="Vehicle No" Width="130px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Location" VisibleIndex="11" Caption="Location" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Duration" VisibleIndex="12" Caption="Duration" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PersonToMeet" VisibleIndex="13" Caption="Person To Meet" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="RegisterNo" VisibleIndex="14" Caption="Register No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="ArrivalTime" VisibleIndex="15" Caption="Arrival Time">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy hh:mm tt" EditFormat="Custom" Width="170px">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="ContainerNo_IN" VisibleIndex="16" Caption="Container No IN" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ContainerNo_OUT" VisibleIndex="17" Caption="Container No OUT" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="IsotankNo_IN" VisibleIndex="18" Caption="Isotank No IN" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="IsotankNo_OUT" VisibleIndex="19" Caption="Isotank No OUT" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SealNo_IN" VisibleIndex="20" Caption="Seal No IN" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SealNo" VisibleIndex="21" Caption="Seal No OUT" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Transporter" VisibleIndex="22" Caption="Transporter" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="23" Caption="Name" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TrailerNo" VisibleIndex="24" Caption="Trailer No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Remark" VisibleIndex="25" Caption="Remark" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="CheckInTime" VisibleIndex="26" Caption="Time In">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy hh:mm tt" Width="170px">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="CheckOutTime" VisibleIndex="27" Caption="Time Out">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy hh:mm tt" Width="170px">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <%--<dx:GridViewDataTextColumn FieldName="Upd_User" VisibleIndex="18" Caption="Update User">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="Upd_DateTime" VisibleIndex="19" Caption="Update Date">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy" EditFormat="Custom" EditFormatString="dd/MM/yyyy">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>--%>
                </Columns>

                <Styles>
                    <Header HorizontalAlign="Center" Wrap="True"></Header>
                    <AlternatingRow Enabled="true" />
                    <FocusedRow BackColor="#c6e2ff" ForeColor="Black">
                    </FocusedRow>
                </Styles>

            </dx:ASPxGridView>
        </div>
    </div>

    <div>
        <dx:ASPxHiddenField ID="hf" runat="server" ClientInstanceName="hf"></dx:ASPxHiddenField>

        <dx:ASPxCallback ID="cp_Update" runat="server" ClientInstanceName="cp_Update" OnCallback="cp_Update_Callback">
            <ClientSideEvents CallbackComplete="OnCallbackComplete_cp_Update" />
        </dx:ASPxCallback>

        <dx:ASPxPopupControl ID="popup_EditData" runat="server" ClientInstanceName="popup_EditData" Modal="true" AllowDragging="true" AllowResize="true"
            PopupAction="None" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowCloseButton="false"
            Theme="MetropolisBlue" OnWindowCallback="popup_EditData_WindowCallback" Width="600px">

            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <dx:ASPxTextBox ID="txtDocNo_ShowText" runat="server" ClientInstanceName="txtDocNo_ShowText" Width="170px" Theme="MetropolisBlue" ReadOnly="true" ClientVisible="false"></dx:ASPxTextBox>
                    <dx:ASPxTextBox ID="txtAction" runat="server" ClientInstanceName="txtAction" Width="170px" Theme="MetropolisBlue" ReadOnly="true" ClientVisible="false"></dx:ASPxTextBox>

                    <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" Theme="MetropolisBlue" DataSourceID="SqlDataSource2">
                        <Items>
                            <dx:LayoutGroup ColCount="2" ColSpan="1" ColumnCount="2" GroupBoxDecoration="None">
                                <Items>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="NoID" Caption="ID No">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboNoID" runat="server" ValueType="System.String" Theme="MetropolisBlue" TextFormatString="{0}"
                                                    ValueField="NoID" DropDownStyle="DropDownList" EnableCallbackMode="true"
                                                    IncrementalFilteringMode="Contains" OnCustomFiltering="cboNoID_CustomFiltering">
                                                    <ValidationSettings ValidationGroup="ValidateKeyGroup">
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                    <Columns>
                                                        <dx:ListBoxColumn FieldName="NoID">
                                                        </dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="VisitorName">
                                                        </dx:ListBoxColumn>
                                                    </Columns>
                                                    <ClientSideEvents SelectedIndexChanged="OnSelectedIndexChanged_NoID" />
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="TypeID">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboTypeID" runat="server" ValueType="System.String" Theme="MetropolisBlue">
                                                    <Items>
                                                        <dx:ListEditItem Text="IC" Value="IC" />
                                                        <dx:ListEditItem Text="Passport" Value="Passport" />
                                                        <dx:ListEditItem Text="Driving License" Value="Driving License" />
                                                        <dx:ListEditItem Text="Vehicle License" Value="Vehicle License" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="VisitorName" Caption="Name">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtVisitorName" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtVisitorName">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Company">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtCompany" runat="server" Width="170px" Theme="MetropolisBlue">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="PhoneNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtPhoneNo" runat="server" Width="170px" Theme="MetropolisBlue">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Gender">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboGender" runat="server" ValueType="System.String" Theme="MetropolisBlue">
                                                    <Items>
                                                        <dx:ListEditItem Text="Male" Value="Male" />
                                                        <dx:ListEditItem Text="Female" Value="Female" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Category">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboCategory" runat="server" ValueType="System.String" Theme="MetropolisBlue">
                                                    <Items>
                                                        <dx:ListEditItem Text="Container" Value="Container" />
                                                        <dx:ListEditItem Text="Courier" Value="Courier" />
                                                        <dx:ListEditItem Text="Interview" Value="Interview" />
                                                        <dx:ListEditItem Text="Scrap Lorry" Value="Scrap Lorry" />
                                                        <dx:ListEditItem Text="Supplier (Store)" Value="Supplier (Store)" />
                                                        <dx:ListEditItem Text="Tanker" Value="Tanker" />
                                                        <dx:ListEditItem Text="Contractor" Value="Contractor" />
                                                        <dx:ListEditItem Text="Supplier" Value="Supplier" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Location">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboLocation" runat="server" ValueType="System.String" Theme="MetropolisBlue">
                                                    <Items>
                                                        <dx:ListEditItem Text="493" Value="493" />
                                                        <dx:ListEditItem Text="551" Value="551" />
                                                        <dx:ListEditItem Text="568" Value="568" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="CheckOutTime" Caption="Check Out">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxButton ID="btnCheckOut" runat="server" Text="-" Width="50px" OnClick="btnCheckOut_Click"></dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:EmptyLayoutItem ColSpan="1">
                            </dx:EmptyLayoutItem>
                        </Items>
                    </dx:ASPxFormLayout>

                    <div>
                    </div>

                    <table style="float: right; padding-left: 8px;">
                        <tr>
                            <td>
                                <dx:ASPxButton ID="btnUpdate" runat="server" Text="Update" AutoPostBack="false" ValidationGroup="ValidateKeyGroup" CausesValidation="true">
                                    <ClientSideEvents Click="OnClick_UpdateRefresh" />
                                </dx:ASPxButton>
                            </td>
                            <td>&nbsp;&nbsp;&nbsp;&nbsp;</td>
                            <td>
                                <dx:ASPxButton ID="btnCancel_Popup" runat="server" Text="Cancel" AutoPostBack="false">
                                    <ClientSideEvents Click="OnClick_CancelPopup" />
                                </dx:ASPxButton>
                            </td>
                        </tr>
                    </table>

                    <dx:ASPxLabel ID="lblPageMsg" runat="server" ClientInstanceName="lblPageMsg" ForeColor="Red" EncodeHtml="false"></dx:ASPxLabel>

                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
    </div>

    <div>
        <dx:ASPxCallback ID="cb_NoID" runat="server" ClientInstanceName="cb_NoID" OnCallback="cb_NoID_Callback">
            <ClientSideEvents CallbackComplete="OnCallbackComplete_NoID" />
        </dx:ASPxCallback>
    </div>

    <div>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSource2" runat="server" InsertCommand="INSERT INTO [VS_Visitor_CheckInOut_TEST] ([NoID], [TypeID], [VisitorName], [Company], [PhoneNo], [Gender], [Category], [Location], [Upd_User], [Upd_DateTime]) 
            VALUES (@NoID, @TypeID, @VisitorName, @Company, @PhoneNo, @Gender, @Category, @Location, @Upd_User, @Upd_DateTime)"
            UpdateCommand="UPDATE [VS_Visitor_CheckInOut_TEST] SET [NoID] = @NoID, [TypeID] = @TypeID, [VisitorName] = @VisitorName, [Company] = @Company, [PhoneNo] = @PhoneNo, [Gender] = @Gender, 
            [Category] = @Category, [Location] = @Location, [Upd_User] = @Upd_User, [Upd_DateTime] = @Upd_DateTime WHERE [ID] = @ID">

            <InsertParameters>
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboNoID" Name="NoID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboTypeID" Name="TypeID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtVisitorName" Name="VisitorName" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtCompany" Name="Company" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtPhoneNo" Name="PhoneNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboGender" Name="Gender" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboCategory" Name="Category" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboLocation" Name="Location" PropertyName="Text" Type="String" />
                <asp:Parameter Name="Upd_User" Type="String" />
                <asp:Parameter Name="Upd_DateTime" Type="DateTime" />
                <asp:Parameter Name="ID" Type="Int32" />
            </InsertParameters>

            <UpdateParameters>
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboNoID" Name="NoID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboTypeID" Name="TypeID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtVisitorName" Name="VisitorName" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtCompany" Name="Company" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$txtPhoneNo" Name="PhoneNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboGender" Name="Gender" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboCategory" Name="Category" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$ASPxFormLayout1$cboLocation" Name="Location" PropertyName="Text" Type="String" />
                <asp:Parameter Name="Upd_User" Type="String" />
                <asp:Parameter Name="Upd_DateTime" Type="DateTime" />
                <asp:Parameter Name="ID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </div>

</asp:Content>
