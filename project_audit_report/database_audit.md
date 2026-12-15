# Database Usage Audit — `creative_touch_interiors`

- **Connection Status:** OFFLINE during this scan (static PHP/schema reference analysis used)
- **Total Tables Identified:** 19

## Tables & PHP References

| Table | Live Rows | Columns | Referenced By PHP Files | Status |
| :--- | :--- | :--- | :--- | :--- |
| `admin_users` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, admin/includes/header.php, admin/login.php | IN USE |
| `announcements` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, admin/announcement_preview.php, admin/announcements.php | IN USE |
| `announcement_views` | N/A (DB offline) | Verified in PHP | includes/config.php, includes/system_repair.php | IN USE |
| `blogs` | N/A (DB offline) | Verified in PHP | admin/blog.php, admin/dashboard.php, blog.php, includes/system_repair.php, includes/upload_helper.php | IN USE |
| `consultations` | N/A (DB offline) | Verified in PHP | README.md, WHATS_NEW.md, admin/consultations.php, admin/dashboard.php, admin/includes/sidebar.php | IN USE |
| `contact_inquiries` | N/A (DB offline) | Verified in PHP | README.md, WHATS_NEW.md, admin/contact_inquiries.php, admin/dashboard.php, admin/includes/header.php | IN USE |
| `gallery_images` | N/A (DB offline) | Verified in PHP | README.md, admin/gallery.php, gallery.php | IN USE |
| `leads` | N/A (DB offline) | Verified in PHP | README.md, WHATS_NEW.md, admin/dashboard.php, admin/includes/header.php, admin/includes/sidebar.php | IN USE (Legacy — overlaps `quote_requests`) |
| `password_resets` | N/A (DB offline) | Verified in PHP | README.md, forgot_password.php, includes/system_repair.php, reset_password.php | IN USE |
| `projects` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, about.php, admin/announcement_preview.php | IN USE |
| `quote_requests` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, about.php, admin/dashboard.php, admin/includes/sidebar.php | IN USE |
| `quote_rooms` | N/A (DB offline) | Verified in PHP | README.md, admin/quote_details.php, consultation.php, includes/quote_db_setup.php, quote_details.php | IN USE |
| `quote_services` | N/A (DB offline) | Verified in PHP | README.md, admin/quote_details.php, admin/quotes.php, consultation.php, includes/quote_db_setup.php | IN USE |
| `quote_status_history` | N/A (DB offline) | Verified in PHP | README.md, admin/quote_details.php, includes/config.php, includes/quote_db_setup.php, includes/quote_engine.php | IN USE |
| `services` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, admin/announcement_preview.php, admin/announcements.php | IN USE |
| `team_members` | N/A (DB offline) | Verified in PHP | README.md, about.php, admin/team.php, includes/system_repair.php | IN USE |
| `testimonials` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, admin/includes/sidebar.php, admin/testimonials.php | IN USE |
| `users` | N/A (DB offline) | Verified in PHP | CHANGELOG.md, README.md, WHATS_NEW.md, about.php, admin/dashboard.php | IN USE |
| `website_content` | N/A (DB offline) | Verified in PHP | README.md, admin/settings.php, includes/config.php | IN USE |

## Foreign Key Constraints Verified

No foreign keys detected or DB offline.
