<?php
// Database Configuration
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'creative_touch_interiors');

// Create database connection
$conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);

// Check connection
if ($conn->connect_error) {
    error_log("Database connection failed: " . $conn->connect_error);
    die("Service temporarily unavailable. Please try again shortly.");
}

// Set charset to utf8mb4
$conn->set_charset("utf8mb4");

// Base URL - Dynamic detection to support localhost/project/ or custom document roots
$scriptDir = dirname($_SERVER['SCRIPT_NAME'] ?? '');
$scriptDir = str_replace('\\', '/', $scriptDir);
if (strpos($scriptDir, '/admin') !== false) {
    $scriptDir = dirname($scriptDir);
}
$basePath = rtrim($scriptDir, '/') . '/';
define('BASE_URL', (isset($_SERVER['HTTP_HOST']) ? ((!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? "https://" : "http://") . $_SERVER['HTTP_HOST'] . $basePath : 'http://localhost/project/creative_touch_interiors/'));

// Site Configuration
define('SITE_NAME', 'Creative Touch Interiors');
define('SITE_EMAIL', 'harshchotaliya@gmail.com');
define('APP_VERSION', '2.7.0');

// Authoritative Base Spatial Execution Rate Configuration (₹/sq.ft)
define('BASE_SPATIAL_RATE', 500.00);

// Timezone Configuration
date_default_timezone_set('Asia/Kolkata');

// Start session if not already started
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Helper function to sanitize input (trimming only; SQL safety is handled by Prepared Statements and HTML safety by htmlspecialchars on output)
function sanitize($data) {
    return trim((string)$data);
}

// Helper function to check if regular user is logged in
function isUserLoggedIn() {
    return !empty($_SESSION['user_id']);
}

// Helper function to check if admin is logged in
function isAdminLoggedIn() {
    return isset($_SESSION['admin_id']) && isset($_SESSION['admin_username']);
}

// Helper function to get current admin role
function getAdminRole() {
    return $_SESSION['admin_role'] ?? '';
}

// Helper function to get human-readable admin role label
function getAdminRoleLabel($role = null) {
    $r = $role ?? getAdminRole();
    switch ($r) {
        case 'super_admin':
            return 'Super Admin';
        case 'admin':
            return 'Admin';
        case 'receptionist':
            return 'Receptionist';
        default:
            return !empty($r) ? ucfirst(str_replace('_', ' ', $r)) : 'Administrator';
    }
}

// Helper function to check if current user is Super Admin
function isSuperAdmin() {
    return isAdminLoggedIn() && getAdminRole() === 'super_admin';
}

// Helper function to check if current user is Admin
function isAdminRole() {
    return isAdminLoggedIn() && getAdminRole() === 'admin';
}

// Helper function to check if current user is Receptionist
function isReceptionist() {
    return isAdminLoggedIn() && getAdminRole() === 'receptionist';
}

// Helper function to check if current admin has one of the allowed roles
function hasRole($allowedRoles) {
    if (!isAdminLoggedIn()) {
        return false;
    }
    if (!is_array($allowedRoles)) {
        $allowedRoles = [$allowedRoles];
    }
    return in_array(getAdminRole(), $allowedRoles, true);
}

// Helper function to prevent browser caching on protected pages
function preventPageCaching() {
    if (!headers_sent()) {
        header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
        header("Cache-Control: post-check=0, pre-check=0", false);
        header("Pragma: no-cache");
        header("Expires: Sat, 26 Jul 1997 05:00:00 GMT");
    }
}

// Helper function to enforce user authentication on protected pages
function requireUserLogin($redirectUrl = 'login.php') {
    preventPageCaching();
    if (!isUserLoggedIn()) {
        redirect($redirectUrl);
    }
}

// Helper function to enforce admin authentication on protected pages
function requireAdminLogin($redirectUrl = 'login.php') {
    preventPageCaching();
    if (!isAdminLoggedIn()) {
        redirect($redirectUrl);
    }
}

// Helper function to enforce specific roles on restricted pages
function requireRoles($allowedRoles, $redirectUrl = 'dashboard.php') {
    preventPageCaching();
    if (!isAdminLoggedIn()) {
        redirect('login.php');
    }
    if (!hasRole($allowedRoles)) {
        redirect($redirectUrl . (strpos($redirectUrl, '?') === false ? '?' : '&') . 'error=' . urlencode('Access restricted: You do not have permission to access this section.'));
    }
}

// Helper function to enforce Super Admin role on restricted management pages
function requireSuperAdmin($redirectUrl = 'dashboard.php') {
    requireRoles(['super_admin'], $redirectUrl);
}

// Helper function to completely destroy user session
function destroyUserSession() {
    unset($_SESSION['user_id']);
    unset($_SESSION['user_name']);
    unset($_SESSION['user_email']);
    
    $_SESSION = array();
    
    if (ini_get("session.use_cookies")) {
        $params = session_get_cookie_params();
        setcookie(
            session_name(),
            '',
            time() - 42000,
            $params["path"],
            $params["domain"],
            $params["secure"],
            $params["httponly"]
        );
    }
    
    if (session_status() === PHP_SESSION_ACTIVE) {
        @session_destroy();
    }
}

// Helper function to redirect
function redirect($url) {
    header("Location: " . $url);
    exit();
}

// Helper function to get site content
function getSiteContent($key) {
    global $conn;
    $sql = "SELECT content FROM website_content WHERE section_key = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $key);
    $stmt->execute();
    $result = $stmt->get_result();
    if ($row = $result->fetch_assoc()) {
        return $row['content'];
    }
    return '';
}

// CSRF Protection Helpers
function csrf_token() {
    if (empty($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }
    return $_SESSION['csrf_token'];
}

function csrf_field() {
    return '<input type="hidden" name="csrf_token" value="' . htmlspecialchars(csrf_token()) . '">';
}

function validate_csrf() {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        if (!isset($_POST['csrf_token']) || !hash_equals($_SESSION['csrf_token'] ?? '', $_POST['csrf_token'])) {
            return false;
        }
    }
    return true;
}

// Helper function to format and standardize customer-facing budget range labels
if (!function_exists('formatBudgetDisplay')) {
    function formatBudgetDisplay($rawBudget) {
        if (empty($rawBudget) || strtolower(trim($rawBudget)) === 'null' || strtolower(trim($rawBudget)) === 'invalid') {
            return 'Flexible / Custom';
        }
        $raw = trim($rawBudget);
        $lower = strtolower($raw);

        if ($lower === 'budget_not_sure' || stripos($raw, 'not sure') !== false || stripos($raw, 'not decided') !== false) {
            return 'Not decided yet';
        }

        $map = [
            'budget_1_3'          => '₹1 Lakh – ₹3 Lakhs',
            '1_3'                 => '₹1 Lakh – ₹3 Lakhs',
            '₹1l – ₹3l'           => '₹1 Lakh – ₹3 Lakhs',
            '₹1l - ₹3l'           => '₹1 Lakh – ₹3 Lakhs',
            '₹1 lakh – ₹3 lakhs'  => '₹1 Lakh – ₹3 Lakhs',
            '₹1 lakh - ₹3 lakhs'  => '₹1 Lakh – ₹3 Lakhs',

            'budget_3_5'          => '₹3 Lakhs – ₹5 Lakhs',
            '3_5'                 => '₹3 Lakhs – ₹5 Lakhs',
            '₹3l – ₹5l'           => '₹3 Lakhs – ₹5 Lakhs',
            '₹3l - ₹5l'           => '₹3 Lakhs – ₹5 Lakhs',
            '₹3 lakhs – ₹5 lakhs' => '₹3 Lakhs – ₹5 Lakhs',
            '₹3 lakhs - ₹5 lakhs' => '₹3 Lakhs – ₹5 Lakhs',

            'budget_5_10'         => '₹5 Lakhs – ₹10 Lakhs',
            '5_10'                => '₹5 Lakhs – ₹10 Lakhs',
            '₹5l – ₹10l'          => '₹5 Lakhs – ₹10 Lakhs',
            '₹5l - ₹10l'          => '₹5 Lakhs – ₹10 Lakhs',
            '₹5 lakhs – ₹10 lakhs'=> '₹5 Lakhs – ₹10 Lakhs',
            '₹5 lakhs - ₹10 lakhs'=> '₹5 Lakhs – ₹10 Lakhs',

            'budget_10_25'        => '₹10 Lakhs – ₹25 Lakhs',
            '10_25'               => '₹10 Lakhs – ₹25 Lakhs',
            '₹10l – ₹25l'         => '₹10 Lakhs – ₹25 Lakhs',
            '₹10l - ₹25l'         => '₹10 Lakhs – ₹25 Lakhs',
            '₹10 lakhs – ₹25 lakhs'=> '₹10 Lakhs – ₹25 Lakhs',
            '₹10 lakhs - ₹25 lakhs'=> '₹10 Lakhs – ₹25 Lakhs',

            'budget_25_50'        => '₹25 Lakhs – ₹50 Lakhs',
            '25_50'               => '₹25 Lakhs – ₹50 Lakhs',
            '₹25l – ₹50l'         => '₹25 Lakhs – ₹50 Lakhs',
            '₹25l - ₹50l'         => '₹25 Lakhs – ₹50 Lakhs',
            '₹25 lakhs – ₹50 lakhs'=> '₹25 Lakhs – ₹50 Lakhs',
            '₹25 lakhs - ₹50 lakhs'=> '₹25 Lakhs – ₹50 Lakhs',

            'budget_50_100'       => '₹50 Lakhs – ₹1 Crore',
            '50_100'              => '₹50 Lakhs – ₹1 Crore',
            '₹50l – ₹1cr'         => '₹50 Lakhs – ₹1 Crore',
            '₹50l - ₹1cr'         => '₹50 Lakhs – ₹1 Crore',
            '₹50 lakhs – ₹1 crore'=> '₹50 Lakhs – ₹1 Crore',
            '₹50 lakhs - ₹1 crore'=> '₹50 Lakhs – ₹1 Crore',

            'budget_100_plus'     => '₹1 Crore+',
            '100_plus'            => '₹1 Crore+',
            '₹1cr+'               => '₹1 Crore+',
            '₹1 crore+'           => '₹1 Crore+',
            '₹1 crore+ (bespoke unlimited)' => '₹1 Crore+'
        ];

        return $map[$lower] ?? ($map[$raw] ?? $raw);
    }
}

// Helper function to format and standardize customer-facing package/material tier labels
if (!function_exists('formatPackageTierDisplay')) {
    function formatPackageTierDisplay($rawTier) {
        if (empty($rawTier)) {
            return 'Essential Economy';
        }
        $raw = trim((string)$rawTier);
        $lower = strtolower($raw);
        $map = [
            '1.00'              => 'Essential Economy',
            '1.0'               => 'Essential Economy',
            '1'                 => 'Essential Economy',
            'basic'             => 'Essential Economy',
            'standard'          => 'Essential Economy',
            'standard luxury'   => 'Essential Economy',
            'economy'           => 'Essential Economy',
            'essential'         => 'Essential Economy',
            'essential economy' => 'Essential Economy',
            '1.35'              => 'Signature Premium',
            'premium'           => 'Signature Premium',
            'signature'         => 'Signature Premium',
            'signature premium' => 'Signature Premium',
            '1.75'              => 'Ultra Palatial',
            'luxury'            => 'Ultra Palatial',
            'ultra'             => 'Ultra Palatial',
            'palatial'          => 'Ultra Palatial',
            'ultra palatial'    => 'Ultra Palatial'
        ];
        return $map[$lower] ?? ucwords(str_replace('_', ' ', $raw));
    }
}

// Helper function to resolve team member photo with automatic extension matching and cache-busting
if (!function_exists('getTeamMemberPhoto')) {
    function getTeamMemberPhoto($name, $definedPhoto = '', $prefix = '') {
        $baseDir = dirname(__DIR__); // Project root directory
        
        if (!empty($definedPhoto)) {
            if (file_exists($definedPhoto)) {
                $ver = @filemtime($definedPhoto);
                return $definedPhoto . ($ver ? '?v=' . $ver : '');
            }
            $cleanDefined = ltrim(str_replace('\\', '/', $definedPhoto), '/');
            $fullPath = $baseDir . '/' . $cleanDefined;
            if (file_exists($fullPath)) {
                $ver = @filemtime($fullPath);
                return $prefix . $cleanDefined . ($ver ? '?v=' . $ver : '');
            }
        }
        
        $slug = strtolower(explode(' ', trim($name))[0]);
        $teamDir = $baseDir . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'team';
        
        foreach (['jpeg', 'jpg', 'png', 'webp', 'jpge'] as $ext) {
            $diskPath = $teamDir . DIRECTORY_SEPARATOR . "{$slug}.{$ext}";
            if (file_exists($diskPath)) {
                $ver = @filemtime($diskPath);
                return $prefix . "uploads/team/{$slug}.{$ext}" . ($ver ? '?v=' . $ver : '');
            }
        }
        return '';
    }
}

// Helper function to resolve admin profile avatar URL with cache-busting and path-traversal guards
if (!function_exists('getAdminAvatarUrl')) {
    function getAdminAvatarUrl($imagePath = null, $prefix = '../') {
        global $conn;
        // If imagePath is null, check session or query DB for current logged-in admin
        if ($imagePath === null && isset($_SESSION['admin_id'])) {
            $imagePath = $_SESSION['admin_profile_image'] ?? null;
            if ($imagePath === null && isset($conn) && $conn instanceof mysqli) {
                $aid = (int)$_SESSION['admin_id'];
                $st = $conn->prepare("SELECT profile_image FROM admin_users WHERE id = ?");
                if ($st) {
                    $st->bind_param("i", $aid);
                    $st->execute();
                    $res = $st->get_result()->fetch_assoc();
                    $imagePath = $res['profile_image'] ?? '';
                    $_SESSION['admin_profile_image'] = $imagePath;
                }
            }
        }

        if (empty($imagePath) || !is_string($imagePath)) {
            return '';
        }

        $cleanRel = ltrim(str_replace('\\', '/', trim($imagePath)), '/');
        // Strictly prevent path traversal or stream wrappers
        if (strpos($cleanRel, '..') !== false || strpos($cleanRel, ':') !== false) {
            return '';
        }

        // If path only contains filename without subfolder (e.g. admin_5_xyz.jpg)
        if (strpos($cleanRel, 'uploads/') === false) {
            $cleanRel = 'uploads/profiles/' . $cleanRel;
        }

        $projectRoot = dirname(__DIR__);
        $diskPath = $projectRoot . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $cleanRel);

        if (file_exists($diskPath)) {
            $ver = @filemtime($diskPath);
            return $prefix . $cleanRel . ($ver ? '?v=' . $ver : '');
        }

        return '';
    }
}

// Helper function to get initials for fallback avatar (e.g. 'H' for Harsh)
if (!function_exists('getAdminInitials')) {
    function getAdminInitials($name = null) {
        $n = trim($name ?? ($_SESSION['admin_name'] ?? 'Admin'));
        if ($n === '') {
            return 'A';
        }
        if (function_exists('mb_substr')) {
            return strtoupper(mb_substr($n, 0, 1, 'UTF-8'));
        }
        return strtoupper(substr($n, 0, 1));
    }
}

// Quotation & Estimation Helpers
if (!function_exists('generateQuoteNumber')) {
    function generateQuoteNumber($conn) {
        $year = date('Y');
        $prefix = "CTI-QT-{$year}-";
        $sql = "SELECT id FROM quote_requests ORDER BY id DESC LIMIT 1";
        $res = $conn->query($sql);
        $nextId = 1;
        if ($res && $row = $res->fetch_assoc()) {
            $nextId = (int)$row['id'] + 1;
        }
        $chkStmt = $conn->prepare("SELECT id FROM quote_requests WHERE quote_number = ? LIMIT 1");
        for ($attempt = 0; $attempt < 10; $attempt++) {
            $candidate = $prefix . str_pad($nextId + $attempt, 4, '0', STR_PAD_LEFT);
            if ($chkStmt) {
                $chkStmt->bind_param("s", $candidate);
                $chkStmt->execute();
                if ($chkStmt->get_result()->num_rows === 0) {
                    return $candidate;
                }
            } else {
                return $candidate;
            }
        }
        return $prefix . strtoupper(bin2hex(random_bytes(3)));
    }
}

if (!function_exists('getQuoteStatusInfo')) {
    function getQuoteStatusInfo($status) {
        $status = strtolower(trim($status ?? 'new'));
        $map = [
            'new' => [
                'label' => 'New Request',
                'step' => 1,
                'color' => '#2563eb',
                'bg' => '#eff6ff',
                'border' => '#bfdbfe',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z"></path></svg>',
                'desc' => 'Quote request received and queued for review.'
            ],
            'under_review' => [
                'label' => 'Under Review',
                'step' => 2,
                'color' => '#4f46e5',
                'bg' => '#eef2ff',
                'border' => '#c7d2fe',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>',
                'desc' => 'Our lead architects are evaluating your project specifications.'
            ],
            'contacted' => [
                'label' => 'In Discussion',
                'step' => 3,
                'color' => '#0284c7',
                'bg' => '#f0f9ff',
                'border' => '#bae6fd',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path></svg>',
                'desc' => 'Our design team has reached out for initial project discussion.'
            ],
            'site_visit_scheduled' => [
                'label' => 'Site Visit Scheduled',
                'step' => 4,
                'color' => '#d97706',
                'bg' => '#fffbeb',
                'border' => '#fde68a',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>',
                'desc' => 'On-site measurement and survey appointment booked.'
            ],
            'estimation_prepared' => [
                'label' => 'Estimation Prepared',
                'step' => 5,
                'color' => '#7c3aed',
                'bg' => '#f5f3ff',
                'border' => '#ddd6fe',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21.3 15.3l-7.6-7.6a1 1 0 0 0-1.4 0l-7.6 7.6a1 1 0 0 0 0 1.4l7.6 7.6a1 1 0 0 0 1.4 0l7.6-7.6a1 1 0 0 0 0-1.4z"></path></svg>',
                'desc' => 'Itemized cost estimation and scope draft have been prepared.'
            ],
            'quote_sent' => [
                'label' => 'Quote Sent',
                'step' => 6,
                'color' => '#0d9488',
                'bg' => '#f0fdfa',
                'border' => '#99f6e4',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>',
                'desc' => 'Detailed quotation proposal has been shared for your review.'
            ],
            'approved' => [
                'label' => 'Approved by Client',
                'step' => 7,
                'color' => '#16a34a',
                'bg' => '#f0fdf4',
                'border' => '#bbf7d0',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>',
                'desc' => 'Quotation accepted and approved for execution planning.'
            ],
            'in_progress' => [
                'label' => 'In Execution',
                'step' => 8,
                'color' => '#059669',
                'bg' => '#ecfdf5',
                'border' => '#a7f3d0',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"></path></svg>',
                'desc' => 'Interior craftsmanship and on-site execution are actively underway.'
            ],
            'project_started' => [
                'label' => 'In Execution',
                'step' => 8,
                'color' => '#059669',
                'bg' => '#ecfdf5',
                'border' => '#a7f3d0',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"></path></svg>',
                'desc' => 'Interior craftsmanship and on-site execution are actively underway.'
            ],
            'completed' => [
                'label' => 'Completed',
                'step' => 9,
                'color' => '#15803d',
                'bg' => '#dcfce7',
                'border' => '#86efac',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="7"></circle><polyline points="8.21 13.89 7 23 12 20 17 23 15.79 13.88"></polyline></svg>',
                'desc' => 'Project has been successfully executed, inspected, and handed over.'
            ],
            'rejected' => [
                'label' => 'Closed / Rejected',
                'step' => 10,
                'color' => '#dc2626',
                'bg' => '#fef2f2',
                'border' => '#fecaca',
                'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="15" y1="9" x2="9" y2="15"></line><line x1="9" y1="9" x2="15" y2="15"></line></svg>',
                'desc' => 'Quote request was cancelled or declined.'
            ]
        ];
        return $map[$status] ?? [
            'label' => ucfirst(str_replace('_', ' ', $status)),
            'step' => 1,
            'color' => '#64748b',
            'bg' => '#f8fafc',
            'border' => '#e2e8f0',
            'icon' => '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>',
            'desc' => ''
        ];
    }
}

if (!function_exists('recordQuoteStatusHistory')) {
    function recordQuoteStatusHistory($conn, $quoteId, $prevStatus, $newStatus, $byType = 'admin', $byName = 'Admin', $comment = '') {
        $stmt = $conn->prepare("INSERT INTO quote_status_history (quote_id, previous_status, new_status, changed_by_type, changed_by_name, comment) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("isssss", $quoteId, $prevStatus, $newStatus, $byType, $byName, $comment);
        return $stmt->execute();
    }
}

if (!function_exists('getAllSiteContent')) {
    function getAllSiteContent() {
        global $conn;
        $content = [];
        $res = $conn->query("SELECT section_key, content FROM website_content");
        if ($res) {
            while ($row = $res->fetch_assoc()) {
                $content[$row['section_key']] = $row['content'];
            }
        }
        return $content;
    }
}

// ============================================================================
// Public Announcement & Promotion System Helpers (v2.2.0)
// ============================================================================
if (!function_exists('sanitizeCtaUrl')) {
    function sanitizeCtaUrl($url) {
        $url = trim((string)$url);
        if ($url === '') {
            return '';
        }
        // Strictly disallow dangerous pseudo-protocols
        if (preg_match('/^(javascript|data|vbscript):/i', $url)) {
            return '';
        }
        // Allow relative site links (e.g., 'consultation.php', 'contact.php?ref=promo')
        if (preg_match('/^[a-zA-Z0-9_\-\.\/\?\#\=\&\%]+$/', $url)) {
            return $url;
        }
        // Allow valid external https/http URLs
        if (filter_var($url, FILTER_VALIDATE_URL)) {
            $scheme = parse_url($url, PHP_URL_SCHEME);
            if (in_array(strtolower((string)$scheme), ['http', 'https'], true)) {
                return $url;
            }
        }
        return '';
    }
}

if (!function_exists('recordAnonymousAnnouncementView')) {
    function recordAnonymousAnnouncementView($conn, $announcementId) {
        $announcementId = (int)$announcementId;
        if ($announcementId <= 0 || !($conn instanceof mysqli)) {
            return false;
        }

        // 1. Increment total anonymous views
        $conn->query("UPDATE announcements SET views_count = views_count + 1 WHERE id = {$announcementId}");

        // 2. Approximate unique visitor telemetry via SHA-256 hash (Zero PII stored)
        $ip = $_SERVER['REMOTE_ADDR'] ?? '127.0.0.1';
        $ua = $_SERVER['HTTP_USER_AGENT'] ?? 'Mozilla/5.0';
        $visitorHash = hash('sha256', 'cti_anon_' . $ip . '_' . $ua);

        $stmt = $conn->prepare("INSERT IGNORE INTO announcement_views (announcement_id, visitor_hash) VALUES (?, ?)");
        if ($stmt) {
            $stmt->bind_param("is", $announcementId, $visitorHash);
            $stmt->execute();
            if ($stmt->affected_rows > 0) {
                $conn->query("UPDATE announcements SET unique_views_count = unique_views_count + 1 WHERE id = {$announcementId}");
            }
            $stmt->close();
        }
        return true;
    }
}

if (!function_exists('getActiveAnnouncements')) {
    function getActiveAnnouncements($conn, $limit = 10, $type = null) {
        if (!($conn instanceof mysqli)) {
            return [];
        }
        $limit = max(1, min(50, (int)$limit));
        $now = date('Y-m-d H:i:s');
        
        $sql = "SELECT * FROM announcements 
                WHERE status = 'published' 
                  AND deleted_at IS NULL 
                  AND (start_at IS NULL OR start_at <= ?) 
                  AND (expires_at IS NULL OR expires_at >= ?)";
        
        if (!empty($type) && in_array($type, ['promotion', 'announcement', 'update', 'notice', 'system'], true)) {
            $sql .= " AND type = ?";
            $sql .= " ORDER BY FIELD(priority, 'urgent', 'important', 'normal') ASC, id DESC LIMIT ?";
            $stmt = $conn->prepare($sql);
            $stmt->bind_param("sssi", $now, $now, $type, $limit);
        } else {
            $sql .= " ORDER BY FIELD(priority, 'urgent', 'important', 'normal') ASC, id DESC LIMIT ?";
            $stmt = $conn->prepare($sql);
            $stmt->bind_param("ssi", $now, $now, $limit);
        }
        
        $results = [];
        if ($stmt && $stmt->execute()) {
            $res = $stmt->get_result();
            while ($row = $res->fetch_assoc()) {
                $results[] = $row;
            }
            $stmt->close();
        }
        return $results;
    }
}

if (!function_exists('getAnnouncementBarItem')) {
    function getAnnouncementBarItem($conn) {
        $items = getActiveAnnouncements($conn, 1);
        return !empty($items) ? $items[0] : null;
    }
}

// Require authoritative quote engine & calculation library
require_once __DIR__ . '/quote_engine.php';

// Require secure file upload helper
require_once __DIR__ . '/upload_helper.php';

// ============================================================================
// Unified UI Line Icon & Display Helpers (Non-DB Render Layer)
// ============================================================================
if (!function_exists('stripLeadingEmojis')) {
    function stripLeadingEmojis($text) {
        $text = (string)$text;
        $cleaned = preg_replace('/^[\s\x{1F300}-\x{1FAFF}\x{2600}-\x{27BF}\x{FE00}-\x{FE0F}\x{200D}]+/u', '', $text);
        return trim($cleaned !== '' ? $cleaned : $text);
    }
}

if (!function_exists('getUiLineIcon')) {
    function getUiLineIcon($name, $size = 18) {
        $s = max(12, min(48, (int)$size));
        $base = 'width="' . $s . '" height="' . $s . '" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"';
        switch ($name) {
            case 'home':
                return "<svg {$base}><path d=\"M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z\"></path><polyline points=\"9 22 9 12 15 12 15 22\"></polyline></svg>";
            case 'office':
            case 'building':
                return "<svg {$base}><rect x=\"4\" y=\"2\" width=\"16\" height=\"20\" rx=\"2\"></rect><line x1=\"9\" y1=\"6\" x2=\"9\" y2=\"6.01\"></line><line x1=\"15\" y1=\"6\" x2=\"15\" y2=\"6.01\"></line><line x1=\"9\" y1=\"10\" x2=\"9\" y2=\"10.01\"></line><line x1=\"15\" y1=\"10\" x2=\"15\" y2=\"10.01\"></line><line x1=\"9\" y1=\"14\" x2=\"9\" y2=\"14.01\"></line><line x1=\"15\" y1=\"14\" x2=\"15\" y2=\"14.01\"></line><path d=\"M9 22v-4h6v4\"></path></svg>";
            case 'kitchen':
                return "<svg {$base}><rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"></rect><line x1=\"3\" y1=\"12\" x2=\"21\" y2=\"12\"></line><line x1=\"12\" y1=\"12\" x2=\"12\" y2=\"21\"></line><circle cx=\"7.5\" cy=\"7.5\" r=\"1\"></circle><circle cx=\"16.5\" cy=\"7.5\" r=\"1\"></circle></svg>";
            case 'bedroom':
                return "<svg {$base}><path d=\"M2 4v16\"></path><path d=\"M2 8h18a2 2 0 0 1 2 2v10\"></path><path d=\"M2 17h20\"></path><path d=\"M6 8v9\"></path></svg>";
            case 'living':
                return "<svg {$base}><path d=\"M4 11V6a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v5\"></path><path d=\"M2 11h20v6a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2v-6z\"></path><line x1=\"6\" y1=\"19\" x2=\"6\" y2=\"21\"></line><line x1=\"18\" y1=\"19\" x2=\"18\" y2=\"21\"></line></svg>";
            case 'retail':
                return "<svg {$base}><path d=\"M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z\"></path><line x1=\"3\" y1=\"6\" x2=\"21\" y2=\"6\"></line><path d=\"M16 10a4 4 0 0 1-8 0\"></path></svg>";
            case 'ruler':
                return "<svg {$base}><path d=\"M21.3 15.3l-7.6-7.6a1 1 0 0 0-1.4 0l-7.6 7.6a1 1 0 0 0 0 1.4l7.6 7.6a1 1 0 0 0 1.4 0l7.6-7.6a1 1 0 0 0 0-1.4z\"></path><line x1=\"14.5\" y1=\"10.5\" x2=\"16.5\" y2=\"8.5\"></line><line x1=\"11.5\" y1=\"13.5\" x2=\"13.5\" y2=\"11.5\"></line><line x1=\"8.5\" y1=\"16.5\" x2=\"10.5\" y2=\"14.5\"></line></svg>";
            case 'bulb':
            case 'info':
                return "<svg {$base}><path d=\"M9 18h6\"></path><path d=\"M10 22h4\"></path><path d=\"M15.09 14c.18-.98.65-1.74 1.41-2.5A4.65 4.65 0 0 0 18 8 6 6 0 0 0 6 8c0 1 .23 2.23 1.5 3.5A4.61 4.61 0 0 1 8.91 14\"></path></svg>";
            case 'star':
                return "<svg {$base}><polygon points=\"12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2\"></polygon></svg>";
            case 'tag':
            case 'promotion':
                return "<svg {$base}><path d=\"M20.59 13.41l-7.17 7.17a2 2 0 0 1-2.83 0L2 12V2h10l8.59 8.59a2 2 0 0 1 0 2.82z\"></path><line x1=\"7\" y1=\"7\" x2=\"7.01\" y2=\"7\"></line></svg>";
            case 'megaphone':
            case 'update':
                return '<svg ' . $base . '><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path><path d="M13.73 21a2 2 0 0 1-3.46 0"></path></svg>';
            case 'design':
            case 'layers':
            default:
                return "<svg {$base}><polygon points=\"12 2 2 7 12 12 22 7 12 2\"></polygon><polyline points=\"2 17 12 22 22 17\"></polyline><polyline points=\"2 12 12 17 22 12\"></polyline></svg>";
        }
    }
}

if (!function_exists('getServiceLineIcon')) {
    function getServiceLineIcon($category, $slug = '', $size = 22) {
        $haystack = strtolower((string)$category . ' ' . (string)$slug);
        if (strpos($haystack, 'kitchen') !== false) return getUiLineIcon('kitchen', $size);
        if (strpos($haystack, 'bedroom') !== false || strpos($haystack, 'kids') !== false) return getUiLineIcon('bedroom', $size);
        if (strpos($haystack, 'living') !== false) return getUiLineIcon('living', $size);
        if (strpos($haystack, 'retail') !== false || strpos($haystack, 'boutique') !== false || strpos($haystack, 'showroom') !== false || strpos($haystack, 'jewellery') !== false) return getUiLineIcon('retail', $size);
        if (strpos($haystack, 'office') !== false || strpos($haystack, 'workspace') !== false || strpos($haystack, 'conference') !== false || strpos($haystack, 'reception') !== false) return getUiLineIcon('office', $size);
        if (strpos($haystack, '3d') !== false || strpos($haystack, 'visual') !== false || strpos($haystack, 'optimization') !== false) return getUiLineIcon('layers', $size);
        if (strpos($haystack, 'home') !== false || strpos($haystack, 'villa') !== false || strpos($haystack, 'apartment') !== false || strpos($haystack, 'residential') !== false) return getUiLineIcon('home', $size);
        return getUiLineIcon('layers', $size);
    }
}
?>
