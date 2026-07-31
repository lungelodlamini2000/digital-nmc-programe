<?php
require_once 'config.php';
require_once 'session.php';

// Redirect if already logged in
if (isLoggedIn()) {
    if (isAdmin()) {
        header('Location: admin/dashboard.php');
    } elseif (isDealer()) {
        header('Location: dealer/dashboard.php');
    } elseif (isFarmer()) {
        header('Location: farmer/dashboard.php');
    }
    exit();
}

$error = '';

if (isset($_SERVER['REQUEST_METHOD']) && $_SERVER['REQUEST_METHOD'] == 'POST') {
    $conn = getConnection();
    $identifier = mysqli_real_escape_string($conn, $_POST['identifier']);
    $password = $_POST['password'];
    
    // Try to authenticate as admin first
    $stmt = $conn->prepare("SELECT id, username, full_name, password FROM admins WHERE username = ?");
    $stmt->bind_param("s", $identifier);
    $stmt->execute();
    $result = $stmt->get_result();
    
    if ($row = $result->fetch_assoc()) {
        if (password_verify($password, $row['password']) || $password == $row['password']) {
            $_SESSION['user_id'] = $row['id'];
            $_SESSION['name'] = $row['full_name'];
            $_SESSION['role'] = 'admin';
            header('Location: admin/dashboard.php');
            exit();
        }
    }
    
    // Try to authenticate as dealer
    $stmt = $conn->prepare("SELECT id, dealer_name, license_number, password FROM agro_dealers WHERE license_number = ? AND status = 'active'");
    $stmt->bind_param("s", $identifier);
    $stmt->execute();
    $result = $stmt->get_result();
    
    if ($row = $result->fetch_assoc()) {
        if (password_verify($password, $row['password'])) {
            $_SESSION['user_id'] = $row['id'];
            $_SESSION['name'] = $row['dealer_name'];
            $_SESSION['role'] = 'dealer';
            $_SESSION['license_number'] = $row['license_number'];
            header('Location: dealer/dashboard.php');
            exit();
        } else {
            $error = "Invalid password!";
        }
    }
    
    // Try to authenticate as farmer
    $stmt = $conn->prepare("SELECT id, name, password FROM farmers WHERE national_id = ?");
    $stmt->bind_param("s", $identifier);
    $stmt->execute();
    $result = $stmt->get_result();
    
    if ($row = $result->fetch_assoc()) {
        if (password_verify($password, $row['password'])) {
            $_SESSION['user_id'] = $row['id'];
            $_SESSION['name'] = $row['name'];
            $_SESSION['role'] = 'farmer';
            header('Location: farmer/dashboard.php');
            exit();
        } else {
            $error = "Invalid password!";
        }
    }
    
    if (empty($error)) {
        $error = "Invalid credentials! Please check your ID/Username/License and password.";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - NMC Subsidy System</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <style>
        .unified-login {
            max-width: 450px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-header h2 {
            color: var(--primary-medium, #2e5a36);
            margin-bottom: 10px;
        }
        .login-header p {
            color: #666;
            font-size: 14px;
        }
                .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        .form-group input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e9ecef;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s ease;
        }
        .form-group input:focus {
            outline: none;
            border-color: var(--primary-medium, #2e5a36);
        }
        .form-group input::placeholder {
            color: #999;
        }
        .btn-primary {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, var(--primary-medium, #2e5a36), var(--primary-dark, #1b3022));
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(27, 48, 34, 0.2);
        }
        .register-link {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
        }
        .register-link a {
            color: var(--primary-medium, #2e5a36);
            text-decoration: none;
            font-weight: 500;
        }
        .register-link a:hover {
            text-decoration: underline;
        }
        .alert {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 20px;
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .login-logo {
            max-width: 120px;
            height: auto;
            margin-bottom: 15px;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .role-hint {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }
    </style>
</head>
<body class="login-background">
    <div class="container">
        <div class="unified-login">
            <div class="login-header">
                <img src="assets/images/nmc-logo.jpg" alt="NMC Logo" class="login-logo">
                <p>National Maize Corporation Programme Login</p>
            </div>
            
            <?php if ($error): ?>
                <div class="alert"><?php echo $error; ?></div>
            <?php endif; ?>
            
            <form method="POST" id="loginForm">
                <div class="form-group">
                    <label for="identifier">User login</label>
                    <input type="text" name="identifier" id="identifier" required 
                           placeholder="Enter National ID, License Number, or Username">
                    <div class="role-hint">
                        <small class="text-muted">
                        </small>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" name="password" id="password" required placeholder="Enter your password">
                </div>
                
                <button type="submit" class="btn-primary">
                    <i class="bi bi-box-arrow-in-right me-2"></i>Login
                </button>
            </form>
            
            <div class="register-link">
                <p>New farmer? <a href="farmer/register.php">Register here</a></p>
            </div>
        </div>
    </div>

    <script>
        // Auto-detect user type based on input
        const identifierField = document.getElementById('identifier');
        
        identifierField.addEventListener('input', function() {
            const value = this.value.trim();
            
            // Auto-detect based on input pattern
            if (value.match(/^DL[0-9]{5,}$/)) {
                // License number detected
                this.placeholder = 'e.g., DL12345';
            } else if (value.match(/^[0-9]{13,15}$/)) {
                // National ID detected
                this.placeholder = 'e.g., 85041561001785';
            } else if (value.match(/^[a-zA-Z]/)) {
                // Username detected
                this.placeholder = 'e.g., admin';
            }
        });
        
        // Form validation
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const identifier = identifierField.value.trim();
            
            if (identifier.length < 3) {
                e.preventDefault();
                alert('Please enter a valid identifier (National ID, License Number, or Username)');
                return false;
            }
        });
    </script>
</body>
</html>
