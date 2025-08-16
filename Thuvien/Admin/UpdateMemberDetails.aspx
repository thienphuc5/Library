<%@ Page Title="Member update" Language="C#" MasterPageFile="~/Admin/AdminSite.Master" AutoEventWireup="true" CodeBehind="UpdateMemberDetails.aspx.cs" Inherits="Thuvien.Admin.UpdateMemberDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../SweetAlert/Styles/sweetalert.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <script src="../SweetAlert/Scripts/sweetalert.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-5 border p-3">
                <p></p>
                <div class="form-group">
                    <asp:TextBox ID="txtMemberID" CssClass="form-control" placeholder="Member ID" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Member ID" ControlToValidate="txtMemberID" ForeColor="Red" ValidationGroup="btnsearch"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                      <asp:Button ID="btnSearchMember" CssClass="btn btn-success me-2" ForeColor="white" BackColor="Blue" runat="server" Text="Search" OnClick="btnSearchMember_Click1" ValidationGroup="btnsearch" />
                    <asp:Button ID="BtnActiveMember" CssClass="btn btn-success me-2" runat="server" Text="Active" OnClick="BtnActiveMember_Click" ValidationGroup="btnsearch" />
                    <asp:Button ID="btnPendingMember" CssClass="btn btn-info me-2" ForeColor="Black" BackColor="Yellow" runat="server" Text="Pending" OnClick="btnPendingMember_Click" ValidationGroup="btnsearch" />
                    <asp:Button ID="btnDeactiveMember" CssClass="btn btn-danger" runat="server" Text="Deactive" ValidationGroup="btnsearch" onclick="btnDeactiveMember_Click"/>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtFullName" CssClass="form-control" placeholder="Full Name" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtDOB" CssClass="form-control" placeholder="Date of Birth" TextMode="Date" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtPhoneNumber" CssClass="form-control" placeholder="Contact No." runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtEmail" CssClass="form-control" placeholder="Email" TextMode="Email" runat="server"></asp:TextBox>
                </div>

                <div class="form-group row">
                    <div class="col-md-6">
                     <asp:TextBox ID="txtCountry" CssClass="form-control" placeholder="Country" runat="server"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtCity" CssClass="form-control" placeholder="City" runat="server"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtPin" CssClass="form-control" placeholder="PIN CODE" runat="server"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtAddress" CssClass="form-control" placeholder="Address" runat="server"></asp:TextBox>
                </div>
            </div>

            <!-- Danh sách thành viên -->
            <div class="col-md-7">
                
            </div>
        </div>
        <div class="row">
               <div class="col-sm-12">
                   <h4>Members List</h4>
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" CssClass="table table-sm" runat="server" AutoGenerateColumns="false" AllowPaging="true" OnPageIndexChanging="GridView1_PageIndexChanging" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" OnRowDeleting="GridView1_RowDeleting" PageSize="5" OnRowDataBound="GridView1_RowDataBound"><%--Font-Size="8"--%>
                       <HeaderStyle BackColor="#0066FF" Font-Bold="true" ForeColor="White" />
                        <FooterStyle BackColor="#3366CC" />
                        <Columns>
                               <asp:TemplateField HeaderText="ID">
                               <ItemTemplate>
                                   <asp:Label ID="lblDisplayID" runat="server" Text='<%# Eval("member_id") %>'></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                            
                           <asp:TemplateField HeaderText="Name">
                               <ItemTemplate>
                                   <asp:Label ID="lblDisplayName" runat="server" Text='<%# Eval("full_name") %>'></asp:Label>
                               </ItemTemplate>
                               <EditItemTemplate>
                                  <asp:TextBox ID="txtEditName" CssClass="" Text='<%# Eval("full_name") %>' runat="server"></asp:TextBox>
                               </EditItemTemplate>
                           </asp:TemplateField>
                        
                        
                            <asp:TemplateField HeaderText="DOB">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplaydob" runat="server" Text='<%# Eval("dob") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditdob" CssClass="" Text='<%# Eval("dob") %>' TextMode="Date" runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Phonenumber">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayphone" runat="server" Text='<%# Eval("phone_number") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditPhonenumber" CssClass="" Text='<%# Eval("phone_number") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Email">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayEmail" runat="server" Text='<%# Eval("email") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditemail" CssClass="" Text='<%# Eval("email") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Country">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayCountry" runat="server" Text='<%# Eval("country") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditCountry" CssClass="" Text='<%# Eval("country") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="City">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayCity" runat="server" Text='<%# Eval("city") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditCity" CssClass="" Text='<%# Eval("city") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Pin">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayPin" runat="server" Text='<%# Eval("pincode") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditPin" CssClass="" Text='<%# Eval("pincode") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                              <asp:TemplateField HeaderText="Adress">
                                <ItemTemplate>
                                    <asp:Label ID="lblDisplayAdress" runat="server" Text='<%# Eval("full_address") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditAdress" CssClass="" Text='<%# Eval("full_address") %>'  runat="server"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                             <asp:TemplateField HeaderText="Status">
                                  <ItemTemplate>
                                           <asp:Label ID="lblDisplayaccStatus" runat="server" Text='<%# Eval("account_status") %>'></asp:Label>
                                  </ItemTemplate>
      
                            </asp:TemplateField>
     

                        
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                 <asp:LinkButton ID="lnkEdit" class="table-link text-primary" runat="server" ToolTip="edit record" CommandName="Edit">
                                   <span class="fa-stack">
                                       <i class="fa fa-square  fa-stack-2x"> </i>
                                       <i class="fa fa-pencil fa-stack-1x fa-inverse"></i>

                                   </span>
                               </asp:LinkButton>
                                     <asp:LinkButton ID="lnkDelete" class="table-link text-danger" runat="server" Text="Delete" CommandName="Delete" ToolTip="Delete record" OnClientClick="return confirm('Do you want to delete this row?');">
                                   <span class="fa-stack">
                                       <i class="fa fa-square  fa-stack-2x"> </i>
                                       <i class=" fa fa-trash fa-stack-1x fa-inverse"></i>

                                   </span>
                               </asp:LinkButton>
                            </ItemTemplate>
                            <EditItemTemplate>

                             <asp:LinkButton ID="lnkUpdate" class="table-link text-success" runat="server" Text="Update" CommandName="Update" ToolTip="Update record"> 
                                   <span class="fa-stack">
                                       <i class="fa fa-square  fa-stack-2x"> </i>
                                       <i class="fa fa-spinner fa-stack-1x fa-inverse"></i>

                                   </span>
                               </asp:LinkButton>
                                     <asp:LinkButton ID="lnkCancel" class="table-link text-danger" runat="server" Text="Cancel" CommandName="Cancel" ToolTip="Cancel record" >
                                   <span class="fa-stack">
                                       <i class="fa fa-square  fa-stack-2x"> </i>
                                       <i class=" fa fa-times-circle fa-stack-1x fa-inverse"></i>

                                   </span>
                               </asp:LinkButton>                                 
                            </EditItemTemplate>
                        </asp:TemplateField>
                        </Columns>
                        <PagerSettings Mode="NumericFirstLast" PageButtonCount="4" FirstPageText="First" LastPageText="Last"/>
                    </asp:GridView>
                </div>
               </div>
     
        </div>
    </div>
</asp:Content>
