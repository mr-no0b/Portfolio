<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminPanel.aspx.cs" Inherits="AdminPanel" MasterPageFile="~/Site.Master" MaintainScrollPositionOnPostBack="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        /* Admin Panel Styles */
        .admin-container {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f8f9fa;
            min-height: 100vh;
            padding: 20px;
        }
        .admin-header {
            background: linear-gradient(90deg, #1a2a6c, #1e88e5);
            color: white;
            padding: 20px 30px;
            border-radius: 10px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        .admin-header h2 {
            margin: 0;
            font-size: 28px;
            font-weight: 600;
        }
        .logout-button {
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 8px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: background-color 0.3s, transform 0.2s;
        }
        .logout-button:hover {
            background-color: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }
        .admin-section {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e9ecef;
        }
        .section-title {
            display: flex;
            align-items: center;
            font-size: 22px;
            color: #1a2a6c;
            margin: 0;
        }
        .section-icon {
            width: 32px;
            height: 32px;
            margin-right: 12px;
            fill: #1e88e5;
        }
        .add-button {
            background-color: #1e88e5;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: background-color 0.3s, transform 0.2s;
        }
        .add-button:hover {
            background-color: #1565c0;
            transform: translateY(-2px);
        }
        .form-view {
            margin-bottom: 20px;
        }
        .form-view-item {
            padding: 15px;
            border: 1px solid #e9ecef;
            border-radius: 6px;
            background-color: #f8f9fa;
        }
        .form-view-item strong {
            color: #1a2a6c;
            font-size: 18px;
        }
        .edit-button {
            color: #1e88e5;
            text-decoration: none;
            font-weight: 500;
            margin-top: 10px;
            display: inline-block;
        }
        .edit-button:hover {
            text-decoration: underline;
        }
        .form-view-edit {
            padding: 15px;
            border: 1px solid #e9ecef;
            border-radius: 6px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            display: block;
            margin-bottom: 5px;
            color: #495057;
            font-weight: 500;
        }
        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        .form-control:focus {
            border-color: #1e88e5;
            outline: none;
            box-shadow: 0 0 0 3px rgba(30, 136, 229, 0.2);
        }
        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .save-button, .cancel-button {
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            border: none;
            transition: background-color 0.3s, transform 0.2s;
        }
        .save-button {
            background-color: #1e88e5;
            color: white;
        }
        .save-button:hover {
            background-color: #1565c0;
            transform: translateY(-2px);
        }
        .cancel-button {
            background-color: #6c757d;
            color: white;
        }
        .cancel-button:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        .admin-grid {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .admin-grid th {
            background-color: #f1f8ff;
            color: #1a2a6c;
            font-weight: 600;
            text-align: left;
            padding: 12px 15px;
            border-bottom: 2px solid #e9ecef;
        }
        .admin-grid td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }
        .admin-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        .admin-grid tr:hover {
            background-color: #f1f8ff;
        }
        .grid-button {
            padding: 5px 10px;
            margin-right: 5px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            border: none;
            transition: background-color 0.3s, transform 0.2s;
        }
        .edit-grid-button {
            background-color: #ffc107;
            color: #212529;
        }
        .edit-grid-button:hover {
            background-color: #e0a800;
            transform: translateY(-1px);
        }
        .delete-grid-button {
            background-color: #dc3545;
            color: white;
        }
        .delete-grid-button:hover {
            background-color: #c82333;
            transform: translateY(-1px);
        }
        
        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            animation: fadeIn 0.3s;
        }

        @keyframes fadeIn {
            from {opacity: 0;}
            to {opacity: 1;}
        }

        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 0;
            border: none;
            border-radius: 10px;
            width: 80%;
            max-width: 600px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            animation: slideIn 0.3s;
        }

        @keyframes slideIn {
            from {transform: translateY(-50px); opacity: 0;}
            to {transform: translateY(0); opacity: 1;}
        }

        .modal-header {
            padding: 15px 20px;
            background: linear-gradient(90deg, #1a2a6c, #1e88e5);
            color: white;
            border-radius: 10px 10px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 20px;
        }

        .close {
            color: white;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        .close:hover {
            opacity: 0.7;
        }

        .modal-body {
            padding: 20px;
        }

        .modal-footer {
            padding: 15px 20px;
            border-top: 1px solid #e9ecef;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .add-form-group {
            margin-bottom: 15px;
        }

        .add-form-label {
            display: block;
            margin-bottom: 5px;
            color: #495057;
            font-weight: 500;
        }

        .add-form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }

        .add-form-control:focus {
            border-color: #1e88e5;
            outline: none;
            box-shadow: 0 0 0 3px rgba(30, 136, 229, 0.2);
        }

        .save-add-button, .cancel-add-button {
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            border: none;
            transition: background-color 0.3s, transform 0.2s;
        }

        .save-add-button {
            background-color: #28a745;
            color: white;
        }

        .save-add-button:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }

        .cancel-add-button {
            background-color: #6c757d;
            color: white;
        }

        .cancel-add-button:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }

        /* Contact Field Styles */
        .contact-field {
            margin-bottom: 20px;
            padding: 15px;
            border: 1px solid #e9ecef;
            border-radius: 6px;
            background-color: #f8f9fa;
        }

        .field-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #e9ecef;
        }

        .field-header h4 {
            margin: 0;
            color: #1a2a6c;
            font-size: 18px;
        }

        .field-value {
            margin-bottom: 10px;
        }

        .field-value label {
            font-size: 16px;
            color: #495057;
        }

        .field-actions {
            display: flex;
            gap: 10px;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .admin-header {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
            
            .section-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .admin-grid {
                font-size: 14px;
            }
            
            .admin-grid th, .admin-grid td {
                padding: 8px 10px;
            }
            
            .modal-content {
                width: 95%;
                margin: 15% auto;
            }
            
            .field-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }
    </style>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Add confirmation for delete actions
            const deleteButtons = document.querySelectorAll('.delete-grid-button');
            deleteButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    if (!confirm('Are you sure you want to delete this item?')) {
                        e.preventDefault();
                    }
                });
            });
            
            // Add smooth scrolling to sections
            const sectionHeaders = document.querySelectorAll('.section-title');
            sectionHeaders.forEach(header => {
                header.style.cursor = 'pointer';
                header.addEventListener('click', function() {
                    const section = this.closest('.admin-section');
                    const content = section.querySelector('.form-view, .admin-grid, .add-form');
                    
                    if (content) {
                        content.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                    }
                });
            });
            
            // Close modals after postback
            closeModalsAfterSave();
            
            // Restore scroll position after postback
            restoreScrollPosition();
        });

        // Modal functions
        function openModal(modalId) {
            document.getElementById(modalId).style.display = 'block';
            document.body.style.overflow = 'hidden'; // Prevent background scrolling
            
            // Store current scroll position
            sessionStorage.setItem('scrollPosition', window.pageYOffset || document.documentElement.scrollTop);
        }

        function closeModal(modalId) {
            document.getElementById(modalId).style.display = 'none';
            document.body.style.overflow = 'auto'; // Re-enable scrolling
        }

        // Close modal when clicking outside of it
        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.style.display = 'none';
                document.body.style.overflow = 'auto';
            }
        }

        // Close modals after postback
        function closeModalsAfterSave() {
            const modals = document.querySelectorAll('.modal');
            modals.forEach(modal => {
                modal.style.display = 'none';
            });
            document.body.style.overflow = 'auto';
        }
        
        // Restore scroll position after postback
        function restoreScrollPosition() {
            // Try to get scroll position from sessionStorage first
            const scrollPosition = sessionStorage.getItem('scrollPosition');
            if (scrollPosition) {
                window.scrollTo(0, parseInt(scrollPosition));
                sessionStorage.removeItem('scrollPosition');
                return;
            }
            
            // If not in sessionStorage, try to get from the hidden field
            const hiddenScrollPos = document.getElementById('scrollPosition');
            if (hiddenScrollPos && hiddenScrollPos.value) {
                window.scrollTo(0, parseInt(hiddenScrollPos.value));
            }
        }
    </script>
    <div class="admin-container">
        <input type="hidden" id="scrollPosition" name="scrollPosition" />
        
        <div class="admin-header">
            <h2>Admin Panel</h2>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" CssClass="logout-button" />
        </div>
        
        <!-- Hero Section -->
        <div class="admin-section">
            <div class="section-header">
                <h3 class="section-title">
                    <svg class="section-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M12 2L2 7V12C2 16.5 4.23 20.68 7.62 23.15L12 24L16.38 23.15C19.77 20.68 22 16.5 22 12V7L12 2Z" />
                    </svg>
                    Hero
                </h3>
            </div>
            
            <asp:FormView ID="fvHero" runat="server" DefaultMode="ReadOnly" OnItemCommand="fvHero_ItemCommand" OnModeChanging="fvHero_ModeChanging">
                <ItemTemplate>
                    <div class="form-view-item">
                        <div><strong><%# Eval("FullName") %></strong></div>
                        <div><%# Eval("Title") %></div>
                        <asp:LinkButton ID="lnkEditHero" runat="server" CommandName="Edit" CssClass="edit-button">Edit</asp:LinkButton>
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="form-view-edit">
                        <div class="form-group">
                            <label class="form-label">FullName:</label>
                            <asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("FullName") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Title:</label>
                            <asp:TextBox ID="txtTitle" runat="server" Text='<%# Bind("Title") %>' CssClass="form-control" />
                        </div>
                        <div class="button-group">
                            <asp:Button ID="btnUpdateHero" runat="server" CommandName="DoUpdate" Text="Save" CssClass="save-button" />
                            <asp:Button ID="btnCancelHero" runat="server" CommandName="Cancel" Text="Cancel" CssClass="cancel-button" />
                        </div>
                    </div>
                </EditItemTemplate>
            </asp:FormView>
        </div>
        
        <!-- Education Section -->
        <div class="admin-section">
            <div class="section-header">
                <h3 class="section-title">
                    <svg class="section-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M5 13.18V4H6V17H18V13.18C18.5 13.35 19 13.5 19.5 13.63V18.5C19.5 19.05 19.05 19.5 18.5 19.5H5.5C4.95 19.5 4.5 19.05 4.5 18.5V13.63C5 13.5 5.5 13.35 6 13.18V13.18M12 2L7 5V11C7 14.5 9.23 17.68 12.62 18.86L13 19L13.38 18.86C16.77 17.68 19 14.5 19 11V5L14 2H12Z" />
                    </svg>
                    Education
                </h3>
                <button type="button" class="add-button" onclick="openModal('educationModal')">Add Education</button>
            </div>
            
            <asp:GridView ID="gvEducation" runat="server" AutoGenerateColumns="false" DataKeyNames="Id" AllowPaging="false" 
                OnRowEditing="gvEducation_RowEditing" OnRowCancelingEdit="gvEducation_RowCancelingEdit" 
                OnRowUpdating="gvEducation_RowUpdating" OnRowDeleting="gvEducation_RowDeleting" CssClass="admin-grid">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="true" />
                    <asp:BoundField DataField="Institution" HeaderText="Institution" />
                    <asp:BoundField DataField="Degree" HeaderText="Degree" />
                    <asp:BoundField DataField="Details" HeaderText="Details" />
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" ButtonType="Button" 
                        ControlStyle-CssClass="grid-button edit-grid-button" DeleteText="Delete" EditText="Edit" />
                </Columns>
            </asp:GridView>
        </div>
        
        <!-- Experience Section -->
        <div class="admin-section">
            <div class="section-header">
                <h3 class="section-title">
                    <svg class="section-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M14,2H6A2,2 0 0,0 4,4V20A2,2 0 0,0 6,22H18A2,2 0 0,0 20,20V8L14,2M18,20H6V4H13V9H18V20Z" />
                    </svg>
                    Experience
                </h3>
                <button type="button" class="add-button" onclick="openModal('experienceModal')">Add Experience</button>
            </div>
            
            <asp:GridView ID="gvExperience" runat="server" AutoGenerateColumns="false" DataKeyNames="Id" AllowPaging="false" 
                OnRowEditing="gvExperience_RowEditing" OnRowCancelingEdit="gvExperience_RowCancelingEdit" 
                OnRowUpdating="gvExperience_RowUpdating" OnRowDeleting="gvExperience_RowDeleting" CssClass="admin-grid">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="true" />
                    <asp:BoundField DataField="Organization" HeaderText="Organization" />
                    <asp:BoundField DataField="Role" HeaderText="Role" />
                    <asp:BoundField DataField="Description" HeaderText="Description" />
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" ButtonType="Button" 
                        ControlStyle-CssClass="grid-button edit-grid-button" DeleteText="Delete" EditText="Edit" />
                </Columns>
            </asp:GridView>
        </div>
        
        <!-- Achievements Section -->
        <div class="admin-section">
            <div class="section-header">
                <h3 class="section-title">
                    <svg class="section-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M12,2A10,10 0 0,0 2,12A10,10 0 0,0 12,22A10,10 0 0,0 22,12A10,10 0 0,0 12,2M12,4A8,8 0 0,1 20,12A8,8 0 0,1 12,20A8,8 0 0,1 4,12A8,8 0 0,1 12,4M12,6A6,6 0 0,0 6,12A6,6 0 0,0 12,18A6,6 0 0,0 18,12A6,6 0 0,0 12,6M12,8A4,4 0 0,1 16,12A4,4 0 0,1 12,16A4,4 0 0,1 8,12A4,4 0 0,1 12,8Z" />
                    </svg>
                    Achievements
                </h3>
                <button type="button" class="add-button" onclick="openModal('achievementModal')">Add Achievement</button>
            </div>
            
            <asp:GridView ID="gvAchievements" runat="server" AutoGenerateColumns="false" DataKeyNames="Id" AllowPaging="false" 
                OnRowEditing="gvAchievements_RowEditing" OnRowCancelingEdit="gvAchievements_RowCancelingEdit" 
                OnRowUpdating="gvAchievements_RowUpdating" OnRowDeleting="gvAchievements_RowDeleting" CssClass="admin-grid">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="true" />
                    <asp:BoundField DataField="Title" HeaderText="Title" />
                    <asp:BoundField DataField="Event" HeaderText="Event" />
                    <asp:BoundField DataField="Team" HeaderText="Team" />
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" ButtonType="Button" 
                        ControlStyle-CssClass="grid-button edit-grid-button" DeleteText="Delete" EditText="Edit" />
                </Columns>
            </asp:GridView>
        </div>
        
        <!-- Contact Section -->
        <div class="admin-section">
            <div class="section-header">
                <h3 class="section-title">
                    <svg class="section-icon" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M20,4H4C2.9,4 2,4.9 2,6V18C2,19.1 2.9,20 4,20H20C21.1,20 22,19.1 22,18V6C22,4.9 21.1,4 20,4M20,18H4V8L12,13L20,8V18M20,6L12,11L4,6V6H20V6Z" />
                    </svg>
                    Contact
                </h3>
            </div>
            
            <!-- Email Section -->
            <div class="contact-field">
                <div class="field-header">
                    <h4>Email</h4>
                    <asp:LinkButton ID="lnkEditEmail" runat="server" OnClick="lnkEditEmail_Click" CssClass="edit-button">Edit</asp:LinkButton>
                </div>
                <div class="field-value">
                    <asp:Label ID="lblEmail" runat="server" Text='' />
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Style="display: none;" />
                </div>
                <div class="field-actions">
                    <asp:Button ID="btnSaveEmail" runat="server" Text="Save" OnClick="btnSaveEmail_Click" CssClass="save-button" Style="display: none;" />
                    <asp:Button ID="btnCancelEmail" runat="server" Text="Cancel" OnClick="btnCancelEmail_Click" CssClass="cancel-button" Style="display: none;" />
                </div>
            </div>
            
            <!-- Phone Section -->
            <div class="contact-field">
                <div class="field-header">
                    <h4>Phone</h4>
                    <asp:LinkButton ID="lnkEditPhone" runat="server" OnClick="lnkEditPhone_Click" CssClass="edit-button">Edit</asp:LinkButton>
                </div>
                <div class="field-value">
                    <asp:Label ID="lblPhone" runat="server" Text='' />
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" Style="display: none;" />
                </div>
                <div class="field-actions">
                    <asp:Button ID="btnSavePhone" runat="server" Text="Save" OnClick="btnSavePhone_Click" CssClass="save-button" Style="display: none;" />
                    <asp:Button ID="btnCancelPhone" runat="server" Text="Cancel" OnClick="btnCancelPhone_Click" CssClass="cancel-button" Style="display: none;" />
                </div>
            </div>
            
            <!-- LinkedIn Section -->
            <div class="contact-field">
                <div class="field-header">
                    <h4>LinkedIn</h4>
                    <asp:LinkButton ID="lnkEditLinkedIn" runat="server" OnClick="lnkEditLinkedIn_Click" CssClass="edit-button">Edit</asp:LinkButton>
                </div>
                <div class="field-value">
                    <asp:Label ID="lblLinkedIn" runat="server" Text='' />
                    <asp:TextBox ID="txtLinkedIn" runat="server" CssClass="form-control" Style="display: none;" />
                </div>
                <div class="field-actions">
                    <asp:Button ID="btnSaveLinkedIn" runat="server" Text="Save" OnClick="btnSaveLinkedIn_Click" CssClass="save-button" Style="display: none;" />
                    <asp:Button ID="btnCancelLinkedIn" runat="server" Text="Cancel" OnClick="btnCancelLinkedIn_Click" CssClass="cancel-button" Style="display: none;" />
                </div>
            </div>
        </div>
    </div>

    <!-- Education Modal -->
    <div id="educationModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add Education</h3>
                <span class="close" onclick="closeModal('educationModal')">&times;</span>
            </div>
            <div class="modal-body">
                <div class="add-form-group">
                    <label class="add-form-label">Institution:</label>
                    <asp:TextBox ID="txtNewInstitution" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Degree:</label>
                    <asp:TextBox ID="txtNewDegree" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Details:</label>
                    <asp:TextBox ID="txtNewDetails" runat="server" CssClass="add-form-control" />
                </div>
            </div>
            <div class="modal-footer">
                <asp:Button ID="btnSaveEducation" runat="server" Text="Save" OnClick="btnSaveEducation_Click" CssClass="save-add-button" />
                <button type="button" class="cancel-add-button" onclick="closeModal('educationModal')">Cancel</button>
            </div>
        </div>
    </div>

    <!-- Experience Modal -->
    <div id="experienceModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add Experience</h3>
                <span class="close" onclick="closeModal('experienceModal')">&times;</span>
            </div>
            <div class="modal-body">
                <div class="add-form-group">
                    <label class="add-form-label">Organization:</label>
                    <asp:TextBox ID="txtNewOrg" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Role:</label>
                    <asp:TextBox ID="txtNewRole" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Description:</label>
                    <asp:TextBox ID="txtNewExpDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="add-form-control" />
                </div>
            </div>
            <div class="modal-footer">
                <asp:Button ID="btnSaveExperience" runat="server" Text="Save" OnClick="btnSaveExperience_Click" CssClass="save-add-button" />
                <button type="button" class="cancel-add-button" onclick="closeModal('experienceModal')">Cancel</button>
            </div>
        </div>
    </div>

    <!-- Achievements Modal -->
    <div id="achievementModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add Achievement</h3>
                <span class="close" onclick="closeModal('achievementModal')">&times;</span>
            </div>
            <div class="modal-body">
                <div class="add-form-group">
                    <label class="add-form-label">Title:</label>
                    <asp:TextBox ID="txtNewAchTitle" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Event:</label>
                    <asp:TextBox ID="txtNewAchEvent" runat="server" CssClass="add-form-control" />
                </div>
                <div class="add-form-group">
                    <label class="add-form-label">Team:</label>
                    <asp:TextBox ID="txtNewAchTeam" runat="server" CssClass="add-form-control" />
                </div>
            </div>
            <div class="modal-footer">
                <asp:Button ID="btnSaveAchievement" runat="server" Text="Save" OnClick="btnSaveAchievement_Click" CssClass="save-add-button" />
                <button type="button" class="cancel-add-button" onclick="closeModal('achievementModal')">Cancel</button>
            </div>
        </div>
    </div>
</asp:Content>