<?php
session_start();
ob_start(); // Prevent header already sent error

include "../config/connection.php";
?>
<!doctype html>
<html lang="en">

<head>

    <meta charset="utf-8" />
    <title>Login | Higher Education Academy - Admin & Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta content="Admin & Dashboard" name="description" />
    <meta content="Themesbrand" name="author" />
    <!-- App favicon -->
    <link rel="shortcut icon" href="../t9logo.png">

    <!-- Bootstrap Css -->
    <link href="assets/css/bootstrap.min.css" id="bootstrap-style" rel="stylesheet" type="text/css" />
    <!-- Icons Css -->
    <link href="assets/css/icons.min.css" rel="stylesheet" type="text/css" />
    <!-- App Css-->
    <link href="assets/css/app.min.css" id="app-style" rel="stylesheet" type="text/css" />

</head>

<body class="auth-body-bg">

    <div class="container-fluid">
        <!-- Log In page -->
        <div class="row">
            <div class="col-lg-3 pe-0">
                <div class="card mb-0 shadow-none">
                    <div class="card-body">

                        <h3 class="text-center m-0">
                            <a href="index.html" class="logo logo-admin"><img src="../images/logo.jpeg"
                                    alt="logo" class="my-3" style="max-height: 80px;"></a>
                        </h3>

                        <div class="px-2 mt-2">
                            <h4 class="font-size-18 mb-2 text-center">Welcome Back !</h4>
                            <!-- <p class="text-muted text-center">Sign in to continue to Amezia.</p> -->

                            <form class="form-horizontal my-4" action="" method="post">

                                <div class="mb-3">
                                    <label class="form-label" for="username">Username</label>
                                    <div class="input-group">

                                        <span class="input-group-text" id="basic-addon1"><i
                                                class="far fa-user"></i></span>

                                        <input type="text" class="form-control" id="username" name="username"
                                            placeholder="Enter username" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label" for="userpassword">Password</label>
                                    <div class="input-group">
                                        <span class="input-group-text" id="basic-addon2"><i
                                                class="fa fa-key"></i></span>
                                        <input type="password" class="form-control" id="userpassword" name="password"
                                            placeholder="Enter password" required>
                                    </div>
                                </div>

                                <div class="mb-3 row mt-4">
                                    <div class="col-sm-6">
                                        <div class="form-check">
                                            <input type="checkbox" class="form-check-input" id="customControlInline" required>
                                            <label class="form-check-label" for="customControlInline">Remember
                                                me</label>
                                        </div>
                                    </div>
                                    <!-- end col -->
                                    <div class="col-sm-6 text-end">
                                        <a href="#" data-bs-toggle="modal" data-bs-target="#forgotPasswordModal" class="text-muted font-size-13"><i
                                                class="mdi mdi-lock"></i> Forgot your password?</a>
                                    </div>
                                    <!-- end col -->
                                </div>
                                <!-- end row -->

                                <div class="mb-3 mb-0 row">
                                    <div class="col-12 mt-2">
                                        <button class="btn btn-primary w-100 waves-effect waves-light " type="submit" name="save">Login</button>
                                    </div>
                                    <!-- end col -->
                                </div>
                                <!-- end row -->
                            </form>
                            <!-- end form -->
                        </div>
                        <div class="m-2 text-center bg-light p-4 text-primary">
                            <!-- <h4 class="">Don't have an account ? </h4> -->
                            <!-- <p class="font-size-13">Join <span>Amezia</span> Now</p> -->
                            <!-- <a href="register.php" class="btn btn-primary waves-effect waves-light">
                                Register</a> -->
                            <a href="../index.php" class="btn btn-primary waves-effect waves-light">
                                Back to Home</a>
                        </div>
                        <div class="mt-4 text-center">
                            <!-- <p class="mb-0">©
                                <script>document.write(new Date().getFullYear())</script> P.S.D.C. Crafted with <i
                                    class="mdi mdi-heart text-danger"></i>
                                by Cloudedge.
                            </p> -->
                        </div>
                    </div>
                </div>
            </div>
            <!-- end col -->

            <div class="col-lg-9 p-0 vh-100  d-flex justify-content-center">
                <div class="accountbg d-flex align-items-center">
                    <div class="account-title text-center text-white">
                        <h4 class="mt-3 text-white">Welcome To <span class="text-warning">Higher Education Academy</span> </h4>
                        <h1 class="text-white">Let's Get Started</h1>
                        <p class="mt-3 font-size-14">"Authorized personnel only. Please sign in."</p>
                        <div class="border w-25 mx-auto border-warning"></div>
                    </div>
                </div>
            </div>
            <!-- end col -->
        </div>
        <!-- End Log In page -->
    </div>

    <!-- Forgot Password Modal -->
    <div class="modal fade" id="forgotPasswordModal" tabindex="-1" aria-labelledby="forgotPasswordModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="" method="post">
                    <div class="modal-header">
                        <h5 class="modal-title" id="forgotPasswordModalLabel">Forgot Password</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Enter your Admin Email Address</label>
                            <input type="email" class="form-control" name="reset_email" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" name="send_otp" class="btn btn-primary">Send OTP</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Verify OTP Modal -->
    <div class="modal fade" id="verifyOtpModal" tabindex="-1" aria-labelledby="verifyOtpModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="" method="post">
                    <div class="modal-header">
                        <h5 class="modal-title" id="verifyOtpModalLabel">Verify OTP</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Enter OTP sent to your email</label>
                            <input type="text" class="form-control" name="entered_otp" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" name="verify_otp" class="btn btn-primary">Verify OTP</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Reset Password Modal -->
    <div class="modal fade" id="resetPasswordModal" tabindex="-1" aria-labelledby="resetPasswordModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="" method="post">
                    <div class="modal-header">
                        <h5 class="modal-title" id="resetPasswordModalLabel">Set New Password</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" class="form-control" name="new_password" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" name="reset_password" class="btn btn-primary">Update Password</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- JAVASCRIPT -->
    <script src="assets/libs/jquery/jquery.min.js"></script>
    <script src="assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="assets/libs/metismenu/metisMenu.min.js"></script>
    <script src="assets/libs/simplebar/simplebar.min.js"></script>
    <script src="assets/libs/node-waves/waves.min.js"></script>

    <script src="assets/js/app.js"></script>

</body>


<!-- Mirrored from themesbrand.com/amezia/layouts/admin/auth-login.html by HTTrack Website Copier/3.x [XR&CO'2014], Sat, 22 Feb 2025 06:56:17 GMT -->

</html>
<?php
if (isset($_POST['save'])) {
    $username = $_POST['username'];
    $password = $_POST['password'];

    $stmt = mysqli_prepare($conn, "SELECT * FROM adminregisteer WHERE email = ? OR user_name = ?");
    mysqli_stmt_bind_param($stmt, "ss", $username, $username);
    mysqli_stmt_execute($stmt);

    $result = mysqli_stmt_get_result($stmt);

    if ($data = mysqli_fetch_assoc($result)) {
        if (password_verify($password, $data['password'])) {
            $_SESSION['user_id'] = $data['id'];

            header("Location: index.php");
            exit;
        } else {
            echo "<script>alert('Invalid password');</script>";
        }
    } else {
        echo "<script>alert('User not found');</script>";
    }
}

// Forgot Password - Send OTP
if (isset($_POST['send_otp'])) {
    $email = $_POST['reset_email'];
    $stmt = mysqli_prepare($conn, "SELECT * FROM adminregisteer WHERE email = ?");
    mysqli_stmt_bind_param($stmt, "s", $email);
    mysqli_stmt_execute($stmt);
    $res = mysqli_stmt_get_result($stmt);
    if (mysqli_fetch_assoc($res)) {
        $otp = rand(100000, 999999);
        $_SESSION['reset_otp'] = $otp;
        $_SESSION['reset_email'] = $email;
        
        $subject = "Admin Password Reset OTP";
        $message = "Your OTP for password reset is: " . $otp;
        $headers = "From: jatinkanha1@gmail.com";
        
        mail($email, $subject, $message, $headers);
        
        echo "<script>
            $(document).ready(function() {
                var verifyModal = new bootstrap.Modal(document.getElementById('verifyOtpModal'));
                verifyModal.show();
            });
        </script>";
    } else {
        echo "<script>alert('Email not found in our records.');</script>";
    }
}

// Forgot Password - Verify OTP
if (isset($_POST['verify_otp'])) {
    $entered_otp = $_POST['entered_otp'];
    if (isset($_SESSION['reset_otp']) && $entered_otp == $_SESSION['reset_otp']) {
        echo "<script>
            $(document).ready(function() {
                var resetModal = new bootstrap.Modal(document.getElementById('resetPasswordModal'));
                resetModal.show();
            });
        </script>";
    } else {
        echo "<script>alert('Invalid OTP. Please try again.');</script>";
    }
}

// Forgot Password - Set New Password
if (isset($_POST['reset_password'])) {
    if (isset($_SESSION['reset_email'])) {
        $new_password = password_hash($_POST['new_password'], PASSWORD_DEFAULT);
        $email = $_SESSION['reset_email'];
        
        $stmt = mysqli_prepare($conn, "UPDATE adminregisteer SET password = ? WHERE email = ?");
        mysqli_stmt_bind_param($stmt, "ss", $new_password, $email);
        mysqli_stmt_execute($stmt);
        
        unset($_SESSION['reset_otp']);
        unset($_SESSION['reset_email']);
        
        echo "<script>alert('Password reset successfully! You can now login.'); window.location.href='login.php';</script>";
    }
}

ob_end_flush();
?>