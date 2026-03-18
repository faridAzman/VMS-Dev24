<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Visitor.Master" CodeBehind="Visitor_CheckIn.aspx.vb" Inherits="vms.Visitor_CheckIn" %>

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

                        var ID = hf.Get("val_ID");
                        txtDocNo_ShowText.SetText(ID);
                        txtAction.SetText("EDIT");

                        ASPxClientEdit.ClearEditorsInContainerById(popup_EditData, 'ValidateKeyGroup', true);
                        popup_EditData.SetHeaderText("Edit Data");
                        popup_EditData.Show();
                        popup_EditData.PerformCallback(ID);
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

                var isIdSelected = s.GetSelectedIndex() > -1;
                if (isIdSelected) {
                    btnCheckIn.SetEnabled(true);
                    console.log("Button enabled");
                } else {
                    btnCheckIn.SetEnabled(false);
                    console.log("Button disabled");
                }
            }
        }

        function OnCallbackComplete_NoID(s, e) {
            console.log("Callback completed");

            if (needToSendCallback_NoID == true) {
                needToSendCallback_NoID = false;
                cb_NoID.PerformCallback();
            } else {
                var resultString = e.result;
                var values = resultString.split('|');
                console.log("Values returned from callback: ", values);

                if (values.length > 1) {
                    cboTypeID.SetValue(values[0]);
                    txtVisitorName.SetValue(values[1]);
                    txtCompany.SetValue(values[2]);
                    txtPhoneNo.SetValue(values[3]);
                    cboGender.SetValue(values[4]);
                    cboCategory.SetValue(values[5]);
                    cboSubCategory.SetValue(values[6]);
                    cboVehicleType.SetValue(values[7]);
                    txtVehicleNo.SetValue(values[8]);

                    // Apply the same logic as above after callback
                    var category = values[5];
                    var subCategory = values[6];

                    if (category === "Visitor" && subCategory === "Supplier") {
                        checkDelivery.SetEnabled(true);
                        txtDocNo.SetEnabled(true);
                    } else if (category === "Contractor") {
                        checkDelivery.SetEnabled(true);
                        txtDocNo.SetEnabled(true);
                    } else {
                        checkDelivery.SetEnabled(false);
                        txtDocNo.SetEnabled(false);
                    }

                    // New Logic: Show/Hide fields based on SubCategory
                    if (subCategory === "Tanker") {
                        ToggleCompanyVisibility(false);
                        ToggleTransporterVisibility(true);
                        ToggleTrailerNoVisibility(true);

                        // Check if cboTransporter or txtTrailerNo are empty
                        if (!cboTransporter.GetValue() || !txtTrailerNo.GetValue()) {
                            lblPageMsg2.SetText("Msg: For Sub Category 'Tanker', please insert Transporter & Trailer No");
                        } else {
                            lblPageMsg2.SetText(""); // Clear message if both have values
                        }
                    } else {
                        ToggleCompanyVisibility(true);
                        ToggleTransporterVisibility(false);
                        ToggleTrailerNoVisibility(false);
                        lblPageMsg2.SetText("");
                    }
                } else {
                    console.log("No valid data returned from callback.");
                }
            }
        }

        // Function to toggle the visibility of the Company LayoutItem
        function ToggleCompanyVisibility(show) {
            var companyItem = MainLayout.GetItemByName("Company");
            if (companyItem) {
                companyItem.SetVisible(show);
            }
        }

        // Function to toggle the visibility of the Transporter LayoutItem
        function ToggleTransporterVisibility(show) {
            var transporterItem = MainLayout.GetItemByName("Transporter");
            if (transporterItem) {
                transporterItem.SetVisible(show);
            }
        }

        // Function to toggle the visibility of the TrailerNo LayoutItem
        function ToggleTrailerNoVisibility(show) {
            var trailerNoItem = MainLayout.GetItemByName("TrailerNo");
            if (trailerNoItem) {
                trailerNoItem.SetVisible(show);
            }
        }

        function OnCategoryChanged(s, e) {
            // Clear existing items in Sub Category ComboBox
            cboSubCategory.ClearItems();

            // Get the selected Category
            var selectedCategory = s.GetValue();

            // Define Sub Categories based on the selected Category
            var subCategories = [];
            switch (selectedCategory) {
                case "Visitor":
                    subCategories = ["VIP", "Interview", "Authority", "Supplier", "Customer"];
                    break;
                case "Contractor":
                    subCategories = [""];
                    break;
                case "Employee":
                    subCategories = [""];
                    break;
                case "Delivery":
                    subCategories = ["Tanker/Isotank/Flexibag", "Container", "Scrap/Rubbish", "Courier"];
                    break;
                // Add more cases if needed
            }

            // Populate the Sub Category ComboBox with the relevant subcategories
            for (var i = 0; i < subCategories.length; i++) {
                cboSubCategory.AddItem(subCategories[i], subCategories[i]);
            }

            // Optionally select the first item by default
            if (subCategories.length > 0) {
                cboSubCategory.SetSelectedIndex(0);
            }
        }
    </script>

    <style type="text/css">
        /* Form Layout Styles */
        .FormLayout {
            border-radius: 8px;
            padding: 10px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        /* Input Fields */
        .dxpc-content .dxeEditArea,
        .dxpc-content .dxeTextBox,
        .dxpc-content .dxeDropDownEdit {
            border: 1px solid #D3D3D3;
            border-radius: 6px;
            padding-left: 5px; /* Space for icons */
            height: 20px;
        }

        /* Icons inside input fields */
        .input-icon {
            position: relative;
        }

            .input-icon input {
                padding-left: 36px;
            }

            .input-icon::before {
                content: '\f007'; /* Default user icon */
                font-family: FontAwesome;
                position: absolute;
                left: 10px;
                top: 50%;
                transform: translateY(-50%);
                color: #888;
                font-size: 14px;
            }

        /* Specific icons for fields */
        #txtPhoneNo + .input-icon::before {
            content: '\f095'; /* Phone icon */
        }

        /* Ensure the dropdown itself has rounded corners */
        .dxpc-content .dxeDropDownEdit,
        .dxpc-content .dxeDropDownEdit input,
        .dxpc-content .dxeDropDownEdit .dxeButtonEditSys {
            background: #ffffff;
            border-radius: 6px !important;
            box-shadow: none;
            overflow: hidden; /* Ensures child elements don’t break the radius */
        }

        /* Apply border-radius to dropdown popup */
        .dxpc-content .dx-dropdown,
        .dxpc-content .dxeListBox {
            border-radius: 6px !important;
            overflow: hidden;
        }

        /* Highlight on hover/focus */
        .dxpc-content .dxeDropDownEdit:hover,
        .dxpc-content .dxeDropDownEdit:focus {
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
        }

        /* Ensure dropdown button respects border-radius */
        .dxpc-content .dxeDropDownEdit .dxeButtonEditButton {
            border-top-right-radius: 6px !important;
            border-bottom-right-radius: 6px !important;
        }

        /* Ensure the EditArea itself has rounded corners */
        .dxpc-content .dxeEditArea,
        .dxpc-content .dxeEditArea input,
        .dxpc-content .dxeEditArea .dxeButtonEditSys {
            background: #ffffff;
            border-radius: 6px !important;
            box-shadow: none;
            overflow: hidden; /* Ensures child elements don’t break the radius */
            height: 100px !important;
        }

            /* Highlight on hover/focus */
            .dxpc-content .dxeEditArea:hover,
            .dxpc-content .dxeEditArea:focus {
                border-color: #3498db;
                box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
            }

            /* Ensure dropdown button respects border-radius */
            .dxpc-content .dxeEditArea .dxeButtonEditButton {
                border-top-right-radius: 6px !important;
                border-bottom-right-radius: 6px !important;
            }


        /* Section Headers with subtle dividers */
        .dxflHeader {
            font-weight: bold;
            border-bottom: 1px solid #ddd;
            padding-bottom: 5px;
            margin-bottom: 10px;
            font-size: 16px;
            color: #333;
        }

        .modal-container {
            border-radius: 10px;
            overflow: hidden; /* Ensures child elements respect the border-radius */
        }

        .modal-header {
            border-top-left-radius: 10px;
            border-top-right-radius: 10px;
        }

        /* Button Styles */
        .ButtonUpdate {
            background: #3498DB; /* Blue */
            border-radius: 4px;
            color: white;
            border: none;
            padding: 8px 16px;
            transition: background 0.3s ease-in-out;
        }

            .ButtonUpdate:hover {
                background-color: #217DBB; /* Darker shade of blue */
                color: white;
            }

        .ButtonCancel {
            background: #E74C3C; /* Red */
            border-radius: 4px;
            color: white;
            border: none;
            padding: 8px 16px;
            transition: background 0.3s ease-in-out;
        }

            .ButtonCancel:hover {
                background-color: #C0392B; /* Darker shade of red */
                color: white;
            }

        .ButtonCheckIn {
            background: #28a745; /* Green */
            border-radius: 4px;
            color: white;
            border: none;
            padding: 3px 12px; /* Smaller size */
            font-size: 14px;
            transition: background 0.3s ease-in-out;
        }

            .ButtonCheckIn:hover {
                background-color: #218838; /* Darker shade of green */
                color: white;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="padding: 5px;">

        <div>&nbsp;</div>

        <div class="container1">
            <dx:ASPxLabel ID="ASPxLabel5" runat="server" Text="Visitor Check In List"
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
                            <dx:GridViewToolbarItem Command="Custom" Text="New" Name="customNew" BeginGroup="true">
                                <Image IconID="actions_new_16x16">
                                </Image>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Custom" Text="Edit" Name="customEdit" BeginGroup="true">
                                <Image IconID="edit_edit_16x16">
                                </Image>
                            </dx:GridViewToolbarItem>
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
                    <dx:GridViewDataTextColumn FieldName="PersonToMeet" VisibleIndex="12" Caption="Person To Meet" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="RegisterNo" VisibleIndex="13" Caption="Register No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ContainerNo_IN" VisibleIndex="14" Caption="Container No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Remark" VisibleIndex="15" Caption="Remark" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="IsotankNo_IN" VisibleIndex="16" Caption="Isotank No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Transporter" VisibleIndex="17" Caption="Transporter" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TrailerNo" VisibleIndex="18" Caption="Trailer No" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SealNo_IN" VisibleIndex="19" Caption="Seal No IN" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="ArrivalTime" VisibleIndex="20" Caption="ArrivalTime">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy hh:mm tt" EditFormat="Custom" Width="170px">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="Status" VisibleIndex="21" Caption="Status" Width="80px">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="CheckInTime" VisibleIndex="22" Caption="Time In">
                        <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy hh:mm tt" EditFormat="Custom" Width="170px">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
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
            Theme="MetropolisBlue" OnWindowCallback="popup_EditData_WindowCallback" Width="600px" CssClass="FormLayout">
            <HeaderStyle CssClass="modal-header" />
            <ContentStyle CssClass="modal-container" />

            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <dx:ASPxTextBox ID="txtDocNo_ShowText" runat="server" ClientInstanceName="txtDocNo_ShowText" Width="170px" Theme="MetropolisBlue" ClientVisible="false"></dx:ASPxTextBox>
                    <dx:ASPxTextBox ID="txtAction" runat="server" ClientInstanceName="txtAction" Width="170px" Theme="MetropolisBlue" ClientVisible="false"></dx:ASPxTextBox>

                    <dx:ASPxFormLayout ID="MainLayout" runat="server" Theme="MetropolisBlue" DataSourceID="SqlDataSource2" ClientInstanceName="MainLayout" CssClass="FormLayout">
                        <Items>
                            <dx:LayoutGroup ColCount="3" ColSpan="1" ColumnCount="3" GroupBoxDecoration="None" CssClass="dxpc-content">
                                <Items>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="NoID" Caption="ID No">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboNoID" runat="server" ValueType="System.String" Theme="MetropolisBlue" TextFormatString="{0}"
                                                    ValueField="NoID" DropDownStyle="DropDownList" EnableCallbackMode="true"
                                                    IncrementalFilteringMode="Contains" OnCustomFiltering="cboNoID_CustomFiltering" ClientInstanceName="cboNoID" ForeColor="Black" CssClass="dxeDropDownEdit">
                                                    <ValidationSettings ValidationGroup="ValidateKeyGroup">
                                                    </ValidationSettings>
                                                    <Columns>
                                                        <dx:ListBoxColumn FieldName="NoID">
                                                        </dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="VisitorName">
                                                        </dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="Category" Visible="false">
                                                        </dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="SubCategory" Visible="false">
                                                        </dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="TypeID" Visible="false">
                                                        </dx:ListBoxColumn>
                                                    </Columns>
                                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { OnSelectedIndexChanged_NoID(s, e); }" />
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="TypeID">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboTypeID" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboTypeID" ClientReadOnly="true" ForeColor="Black" CssClass="dxeDropDownEdit">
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
                                                <dx:ASPxTextBox ID="txtVisitorName" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtVisitorName" ClientReadOnly="true" ForeColor="Black" CssClass="dxeTextBox">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Company" Name="Company">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtCompany" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtCompany" ClientReadOnly="true" ForeColor="Black" CssClass="dxeTextBox">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="PhoneNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtPhoneNo" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtPhoneNo" ClientReadOnly="true" ForeColor="Black" CssClass="dxeTextBox">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Gender">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboGender" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboGender" ClientReadOnly="true" ForeColor="Black" CssClass="dxeDropDownEdit">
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
                                                <dx:ASPxComboBox ID="cboCategory" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboCategory" ClientReadOnly="true" ForeColor="Black" CssClass="dxeDropDownEdit">
                                                    <Items>
                                                        <dx:ListEditItem Text="Visitor" Value="Visitor" />
                                                        <dx:ListEditItem Text="Contractor" Value="Contractor" />
                                                        <dx:ListEditItem Text="Employee" Value="Employee" />
                                                        <dx:ListEditItem Text="Delivery" Value="Delivery" />
                                                    </Items>
                                                    <ClientSideEvents SelectedIndexChanged="OnCategoryChanged" />
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="SubCategory">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboSubCategory" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboSubCategory" ClientReadOnly="true" ForeColor="Black" CssClass="dxeDropDownEdit">
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="VehicleType">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboVehicleType" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboVehicleType" ClientReadOnly="true" ForeColor="Black" CssClass="dxeDropDownEdit">
                                                    <Items>
                                                        <dx:ListEditItem Text="Car" Value="Car" />
                                                        <dx:ListEditItem Text="Motorcycle" Value="Motorcycle" />
                                                        <dx:ListEditItem Text="Truck" Value="Truck" />
                                                        <dx:ListEditItem Text="Van" Value="Van" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="VehicleNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtVehicleNo" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtVehicleNo" ClientReadOnly="true" ForeColor="Black" CssClass="dxeTextBox">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Location">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboLocation" runat="server" ValueType="System.String" Theme="MetropolisBlue" ClientInstanceName="cboLocation" ForeColor="Black" CssClass="dxeDropDownEdit">
                                                    <Items>
                                                        <dx:ListEditItem Text="493" Value="493" />
                                                        <dx:ListEditItem Text="551" Value="551" />
                                                        <dx:ListEditItem Text="568" Value="568" />
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Transporter" Name="Transporter">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox ID="cboTransporter" runat="server" Width="170px" DataSourceID="SqlDataSource_Transport"
                                                    TextField="Name" ValueField="TransporterCode" TextFormatString="{0}" Theme="MetropolisBlue" ClientInstanceName="cboTransporter" ForeColor="Black" CssClass="dxeDropDownEdit"
                                                    ValueType="System.String">
                                                    <Columns>
                                                        <dx:ListBoxColumn FieldName="Name" Width="300px"></dx:ListBoxColumn>
                                                        <dx:ListBoxColumn FieldName="TransporterCode"></dx:ListBoxColumn>
                                                    </Columns>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Status">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtStatus" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtStatus" ClientReadOnly="true" ForeColor="Black" CssClass="dxeTextBox">
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="TrailerNo" Name="TrailerNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtTrailerNo" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtTrailerNo" ForeColor="Black" CssClass="dxeTextBox">
                                                    <ClientSideEvents KeyPress="function(s, e) {if (e.htmlEvent.key === ' ') {e.htmlEvent.preventDefault()}}" />
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="CheckInTime" Caption="Check In">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxButton ID="btnCheckIn" runat="server" Text="+" Width="50px" OnClick="btnCheckIn_Click" ClientInstanceName="btnCheckIn" CssClass="ButtonCheckIn">
                                                    <ClientSideEvents Init="function(s, e) { OnSelectedIndexChanged_NoID(cboNoID); }"></ClientSideEvents>
                                                </dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutGroup GroupBoxDecoration="None">
                                <Items>
                                    <dx:LayoutItem Caption="">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel ID="lblPageMsg2" runat="server" ClientInstanceName="lblPageMsg2" ForeColor="Green" EncodeHtml="false"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:EmptyLayoutItem ColSpan="1">
                            </dx:EmptyLayoutItem>
                            <dx:LayoutGroup ColSpan="1" ColumnCount="3" Caption="Additional Info" GroupBoxDecoration="HeadingLine">
                                <Items>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="PersonToMeet">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtPersonToMeet" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtPersonToMeet" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="RegisterNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtRegisterNo" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtRegisterNo" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="ArrivalTime">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTimeEdit ID="timeArrival" runat="server" Theme="MetropolisBlue" ClientInstanceName="timeArrival" CssClass="dxeDropDownEdit"></dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="ContainerNo_IN" Caption="Container No">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtContainerNo_IN" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtContainerNo_IN" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Delivery">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxCheckBox ID="checkDelivery" runat="server" Theme="MetropolisBlue" ClientInstanceName="checkDelivery"></dx:ASPxCheckBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="DocNo">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtDocNo" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtDocNo" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="IsotankNo_IN" Caption="Isotank No">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtIsotankNo_IN" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtIsotankNo_IN" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="SealNo_IN" Caption="Seal No">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtSealNo_IN" runat="server" Width="170px" Theme="MetropolisBlue" ClientInstanceName="txtSealNo_IN" CssClass="dxeTextBox"></dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="1" FieldName="Remark">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo ID="memoRemark" runat="server" Width="170px" Height="40px" Theme="MetropolisBlue" ClientInstanceName="memoRemark" CssClass="dxeEditArea"></dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:EmptyLayoutItem ColSpan="1">
                            </dx:EmptyLayoutItem>
                        </Items>
                    </dx:ASPxFormLayout>

                    <div>&nbsp</div>

                    <table style="float: right; padding-left: 8px;">
                        <tr>
                            <td>
                                <dx:ASPxButton ID="btnUpdate" runat="server" Text="Update" AutoPostBack="false" ValidationGroup="ValidateKeyGroup" CausesValidation="true" CssClass="ButtonUpdate">
                                    <ClientSideEvents Click="OnClick_UpdateRefresh" />
                                </dx:ASPxButton>
                            </td>
                            <td>&nbsp;&nbsp;&nbsp;&nbsp;</td>
                            <td>
                                <dx:ASPxButton ID="btnCancel_Popup" runat="server" Text="Cancel" AutoPostBack="false" CssClass="ButtonCancel">
                                    <ClientSideEvents Click="OnClick_CancelPopup" />
                                </dx:ASPxButton>
                            </td>
                        </tr>
                    </table>

                    <dx:ASPxLabel ID="lblPageMsg" runat="server" ClientInstanceName="lblPageMsg" ForeColor="Red" EncodeHtml="false"></dx:ASPxLabel>
                    <div>&nbsp;</div>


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

        <asp:SqlDataSource ID="SqlDataSource2" runat="server" InsertCommand="INSERT INTO [VS_Visitor_CheckInOut_TEST] ([ID], [NoID], [TypeID], [VisitorName], [Company], [PhoneNo], [Gender], [Category], [SubCategory], [VehicleType], [VehicleNo], [Location],
            [PersonToMeet], [RegisterNo], [ContainerNo], [Remark], [ArrivalTime], [Upd_User], [Upd_DateTime], [Transporter], [TrailerNo], [SealNo_IN]) 
            VALUES (@ID, @NoID, @TypeID, @VisitorName, @Company, @PhoneNo, @Gender, @Category, @SubCategory, @VehicleType, @VehicleNo, @Location, @PersonToMeet, @RegisterNo, @ContainerNo_IN, @Remark, @ArrivalTime, @Upd_User, @Upd_DateTime, @Transporter, @TrailerNo, @SealNo_IN)"
            UpdateCommand="UPDATE [VS_Visitor_CheckInOut_TEST] SET [NoID] = @NoID, [TypeID] = @TypeID, [VisitorName] = @VisitorName, [Company] = @Company, [PhoneNo] = @PhoneNo, [Gender] = @Gender, 
            [Category] = @Category, [SubCategory] = @SubCategory, [VehicleType] = @VehicleType, [VehicleNo] = @VehicleNo, [Location] = @Location, [PersonToMeet] = @PersonToMeet, [RegisterNo] = @RegisterNo, [ContainerNo_IN] = @ContainerNo_IN, [Remark] = @Remark, [ArrivalTime] = @ArrivalTime, [Upd_User] = @Upd_User, [Upd_DateTime] = @Upd_DateTime, [Transporter] = @Transporter, [TrailerNo] = @TrailerNo, [SealNo_IN] = @SealNo_IN WHERE [ID] = @ID">

            <InsertParameters>
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboNoID" Name="NoID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboTypeID" Name="TypeID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtVisitorName" Name="VisitorName" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtCompany" Name="Company" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtPhoneNo" Name="PhoneNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboGender" Name="Gender" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboCategory" Name="Category" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboSubCategory" Name="SubCategory" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboVehicleType" Name="VehicleType" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtVehicleNo" Name="VehicleNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboLocation" Name="Location" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtPersonToMeet" Name="PersonToMeet" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtRegisterNo" Name="RegisterNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$memoRemark" Name="Remark" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtContainerNo_IN" Name="ContainerNo_IN" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$timeArrival" Name="ArrivalTime" PropertyName="Value" Type="DateTime" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtIsotankNo_IN" Name="IsotankNo_IN" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboTransporter" Name="Transporter" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtTrailerNo" Name="TrailerNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtSealNo_IN" Name="SealNo_IN" PropertyName="Text" Type="String" />
                <asp:Parameter Name="Upd_User" Type="String" />
                <asp:Parameter Name="Upd_DateTime" Type="DateTime" />
                <asp:Parameter Name="ID" Type="Int32" />
            </InsertParameters>

            <UpdateParameters>
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboNoID" Name="NoID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboTypeID" Name="TypeID" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtVisitorName" Name="VisitorName" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtCompany" Name="Company" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtPhoneNo" Name="PhoneNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboGender" Name="Gender" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboCategory" Name="Category" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboSubCategory" Name="SubCategory" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboVehicleType" Name="VehicleType" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtVehicleNo" Name="VehicleNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboLocation" Name="Location" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtPersonToMeet" Name="PersonToMeet" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtRegisterNo" Name="RegisterNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$memoRemark" Name="Remark" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtContainerNo_IN" Name="ContainerNo_IN" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$timeArrival" Name="ArrivalTime" PropertyName="Value" Type="DateTime" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtIsotankNo_IN" Name="IsotankNo_IN" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$cboTransporter" Name="Transporter" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtTrailerNo" Name="TrailerNo" PropertyName="Text" Type="String" />
                <asp:ControlParameter ControlID="popup_EditData$MainLayout$txtSealNo_IN" Name="SealNo_IN" PropertyName="Text" Type="String" />
                <asp:Parameter Name="Upd_User" Type="String" />
                <asp:Parameter Name="Upd_DateTime" Type="DateTime" />
                <asp:Parameter Name="ID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </div>

    <div>
        <asp:SqlDataSource ID="SqlDataSource_Transport" runat="server"
            SelectCommand="Select * From cv_swb_Tanker"></asp:SqlDataSource>
    </div>

</asp:Content>
