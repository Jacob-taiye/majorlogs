<?php
session_start();
require_once __DIR__ . '/BACKEND/config.php';;
if (!isset($_SESSION['admin_id']) || $_SESSION['user_type'] !== 'admin') {
    header('Location: adminlogin.html');
    exit;
}
?>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | MajorLogs</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-orange: #EF4444;
            --primary-blue: #DC2626;
            --success-green: #10B981;
            --danger-red: #EF4444;
            --warning-yellow: #F59E0B;
            --text-dark: #0F172A;
            --text-gray: #64748B;
            --bg-body: #F8FAFC;
            --sidebar-bg: #ffffff;
            --card-bg: #ffffff;
            --border-color: #E2E8F0;
            --glass-bg: rgba(255, 255, 255, 0.8);
            --shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
        }

        [data-theme="dark"] {
            --bg-body: #020617;
            --sidebar-bg: #0F172A;
            --card-bg: #0F172A;
            --text-dark: #F8FAFC;
            --text-gray: #94A3B8;
            --border-color: #1E293B;
            --glass-bg: rgba(15, 23, 42, 0.8);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
            transition: background-color 0.3s ease, border-color 0.3s ease;
        }

        body {
            background-color: var(--bg-body);
            color: var(--text-dark);
            display: flex;
            min-height: 100vh;
        }

        /* --- Sidebar --- */
        aside {
            width: 260px;
            background: var(--sidebar-bg);
            border-right: 1px solid var(--border-color);
            display: flex;
            flex-direction: column;
            padding: 30px 20px;
            position: fixed;
            height: 100vh;
            z-index: 100;
            overflow-y: auto;
        }

        .logo {
            font-size: 1.25rem;
            font-weight: 800;
            color: var(--text-dark);
            text-decoration: none;
            margin-bottom: 40px;
            padding-left: 10px;
        }
        .logo span { color: var(--primary-orange); }

        .nav-menu { list-style: none; flex-grow: 1; }
        .nav-item { margin-bottom: 8px; }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 15px;
            text-decoration: none;
            color: var(--text-gray);
            font-weight: 600;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .nav-link:hover, .nav-link.active {
            background: rgba(239, 68, 68, 0.1);
            color: var(--primary-orange);
        }

        /* --- Main Content --- */
        main {
            flex: 1;
            margin-left: 260px;
        }

        nav {
            height: 80px;
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding: 0 40px;
            position: sticky;
            top: 0;
            z-index: 90;
        }

        .content-area {
            padding: 40px;
            max-width: 1400px;
            margin: 0 auto;
        }

        .tab-content { display: none; animation: fadeIn 0.4s ease; }
        .tab-content.active { display: block; }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 24px;
            margin: 30px 0;
        }

        .stat-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            padding: 24px;
            box-shadow: var(--shadow);
        }

        /* --- Form Elements --- */
        .form-group { margin-top: 20px; }
        
        input, textarea, select {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: var(--bg-body);
            color: var(--text-dark);
            margin-top: 8px;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        .btn-primary, .btn-secondary, .btn-danger, .btn-success {
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 15px;
            transition: all 0.2s;
        }

        .btn-primary {
            background: var(--primary-orange);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(239, 68, 68, 0.2);
        }

        .btn-secondary {
            background: var(--primary-blue);
            color: white;
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(220, 38, 38, 0.2);
        }

        .btn-danger {
            background: var(--danger-red);
            color: white;
            padding: 8px 16px;
            margin-top: 0;
        }

        .btn-danger:hover {
            opacity: 0.9;
        }

        .btn-success {
            background: var(--success-green);
            color: white;
        }

        /* --- Social Logins Specific --- */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 24px;
            margin-top: 30px;
        }

        .category-card {
            background: var(--card-bg);
            border: 2px solid var(--border-color);
            border-radius: 16px;
            overflow: hidden;
            transition: all 0.3s;
        }

        .category-card:hover {
            border-color: var(--primary-orange);
            box-shadow: 0 15px 30px rgba(239, 68, 68, 0.1);
        }

        .category-image {
            width: 100%;
            height: 180px;
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.1), rgba(220, 38, 38, 0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            overflow: hidden;
        }

        .category-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .category-content {
            padding: 20px;
        }

        .category-name {
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .column-badge {
            display: inline-block;
            background: rgba(239, 68, 68, 0.1);
            color: var(--primary-orange);
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin-right: 8px;
            margin-bottom: 8px;
        }

        .subcategories-section {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid var(--border-color);
        }

        .subcategory-item {
            background: rgba(239, 68, 68, 0.05);
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 8px;
        }

        .subcategory-name {
            font-weight: 600;
            margin-bottom: 6px;
        }

        .subcategory-columns {
            font-size: 0.85rem;
            color: var(--text-gray);
        }

        .category-actions {
            display: flex;
            gap: 8px;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid var(--border-color);
        }

        .category-actions button {
            flex: 1;
            padding: 8px;
            font-size: 0.9rem;
        }

        /* --- Modal --- */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
            overflow-y: auto;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 40px;
            max-width: 550px;
            width: 90%;
            margin: 20px 0;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            animation: slideUp 0.3s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .modal-header h2 {
            margin: 0;
        }

        .close-modal {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: var(--text-gray);
        }

        .columns-container {
            margin-top: 15px;
        }

        .column-item {
            display: flex;
            gap: 10px;
            margin-bottom: 10px;
            align-items: center;
        }

        .column-item input {
            margin-top: 0;
            flex: 1;
        }

        .column-item button {
            margin-top: 0;
        }

        .image-preview {
            width: 100%;
            max-width: 300px;
            height: 150px;
            border: 2px dashed var(--border-color);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 8px;
            overflow: hidden;
            background: rgba(239, 68, 68, 0.05);
        }

        .image-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        h1 {
            margin-bottom: 10px;
        }

        .section-description {
            color: var(--text-gray);
            margin-bottom: 30px;
        }

        .loading {
            text-align: center;
            padding: 40px;
            color: var(--text-gray);
        }

        .spinner {
            border: 4px solid var(--border-color);
            border-top: 4px solid var(--primary-orange);
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 1s linear infinite;
            margin: 0 auto 20px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @media (max-width: 768px) {
            aside {
                width: 70px;
            }

            .logo span, .nav-link span:last-child {
                display: none;
            }

            main {
                margin-left: 70px;
            }

            .content-area {
                padding: 20px;
            }

            .categories-grid {
                grid-template-columns: 1fr;
            }

            .modal-content {
                padding: 25px;
            }
        }
    </style>
</head>
<body>

    <aside>
        <a href="#" class="logo">Major<span>Logs</span></a>
        <ul class="nav-menu">
            <li class="nav-item">
                <a class="nav-link active" onclick="showTab('dashboard')"><span>📊</span> <span>Dashboard</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('topup')"><span>💰</span> <span>User Top-up</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('social-logins')"><span>🔐</span> <span>Social logins</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('tools')"><span>🛠️</span> <span>Tools & Updates</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('format')"><span>📄</span> <span>Format</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('pictures')"><span>🖼️</span> <span>Working Pictures</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('transactions')"><span>💳</span> <span>Transactions</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" onclick="showTab('messages')"><span>💬</span> <span>Messages</span></a>
            </li>
        </ul>
        <div class="nav-item" style="margin-top: auto;">
            <a class="nav-link" style="color: #EF4444;" href="adminlogin.html"><span>🚪</span> <span>Log out</span></a>
        </div>
    </aside>

    <main>
        <nav>
            <button class="icon-btn" id="themeToggle" style="background:none; border:none; cursor:pointer; font-size: 1.2rem; margin-right: 20px;">🌙</button>
            <div class="user-profile">
                <div class="avatar" style="width: 38px; height: 38px; border-radius: 50%; background: #E2E8F0;"></div>
            </div>
        </nav>

        <div class="content-area">
            <section id="dashboard" class="tab-content active">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Platform Overview</h1>
            <p style="color: var(--text-gray);">Real-time statistics across all user accounts.</p>
        </div>
        <button class="btn-secondary" onclick="loadDashboardStats()">🔄 Refresh Stats</button>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div style="color: var(--primary-orange); font-size: 1.5rem; margin-bottom: 10px;">👥</div>
            <h4 style="color: var(--text-gray); font-size: 0.9rem;">Total Users</h4>
            <p id="stat-total-users" style="font-size: 2rem; font-weight: 800;">0</p>
        </div>
        <div class="stat-card">
            <div style="color: var(--success-green); font-size: 1.5rem; margin-bottom: 10px;">💰</div>
            <h4 style="color: var(--text-gray); font-size: 0.9rem;">Combined Balance</h4>
            <p id="stat-total-balance" style="font-size: 2rem; font-weight: 800;"> ₦0.00</p>
        </div>
        <div class="stat-card">
            <div style="color: var(--danger-red); font-size: 1.5rem; margin-bottom: 10px;">📉</div>
            <h4 style="color: var(--text-gray); font-size: 0.9rem;">Total Spent</h4>
            <p id="stat-total-spent" style="font-size: 2rem; font-weight: 800;"> ₦0.00</p>
        </div>
        <div class="stat-card">
            <div style="color: var(--primary-blue); font-size: 1.5rem; margin-bottom: 10px;">📑</div>
            <h4 style="color: var(--text-gray); font-size: 0.9rem;">Total Transactions</h4>
            <p id="stat-total-tx" style="font-size: 2rem; font-weight: 800;">0</p>
        </div>
    </div>
</section>

        <section id="topup" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>User Management</h1>
            <p class="section-description">View users, manage balances, and remove accounts.</p>
        </div>
    </div>

    <div style="margin-bottom: 20px;">
        <input type="text" id="userSearch" placeholder="🔍  Search by username..." oninput="filterUsers(this.value)"
            style="width:100%; padding:12px 16px; border-radius:12px; border:1px solid var(--border-color); background:var(--bg-body); color:var(--text-dark); font-size:0.95rem; font-family:inherit; transition: all 0.2s;">
    </div>

    <div class="stat-card">
        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="text-align: left; border-bottom: 2px solid var(--border-color); color: var(--text-gray);">
                        <th style="padding: 12px;">Username</th>
                        <th style="padding: 12px;">Current Balance</th>
                        <th style="padding: 12px;">Actions</th>
                    </tr>
                </thead>
                <tbody id="userTableBody">
                    </tbody>
            </table>
        </div>
    </div>
</section>

<div id="topupModal" class="modal">
    <div class="modal-content" style="max-width: 400px;">
        <div class="modal-header">
            <h3>Top-up: <span id="targetUser"></span></h3>
            <button class="close-modal" onclick="closeModal('topupModal')">×</button>
        </div>
        <form onsubmit="handleTopupSubmit(event)">
            <input type="hidden" id="topupUserId">
            <div class="form-group">
                <label>Amount to Add (₦)</label>
                <input type="number" id="topupAmount" step="0.01" required>
            </div>
            <button type="submit" class="btn-primary" style="width: 100%;">Confirm Deposit</button>
        </form>
    </div>
</div>

<div id="topupModal" class="modal">
    <div class="modal-content" style="max-width: 400px;">
        <div class="modal-header">
            <h2>Top-up User</h2>
            <button class="close-modal" onclick="closeModal('topupModal')">×</button>
        </div>
        <form id="topupForm" onsubmit="handleTopupSubmit(event)">
            <input type="hidden" id="topupUserId">
            <div class="form-group">
                <label>Username: <span id="topupUsernameDisplay" style="font-weight: 800;"></span></label>
            </div>
            <div class="form-group">
                <label>Amount to Add (₦)</label>
                <input type="number" id="topupAmount" step="0.01" placeholder="0.00" required>
            </div>
            <button type="submit" class="btn-primary" style="width: 100%;">Confirm Top-up</button>
        </form>
    </div>
</div>

            <section id="social-logins" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Social Logins Builder</h1>
            <p class="section-description">Create custom tables and populate them with account data.</p>
        </div>
        <button class="btn-primary" onclick="openCreateTableModal()">+ Create New Table</button>
    </div>

    <div id="dynamicTablesContainer">
        </div>
</section>

<div id="createTableModal" class="modal">
    <div class="modal-content" style="max-width: 500px;">
        <div class="modal-header">
            <h2>New Table Structure</h2>
            <button class="close-modal" onclick="closeModal('createTableModal')">×</button>
        </div>
        <form id="addCategoryForm" onsubmit="handleAddCategory(event)">
            <div class="form-group">
                <label>Table Title (e.g., Facebook Aged Logs)</label>
                <input type="text" id="categoryName" required>
            </div>
            <div class="form-group">
                <label>Columns (Comma separated: e.g. Email, Password, Cookie)</label>
                <input type="text" id="categoryColumns" placeholder="Email, Password, 2FA..." required>
            </div>
            <div class="form-group">
                <label><strong>Price (₦)</strong></label>
                <input type="number" id="categoryPrice" step="0.01" min="0" placeholder="0.00" value="0.00">
            </div>
            <button type="submit" class="btn-primary" style="width: 100%; margin-top: 15px;">Create Table</button>
        </form>
    </div>
</div>

<div id="addRowModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h2>Add Data to <span id="modalTableTitle"></span></h2>
            <button class="close-modal" onclick="closeModal('addRowModal')">×</button>
        </div>
        <form id="addRowForm" onsubmit="handleSaveRow(event)">
            <input type="hidden" id="activeCategoryId">
            <div id="dynamicInputs"></div>
            <button type="submit" class="btn-primary" style="width: 100%; margin-top: 15px;">Save Entry</button>
        </form>
    </div>
</div>

            <section id="tools" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Tools & Updates</h1>
            <p class="section-description">Manage software tools, download links, and version updates.</p>
        </div>
        <button class="btn-primary" onclick="openToolModal()">+ Add New Tool</button>
    </div>

    <div class="stat-card">
        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="text-align: left; border-bottom: 2px solid var(--border-color); color: var(--text-gray);">
                        <th style="padding: 12px;">Tool Name</th>
                        <th style="padding: 12px;">price</th>
                        <th style="padding: 12px;">Download Link</th>
                        <th style="padding: 12px;">Date Added</th>
                        <th style="padding: 12px;">Actions</th>
                    </tr>
                </thead>
                <tbody id="toolsTableBody">
                    </tbody>
            </table>
        </div>
    </div>
</section>


            <section id="format" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Account Formats</h1>
            <p class="section-description">Manage the specific data formats and templates for your account logs.</p>
        </div>
        <button class="btn-primary" onclick="openFormatModal()">+ Add New Format</button>
    </div>

    <div class="stat-card">
        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="text-align: left; border-bottom: 2px solid var(--border-color); color: var(--text-gray);">
                        <th style="padding: 12px;">Format Name</th>
                        <th style="padding: 12px;">Template/Format</th>
                        <th style="padding: 12px;">Date Added</th>
                        <th style="padding: 12px;">Actions</th>
                    </tr>
                </thead>
                <tbody id="formatTableBody">
                    </tbody>
            </table>
        </div>
    </div>
</section>

<div id="formatModal" class="modal">
    <div class="modal-content" style="max-width: 450px;">
        <div class="modal-header">
            <h2>Add Account Format</h2>
            <button class="close-modal" onclick="closeModal('formatModal')">×</button>
        </div>
        <form id="addFormatForm" onsubmit="handleAddFormat(event)">
            <div class="form-group">
                <label>Format Name</label>
                <input type="text" id="formatName" placeholder="e.g., Facebook Standard" required>
            </div>
            <div class="form-group">
                <label>Format Template</label>
                <textarea id="formatTemplate" placeholder="e.g., Email:Password:Cookies" required></textarea>
            </div>
            <div class="form-group">
                <label><strong>Price (₦)</strong></label>
                <input type="number" id="formatPrice" step="0.01" min="0" placeholder="0.00" value="0.00">
            </div>
            <div style="display: flex; gap: 10px; margin-top: 25px;">
                <button type="button" class="btn-secondary" onclick="closeModal('formatModal')" style="flex: 1; background: var(--border-color); color: var(--text-dark);">Cancel</button>
                <button type="submit" class="btn-primary" style="flex: 1;">Save Format</button>
            </div>
        </form>
    </div>
</div>
            <section id="pictures" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Working Pictures</h1>
            <p class="section-description">Upload and manage groups of proof or working images.</p>
        </div>
        <button class="btn-primary" onclick="openPictureModal()">+ Upload New Group</button>
    </div>

    <div id="galleryContainer" class="categories-grid">
        </div>
</section>

<div id="pictureModal" class="modal">
    <div class="modal-content" style="max-width: 500px;">
        <div class="modal-header">
            <h2>Upload Image Group</h2>
            <button class="close-modal" onclick="closeModal('pictureModal')">×</button>
        </div>
        <form id="uploadPicturesForm" onsubmit="handleUploadPictures(event)">
            <div class="form-group">
                <label>Group Title</label>
                <input type="text" id="groupTitle" placeholder="e.g., Facebook Working Proof - Oct" required>
            </div>
            <div class="form-group">
                <label>Select Images (You can select multiple)</label>
                <input type="file" id="groupImages" accept="image/*" multiple required>
                <p style="font-size: 0.8rem; color: var(--text-gray); margin-top: 5px;">Hold Ctrl/Cmd to select more than one image.</p>
            </div>
            <div class="form-group">
                <label><strong>Price (₦)</strong></label>
                <input type="number" id="groupPrice" step="0.01" min="0" placeholder="0.00" value="0.00">
            </div>
            <div class="form-group">
                <label><strong>Download Link (shown to user after purchase)</strong></label>
                <input type="url" id="galleryLink" placeholder="https://drive.google.com/...">
            </div>
            <div id="uploadPreview" style="display: flex; flex-wrap: wrap; gap: 10px; margin-top: 15px;"></div>
            
            <div style="display: flex; gap: 10px; margin-top: 25px;">
                <button type="button" class="btn-secondary" onclick="closeModal('pictureModal')" style="flex: 1; background: var(--border-color); color: var(--text-dark);">Cancel</button>
                <button type="submit" class="btn-primary" style="flex: 1;">Upload Gallery</button>
            </div>
        </form>
    </div>
</div>
            <section id="transactions" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>User Transactions</h1>
            <p class="section-description">A complete history of all deposits and purchases across the platform.</p>
        </div>
        <button class="btn-secondary" onclick="loadTransactions()">🔄 Refresh List</button>
    </div>

    <div class="stat-card">
        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="text-align: left; border-bottom: 2px solid var(--border-color); color: var(--text-gray);">
                        <th style="padding: 12px;">Date</th>
                        <th style="padding: 12px;">User</th>
                        <th style="padding: 12px;">Type</th>
                        <th style="padding: 12px;">Amount</th>
                        <th style="padding: 12px;">Description</th>
                        <th style="padding: 12px;">Status</th>
                    </tr>
                </thead>
                <tbody id="transactionsTableBody">
                    </tbody>
            </table>
        </div>
    </div>
</section>
            
            <section id="messages" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h1>Global Announcements</h1>
            <p class="section-description">This message will appear on all users' dashboards upon login or refresh.</p>
        </div>
    </div>

    <div class="stat-card">
        <form onsubmit="handleSaveAnnouncement(event)">
            <div class="form-group">
                <label>Current Announcement Message</label>
                <textarea id="announcementText" placeholder="e.g., We have updated our Facebook Aged logs! Check them out now." style="min-height: 120px;" required></textarea>
            </div>
            
            <div style="display: flex; gap: 15px; align-items: center; margin-top: 15px;">
                <button type="submit" class="btn-primary">Update Announcement</button>
                <button type="button" class="btn-danger" onclick="clearAnnouncement()" style="background:#fee2e2; color:#ef4444;">Clear/Hide Message</button>
            </div>
        </form>
    </div>

    <div id="announcementStatus" style="margin-top: 20px; padding: 15px; border-radius: 10px; display: none;">
        </div>
</section>
        </div>

        <div id="tools" class="tab-content">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <div>
            <h2>Manage Tools</h2>
            <p style="color: var(--text-gray); margin-top: 5px;">Create and manage downloadable tools for your users</p>
        </div>
        <button class="btn-primary" onclick="openToolModal()">
            + Add New Tool
        </button>
    </div>
    <div id="toolsContainer" class="categories-grid"></div>
</div>

<!-- Tool Modal -->
<div id="toolModal" class="modal">
    <div class="modal-content" style="width: 90%; max-width: 500px;">
        <span class="close-btn" onclick="closeModal('toolModal')">&times;</span>
        <h2>Add New Tool</h2>
        
        <form id="addToolForm" onsubmit="handleAddTool(event)">
            <div class="form-group">
                <label><strong>Tool Name</strong></label>
                <input 
                    type="text" 
                    id="toolName" 
                    placeholder="e.g., SEO Analyzer Pro"
                    required
                >
            </div>
            
            <div class="form-group">
                <label><strong>Download Link</strong></label>
                <input 
                    type="url" 
                    id="toolLink" 
                    placeholder="https://example.com/tool"
                    required
                >
            </div>
            
            <div class="form-group">
                <label><strong>Price (₦)</strong></label>
                <input 
                    type="number" 
                    id="toolPrice" 
                    step="0.01" 
                    min="0" 
                    placeholder="29.99"
                    required
                >
            </div>
            
            <button type="submit" class="btn-primary" style="width: 100%; margin-top: 20px;">
                Add Tool
            </button>
        </form>
    </div>
</div>
    </main>

    <!-- Add Category Modal -->
    <div id="addCategoryModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Category</h2>
                <button class="close-modal" onclick="closeModal('addCategoryModal')">×</button>
            </div>
            <form id="addCategoryForm" onsubmit="handleAddCategory(event)">
                <div class="form-group">
                    <label>Category Name</label>
                    <input type="text" id="categoryName" placeholder="e.g., Facebook, Google, Twitter" required>
                </div>

                <div class="form-group">
                    <label>Display Image (Optional)</label>
                    <input type="file" id="categoryImage" accept="image/*">
                    <div id="imagePreview" class="image-preview" style="display: none;"></div>
                </div>

                <div class="form-group">
                    <label>Columns</label>
                    <p style="color: var(--text-gray); font-size: 0.9rem; margin-top: 5px;">Define columns for data storage</p>
                    <div id="columnsContainer" class="columns-container">
                        <div class="column-item">
                            <input type="text" class="column-input" placeholder="Column name" value="username" required>
                            <button type="button" class="btn-danger" onclick="removeColumn(this)">−</button>
                        </div>
                    </div>
                    <button type="button" class="btn-secondary" onclick="addColumnInput('addCategoryForm')" style="width: 100%; margin-top: 10px;">+ Add Column</button>
                </div>

                <div style="display: flex; gap: 10px; margin-top: 25px;">
                    <button type="button" class="btn-secondary" onclick="closeModal('addCategoryModal')" style="flex: 1; background: var(--border-color); color: var(--text-dark);">Cancel</button>
                    <button type="submit" class="btn-primary" style="flex: 1;">Create Category</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add Subcategory Modal -->
    <div id="addSubcategoryModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add Subcategory</h2>
                <button class="close-modal" onclick="closeModal('addSubcategoryModal')">×</button>
            </div>
            <form id="addSubcategoryForm" onsubmit="handleAddSubcategory(event)">
                <input type="hidden" id="subCategoryId">

                <div class="form-group">
                    <label>Subcategory Name</label>
                    <input type="text" id="subcategoryName" placeholder="e.g., Working Facebook" required>
                </div>

                <div class="form-group">
                    <label>Columns</label>
                    <p style="color: var(--text-gray); font-size: 0.9rem; margin-top: 5px;">Define columns for this subcategory</p>
                    <div id="subColumnsContainer" class="columns-container">
                        <div class="column-item">
                            <input type="text" class="column-input" placeholder="Column name" value="status" required>
                            <button type="button" class="btn-danger" onclick="removeColumn(this)">−</button>
                        </div>
                    </div>
                    <button type="button" class="btn-secondary" onclick="addColumnInput('addSubcategoryForm')" style="width: 100%; margin-top: 10px;">+ Add Column</button>
                </div>

                <div style="display: flex; gap: 10px; margin-top: 25px;">
                    <button type="button" class="btn-secondary" onclick="closeModal('addSubcategoryModal')" style="flex: 1; background: var(--border-color); color: var(--text-dark);">Cancel</button>
                    <button type="submit" class="btn-primary" style="flex: 1;">Create Subcategory</button>
                </div>
            </form>
        </div>
    </div>

<script>
// ─── API ENDPOINTS ────────────────────────────────────────────────────────────
const SOCIAL_API    = '../API/social_builder.php';
const USER_API      = '../API/users.php';
const TOOLS_API     = '../API/tools.php';
const FORMAT_API    = '../API/formats.php';
const PICTURES_API  = '../API/pictures.php';
const MSG_API       = '../API/announcements.php';
const TRANS_API     = '../API/transactions.php';

// ─── SINGLE showTab FUNCTION ──────────────────────────────────────────────────
function showTab(tabId) {
    document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.nav-link').forEach(l => l.classList.remove('active'));

    const tab = document.getElementById(tabId);
    if (tab) tab.classList.add('active');

    if (event && event.target) event.target.closest('.nav-link')?.classList.add('active');

    if (tabId === 'dashboard')     loadDashboardStats();
    if (tabId === 'social-logins') loadCategories();
    if (tabId === 'topup')         loadUsers();
    if (tabId === 'tools')         loadTools();
    if (tabId === 'format')        loadFormats();
    if (tabId === 'pictures')      loadGalleries();
    if (tabId === 'messages')      loadCurrentAnnouncement();
    if (tabId === 'transactions')  loadTransactions();
}

// ─── DASHBOARD ────────────────────────────────────────────────────────────────
async function loadDashboardStats() {
    try {
        const res    = await fetch('../API/stats.php');
        const result = await res.json();
        if (result.success) {
            document.getElementById('stat-total-users').innerText    = result.data.total_users;
            document.getElementById('stat-total-balance').innerText  = ` ₦${parseFloat(result.data.total_balance).toFixed(2)}`;
            document.getElementById('stat-total-spent').innerText    = ` ₦${parseFloat(result.data.total_spent).toFixed(2)}`;
            document.getElementById('stat-total-tx').innerText       = result.data.total_transactions;
        }
    } catch (e) { console.error('Stats error:', e); }
}

// ─── TRANSACTIONS ─────────────────────────────────────────────────────────────
async function loadTransactions() {
    const tbody = document.getElementById('transactionsTableBody');
    if (!tbody) return;
    tbody.innerHTML = '<tr><td colspan="6" style="text-align:center;padding:20px;">Loading history...</td></tr>';

    try {
        const res    = await fetch(`${TRANS_API}?action=list_all`);
        const result = await res.json();

        if (result.success) {
            if (!result.data || result.data.length === 0) {
                tbody.innerHTML = '<tr><td colspan="6" style="text-align:center;padding:20px;color:var(--text-gray);">No transactions found.</td></tr>';
                return;
            }
            tbody.innerHTML = result.data.map(trx => `
                <tr style="border-bottom:1px solid var(--border-color);">
                    <td style="padding:12px;font-size:0.85rem;color:var(--text-gray);">${trx.created_at}</td>
                    <td style="padding:12px;font-weight:600;">${trx.username}</td>
                    <td style="padding:12px;">
                        <span style="padding:4px 8px;border-radius:6px;font-size:0.75rem;font-weight:700;text-transform:uppercase;
                            background:${trx.type==='topup'?'#dcfce7':'#fee2e2'};
                            color:${trx.type==='topup'?'#166534':'#991b1b'};">
                            ${trx.type}
                        </span>
                    </td>
                    <td style="padding:12px;font-weight:700;color:${trx.type==='topup'?'var(--success-green)':'var(--danger-red)'};">
                        ${trx.type==='topup'?'+':'-'} ₦${parseFloat(trx.amount).toFixed(2)}
                    </td>
                    <td style="padding:12px;font-size:0.9rem;">${trx.description||'No description'}</td>
                    <td style="padding:12px;">
                        <span style="color:var(--success-green);font-weight:600;">● ${trx.status}</span>
                    </td>
                </tr>
            `).join('');
        } else {
            tbody.innerHTML = `<tr><td colspan="6" style="color:red;text-align:center;padding:20px;">API Error: ${result.message||'Unknown'}</td></tr>`;
        }
    } catch (e) {
        tbody.innerHTML = `<tr><td colspan="6" style="color:red;text-align:center;padding:20px;">Network error — check console.</td></tr>`;
        console.error('Transactions error:', e);
    }
}

// ─── USERS / TOP-UP ───────────────────────────────────────────────────────────
let allUsers = [];

async function loadUsers() {
    const tbody = document.getElementById('userTableBody');
    if (!tbody) return;
    tbody.innerHTML = '<tr><td colspan="3" style="text-align:center;padding:20px;">Loading users...</td></tr>';
    try {
        const res    = await fetch(`${USER_API}?action=list`);
        const result = await res.json();
        if (result.success) { allUsers = result.users; renderUsers(allUsers); }
    } catch (e) {
        tbody.innerHTML = '<tr><td colspan="3" style="color:red;text-align:center;">Error connecting to server</td></tr>';
    }
}

function renderUsers(users) {
    const tbody = document.getElementById('userTableBody');
    if (!users.length) {
        tbody.innerHTML = '<tr><td colspan="3" style="text-align:center;padding:20px;color:var(--text-gray);">No users found.</td></tr>';
        return;
    }
    tbody.innerHTML = users.map(u => `
        <tr style="border-bottom:1px solid var(--border-color);">
            <td style="padding:12px;font-weight:600;">${u.username}</td>
            <td style="padding:12px;font-weight:700;color:var(--success-green);">₦${parseFloat(u.balance).toFixed(2)}</td>
            <td style="padding:12px;display:flex;gap:10px;">
                <button class="btn-secondary" onclick="openTopupModal(${u.id},'${u.username}')">Top-up</button>
                <button class="btn-danger" onclick="deleteUser(${u.id})">Delete</button>
            </td>
        </tr>
    `).join('');
}

function filterUsers(query) {
    const q        = query.toLowerCase().trim();
    const filtered = !q ? allUsers : allUsers.filter(u => u.username.toLowerCase().includes(q));
    renderUsers(filtered);
    const input = document.getElementById('userSearch');
    if (input) input.style.borderColor = q && !filtered.length ? '#EF4444' : filtered.length && q ? '#10B981' : 'var(--border-color)';
}

function openTopupModal(id, name) {
    document.getElementById('topupUserId').value    = id;
    document.getElementById('targetUser').innerText = name;
    document.getElementById('topupModal').classList.add('active');
}

async function handleTopupSubmit(e) {
    e.preventDefault();
    const fd = new FormData();
    fd.append('action', 'topup');
    fd.append('id',     document.getElementById('topupUserId').value);
    fd.append('amount', document.getElementById('topupAmount').value);
    const res    = await fetch(USER_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { closeModal('topupModal'); loadUsers(); }
    else alert('❌ ' + (result.message||'Top-up failed'));
}

async function deleteUser(id) {
    if (!confirm('Are you sure? This cannot be undone.')) return;
    const fd = new FormData();
    fd.append('action', 'delete');
    fd.append('id', id);
    await fetch(USER_API, { method:'POST', body:fd });
    loadUsers();
}

// ─── SOCIAL LOGINS ────────────────────────────────────────────────────────────
function openCreateTableModal() {
    document.getElementById('addCategoryForm').reset();
    document.getElementById('createTableModal').classList.add('active');
}

async function handleAddCategory(e) {
    e.preventDefault();
    const title   = document.getElementById('categoryName').value.trim();
    const columns = document.getElementById('categoryColumns').value.trim();
    const price   = document.getElementById('categoryPrice')?.value || '0.00';
    if (!title || !columns) { alert('Please fill in all fields'); return; }
    const fd = new FormData();
    fd.append('action', 'create_table');
    fd.append('title', title);
    fd.append('columns', columns);
    fd.append('price', price);
    try {
        const res    = await fetch(SOCIAL_API, { method:'POST', body:fd });
        const result = await res.json();
        if (result.success) { closeModal('createTableModal'); document.getElementById('addCategoryForm').reset(); loadCategories(); }
        else alert('❌ ' + (result.message||'Error creating table'));
    } catch (e) { alert('❌ ' + e.message); }
}

async function loadCategories() {
    const container = document.getElementById('dynamicTablesContainer');
    if (!container) return;
    container.innerHTML = '<div style="text-align:center;padding:30px;">Loading...</div>';
    try {
        const res    = await fetch(`${SOCIAL_API}?action=get_structure`);
        const result = await res.json();
        if (result.success) {
            if (!result.data || !result.data.length) {
                container.innerHTML = '<p style="text-align:center;padding:30px;color:var(--text-gray);">No tables yet. Click "+ Create New Table".</p>';
                return;
            }
            container.innerHTML = result.data.map(table => `
                <div class="stat-card" style="margin-bottom:30px;border:1px solid var(--border-color);">
                    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:15px;">
                        <div>
                            <h3 style="margin:0;">${table.title}</h3>
                            <p style="color:var(--text-gray);margin:5px 0 0;font-size:0.85rem;">
                                <strong>Columns:</strong> ${(table.columns||[]).join(', ')||'None'} •
                                <strong>Price:</strong> <span style="color:var(--primary-orange);font-weight:700;"> ₦${parseFloat(table.price||0).toFixed(2)}</span>
                            </p>
                        </div>
                        <div style="display:flex;gap:10px;">
                            <button class="btn-primary" onclick="openAddRowModal(${table.id},'${table.title}','${(table.columns||[]).join(',')}')">+ Add Data</button>
                            <button class="btn-danger" onclick="deleteCategory(${table.id})">Delete Table</button>
                        </div>
                    </div>
                    ${table.rows && table.rows.length ? `
                        <div style="overflow-x:auto;">
                            <table style="width:100%;border-collapse:collapse;">
                                <thead style="background:var(--bg-body);">
                                    <tr>${table.columns.map(c=>`<th style="padding:12px;text-align:left;border-bottom:2px solid var(--border-color);">${c}</th>`).join('')}
                                        <th style="padding:12px;text-align:center;border-bottom:2px solid var(--border-color);width:80px;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    ${table.rows.map(row=>`
                                        <tr style="border-bottom:1px solid var(--border-color);">
                                            ${table.columns.map(c=>`<td style="padding:12px;">${row.data[c]||'-'}</td>`).join('')}
                                            <td style="padding:12px;text-align:center;">
                                                <button onclick="deleteRow(${row.id})" style="color:var(--danger-red);background:none;border:none;cursor:pointer;font-size:1.2rem;">✕</button>
                                            </td>
                                        </tr>
                                    `).join('')}
                                </tbody>
                            </table>
                        </div>
                    ` : `<div style="background:rgba(100,116,139,0.1);padding:20px;border-radius:8px;text-align:center;"><p style="color:var(--text-gray);margin:0;">No entries yet.</p></div>`}
                </div>
            `).join('');
        } else {
            container.innerHTML = `<p style="color:red;text-align:center;padding:20px;">Error: ${result.message||'Unknown'}</p>`;
        }
    } catch (e) {
        container.innerHTML = '<p style="color:red;text-align:center;padding:20px;">Failed to load categories.</p>';
        console.error(e);
    }
}

async function deleteCategory(id) {
    if (!confirm('Delete this table and all its data?')) return;
    const fd = new FormData();
    fd.append('action', 'delete_category');
    fd.append('id', id);
    const res    = await fetch(SOCIAL_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) loadCategories();
    else alert('❌ ' + (result.message||'Delete failed'));
}

function openAddRowModal(id, title, columns) {
    document.getElementById('activeCategoryId').value  = id;
    document.getElementById('modalTableTitle').innerText = title;
    const inputContainer = document.getElementById('dynamicInputs');
    inputContainer.innerHTML = columns.split(',').map(col => `
        <div class="form-group" style="margin-bottom:15px;">
            <label style="display:block;margin-bottom:5px;font-weight:600;">${col.trim()}</label>
            <input type="text" data-column="${col.trim()}" class="dynamic-field" placeholder="Enter ${col.trim()}..." style="width:100%;" required>
        </div>
    `).join('');
    document.getElementById('addRowModal').classList.add('active');
}

async function handleSaveRow(e) {
    e.preventDefault();
    const catId  = document.getElementById('activeCategoryId').value;
    const rowData = {};
    document.querySelectorAll('.dynamic-field').forEach(f => { rowData[f.getAttribute('data-column')] = f.value; });
    const fd = new FormData();
    fd.append('action', 'add_row');
    fd.append('category_id', catId);
    fd.append('data', JSON.stringify(rowData));
    const res    = await fetch(SOCIAL_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { closeModal('addRowModal'); loadCategories(); }
    else alert('❌ ' + (result.message||'Failed to add data'));
}

async function deleteRow(id) {
    if (!confirm('Delete this entry?')) return;
    const fd = new FormData();
    fd.append('action', 'delete_row');
    fd.append('id', id);
    const res    = await fetch(SOCIAL_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) loadCategories();
    else alert('❌ ' + (result.message||'Failed to delete'));
}

// ─── TOOLS ────────────────────────────────────────────────────────────────────
function openToolModal() {
    document.getElementById('addToolForm').reset();
    document.getElementById('toolModal').classList.add('active');
}

async function loadTools() {
    const tbody = document.getElementById('toolsTableBody');
    if (!tbody) return;
    tbody.innerHTML = '<tr><td colspan="5" style="text-align:center;padding:20px;">Loading tools...</td></tr>';
    try {
        const res    = await fetch(`${TOOLS_API}?action=list`);
        const result = await res.json();
        if (result.success) {
            if (!result.data.length) {
                tbody.innerHTML = '<tr><td colspan="5" style="text-align:center;padding:20px;color:var(--text-gray);">No tools added yet.</td></tr>';
                return;
            }
            tbody.innerHTML = result.data.map(t => `
                <tr style="border-bottom:1px solid var(--border-color);">
                    <td style="padding:12px;font-weight:600;">${t.name}</td>
                    <td style="padding:12px;color:var(--primary-orange);font-weight:700;"> ₦${parseFloat(t.price).toFixed(2)}</td>
                    <td style="padding:12px;">${t.download_link ? `<a href="${t.download_link}" target="_blank" style="color:var(--success-green);">✓ View Link</a>` : '<span style="color:var(--text-gray);">No link</span>'}</td>
                    <td style="padding:12px;font-size:0.85rem;color:var(--text-gray);">${t.created_at ? new Date(t.created_at).toLocaleDateString() : 'N/A'}</td>
                    <td style="padding:12px;"><button class="btn-danger" onclick="deleteTool(${t.id})">Delete</button></td>
                </tr>
            `).join('');
        }
    } catch (e) {
        tbody.innerHTML = '<tr><td colspan="5" style="color:red;text-align:center;padding:20px;">Error loading tools.</td></tr>';
        console.error(e);
    }
}

async function handleAddTool(e) {
    e.preventDefault();
    const fd = new FormData();
    fd.append('action', 'create');
    fd.append('name',   document.getElementById('toolName').value.trim());
    fd.append('link',   document.getElementById('toolLink').value.trim());
    fd.append('price',  document.getElementById('toolPrice').value);
    const res    = await fetch(TOOLS_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { closeModal('toolModal'); loadTools(); }
    else alert('❌ ' + (result.message||'Unknown error'));
}

async function deleteTool(id) {
    if (!confirm('Delete this tool?')) return;
    const fd = new FormData();
    fd.append('action', 'delete');
    fd.append('id', id);
    const res    = await fetch(TOOLS_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) loadTools();
    else alert('❌ ' + (result.message||'Delete failed'));
}

// ─── FORMATS ──────────────────────────────────────────────────────────────────
function openFormatModal() {
    document.getElementById('addFormatForm').reset();
    document.getElementById('formatModal').classList.add('active');
}

async function loadFormats() {
    const tbody = document.getElementById('formatTableBody');
    if (!tbody) return;
    tbody.innerHTML = '<tr><td colspan="4" style="text-align:center;padding:20px;">Loading formats...</td></tr>';
    try {
        const res    = await fetch(`${FORMAT_API}?action=list`);
        const result = await res.json();
        if (result.success) {
            if (!result.data.length) {
                tbody.innerHTML = '<tr><td colspan="4" style="text-align:center;padding:20px;color:var(--text-gray);">No formats added yet.</td></tr>';
                return;
            }
            tbody.innerHTML = result.data.map(f => `
                <tr style="border-bottom:1px solid var(--border-color);">
                    <td style="padding:12px;font-weight:600;">${f.name}</td>
                    <td style="padding:12px;max-width:250px;overflow:hidden;text-overflow:ellipsis;">${f.template.substring(0,40)}...</td>
                    <td style="padding:12px;font-size:0.85rem;color:var(--text-gray);">${f.created_at ? new Date(f.created_at).toLocaleDateString() : 'N/A'}</td>
                    <td style="padding:12px;"><button class="btn-danger" onclick="deleteFormat(${f.id})">Delete</button></td>
                </tr>
            `).join('');
        }
    } catch (e) { console.error(e); }
}

async function handleAddFormat(e) {
    e.preventDefault();
    const fd = new FormData();
    fd.append('action',   'create');
    fd.append('name',     document.getElementById('formatName').value);
    fd.append('template', document.getElementById('formatTemplate').value);
    fd.append('price',    document.getElementById('formatPrice').value);
    const res    = await fetch(FORMAT_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { closeModal('formatModal'); loadFormats(); }
    else alert('❌ ' + (result.message||'Unknown error'));
}

async function deleteFormat(id) {
    if (!confirm('Delete this format?')) return;
    const fd = new FormData();
    fd.append('action', 'delete');
    fd.append('id', id);
    await fetch(FORMAT_API, { method:'POST', body:fd });
    loadFormats();
}

// ─── PICTURES / GALLERIES ─────────────────────────────────────────────────────
function openPictureModal() {
    document.getElementById('uploadPicturesForm').reset();
    document.getElementById('uploadPreview').innerHTML = '';
    document.getElementById('pictureModal').classList.add('active');
}

async function handleUploadPictures(e) {
    e.preventDefault();
    const fd = new FormData();
    fd.append('action', 'upload');
    fd.append('title',  document.getElementById('groupTitle').value);
    fd.append('price',  document.getElementById('groupPrice').value);
    fd.append('link',   document.getElementById('galleryLink').value);
    Array.from(document.getElementById('groupImages').files).forEach(f => fd.append('images[]', f));
    const res    = await fetch(PICTURES_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { closeModal('pictureModal'); loadGalleries(); }
    else alert('❌ ' + (result.message||'Unknown error'));
}

async function loadGalleries() {
    const container = document.getElementById('galleryContainer');
    if (!container) return;
    container.innerHTML = '<div style="text-align:center;padding:30px;">Loading galleries...</div>';
    try {
        const res    = await fetch(`${PICTURES_API}?action=list`);
        const result = await res.json();
        if (result.success) {
            if (!result.data.length) {
                container.innerHTML = '<p style="text-align:center;padding:20px;color:var(--text-gray);">No galleries added yet.</p>';
                return;
            }
            container.innerHTML = result.data.map(g => `
                <div class="category-card" style="padding:20px;">
                    <div style="display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:15px;">
                        <h3 style="margin:0;flex:1;">${g.title}</h3>
                        <span style="background:var(--primary-orange);color:white;padding:6px 14px;border-radius:20px;font-weight:600;font-size:0.9rem;white-space:nowrap;margin-left:10px;"> ₦${parseFloat(g.price).toFixed(2)}</span>
                    </div>
                    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin:15px 0;">
                        ${(g.images||[]).map(img=>`<img src="../uploads/gallery/${img}" style="width:100%;aspect-ratio:1;object-fit:cover;border-radius:8px;" alt="gallery">`).join('')}
                    </div>
                    ${g.link ? `<p style="margin:10px 0;font-size:0.85rem;color:var(--text-gray);">🔗 <a href="${g.link}" target="_blank" style="color:var(--primary-blue);">View Download Link</a></p>` : ''}
                    <button class="btn-danger" onclick="deleteGallery(${g.id})" style="width:100%;margin-top:15px;">Delete Gallery</button>
                </div>
            `).join('');
        }
    } catch (e) { console.error(e); }
}

async function deleteGallery(id) {
    if (!confirm('Delete this entire image group?')) return;
    const fd = new FormData();
    fd.append('action', 'delete');
    fd.append('id', id);
    await fetch(PICTURES_API, { method:'POST', body:fd });
    loadGalleries();
}

// ─── ANNOUNCEMENTS ────────────────────────────────────────────────────────────
async function loadCurrentAnnouncement() {
    const textarea   = document.getElementById('announcementText');
    const previewDiv = document.getElementById('announcementStatus');
    try {
        const res    = await fetch(`${MSG_API}?action=get`);
        const result = await res.json();
        if (result.success && result.data) {
            textarea.value = result.data.message;
            previewDiv.style.cssText = 'display:block;background:#f0f9ff;border:1px solid #bae6fd;padding:15px;border-radius:10px;';
            previewDiv.innerHTML = `<strong>Current Live Message:</strong><p style="margin-top:10px;">${result.data.message}</p>`;
        } else {
            textarea.value = '';
            previewDiv.style.cssText = 'display:block;background:#f1f5f9;padding:15px;border-radius:10px;';
            previewDiv.innerHTML = '<i>No active announcement currently set.</i>';
        }
    } catch (e) { console.error(e); }
}

async function handleSaveAnnouncement(e) {
    e.preventDefault();
    const fd = new FormData();
    fd.append('action', 'update');
    fd.append('message', document.getElementById('announcementText').value);
    const res    = await fetch(MSG_API, { method:'POST', body:fd });
    const result = await res.json();
    if (result.success) { alert('Announcement updated!'); loadCurrentAnnouncement(); }
}

async function clearAnnouncement() {
    if (!confirm('Hide the announcement from users?')) return;
    const fd = new FormData();
    fd.append('action', 'clear');
    await fetch(MSG_API, { method:'POST', body:fd });
    document.getElementById('announcementText').value = '';
    loadCurrentAnnouncement();
}

// ─── MODAL HELPERS ────────────────────────────────────────────────────────────
function closeModal(id) {
    const el = document.getElementById(id);
    if (el) el.classList.remove('active');
}

// ─── INIT ─────────────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', function () {
    loadDashboardStats();

    // Image preview listener (safe — DOM is ready)
    const groupImagesInput = document.getElementById('groupImages');
    if (groupImagesInput) {
        groupImagesInput.addEventListener('change', function (e) {
            const preview = document.getElementById('uploadPreview');
            preview.innerHTML = '';
            Array.from(e.target.files).forEach(file => {
                const reader = new FileReader();
                reader.onload = ev => {
                    const img = document.createElement('img');
                    img.src   = ev.target.result;
                    Object.assign(img.style, { width:'60px', height:'60px', objectFit:'cover', borderRadius:'8px' });
                    preview.appendChild(img);
                };
                reader.readAsDataURL(file);
            });
        });
    }

    // Theme toggle
    document.getElementById('themeToggle').addEventListener('click', function () {
        const html     = document.documentElement;
        const isDark   = html.getAttribute('data-theme') === 'dark';
        html.setAttribute('data-theme', isDark ? 'light' : 'dark');
        this.textContent = isDark ? '🌙' : '☀️';
    });
});
</script>
</body>
</html>