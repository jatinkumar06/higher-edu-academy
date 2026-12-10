<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<footer id="footer" class="footer position-relative light-background">


  <div class="container footer-top">
    <div class="row gy-4">
      <div class="col-lg-5 col-md-6 footer-about">
        <a href="index.php" class="logo d-flex align-items-center">
          <!-- <span class="sitename">Mentor</span> -->
          <img src="images/logo.jpeg" alt="" style="height:80px !important;">
          <h3 style="text-transform: uppercase; font-weight:800;">Higher Education Academy</h3>
        </a>
        <div class="footer-contact pt-3">
          <p style="color: black; font-weight: bold; font-size: 18px;">
            1612, LANE 5, NEAR BP COLLEGE, JAYDEV VIHAR
          </p>

          <p style="color: black; font-weight: bold; font-size: 18px;">
            BHUBANESWAR, ODISHA 751013
          </p>

          <p class="mt-3" style="font-weight: bold;">
            <i class="fa-solid fa-phone fa-lg" style="color: black;"></i>
            <a href="tel:+919861953662" style="color: black; text-decoration: none; font-size: 16px;">
              9861953662
            </a>
          </p>

          <p class="mt-3" style="font-weight: bold;">
            <i class="fa-solid fa-envelope fa-lg" style="color: black;"></i>
            <a href="mailto:highereducationacademybbsr@gmail.com" style="color: black; text-decoration: none; font-size: 16px;">
              highereducationacademybbsr@gmail.com
            </a>
          </p>
        </div>
        <!-- <div class="social-links d-flex mt-4">
            <a href="#"><i class="bi bi-twitter-x"></i></a>
            <a href="#"><i class="bi bi-facebook"></i></a>
            <a href="#"><i class="bi bi-instagram"></i></a>
            <a href="#"><i class="bi bi-linkedin"></i></a>
          </div> -->
      </div>

      <div class="col-lg-2 col-md-3 footer-links">
        <h4 style="color: black;">Useful Links</h4>
        <ul>
          <li><a style="color: black;" href="index.php">Home</a></li>
          <li><a style="color: black;" href="about.php">About us</a></li>
          <li><a style="color: black;" href="gallery.php">Gallery</a></li>
          <li><a style="color: black;" href="contact.php">Contact</a></li>
          <!-- <li><a style="color: black;" href="#">Privacy policy</a></li> -->
          <li><a style="color: black;" href="admin/login.php">Admin</a></li>

        </ul>
      </div>

      <div class="col-lg-2 col-md-3 footer-links">
        <h4 style="color: black;">Our Courses</h4>
        <ul>
          <?php
          include_once __DIR__ . "/../config/connection.php";
          $footer_course_qry = mysqli_query($conn, "SELECT id, name FROM courses ORDER BY name ASC");
          if ($footer_course_qry && mysqli_num_rows($footer_course_qry) > 0) {
            while ($footer_course_row = mysqli_fetch_assoc($footer_course_qry)) {
              $fc_id = $footer_course_row['id'];
              $fc_name = htmlspecialchars($footer_course_row['name']);
              echo "<li><a style='color: black;' href='course-details.php?id={$fc_id}'>{$fc_name}</a></li>";
            }
          }
          ?>
          <li><a style="color: black;" href="others.php">Other Courses</a></li>
        </ul>
      </div>

      <div class="col-lg-3 col-md-12 footer-newsletter">
        <h4 style="color: black;">Social Media</h4>
        <div class="social-links d-flex mt-4">
          <a href="https://wa.me/919861953662?text=Hello%2C%20I%20would%20like%20to%20get%20more%20details%20about%20the%20admission%20process.">
            <i class="fa-brands fa-whatsapp fa-lg"></i>
          </a>
          <a href="https://youtube.com/@akchannelbyanandkumar?si=aJ3aWhz7LxKItjLp" target="_blank"><i class="bi bi-youtube"></i></a>
          <a href="https://www.instagram.com/anandlovea3?igsh=czFsdWQ3dThkMThn" target="_blank"><i class="bi bi-instagram"></i></a>
          <a href="https://www.facebook.com/share/1L8qx58aCk/" target="_blank"><i class="bi bi-facebook"></i></a>
          <a href="https://t.me/Anandjustme" target="_blank"><i class="fa-brands fa-telegram"></i></i></a>
          <a href="https://in.linkedin.com/in/anand-kumar-401289110" target="_blank"><i class="bi bi-linkedin"></i></a>
          <a href="https://x.com/ANANDKU00761371" target="_blank">
            <i class="fa-brands fa-x-twitter fa-lg"></i>
          </a>
        </div>
      </div>

    </div>
  </div>

  <div class="container copyright text-center mt-4">
    <p>© <span>Copyright</span> <strong class="px-1 sitename">2026</strong> <span>All Rights Reserved</span></p>
    <div class="credits">
      <!-- All the links in the footer should remain intact. -->
      <!-- You can delete the links only if you've purchased the pro version. -->
      <!-- Licensing information: https://bootstrapmade.com/license/ -->
      <!-- Purchase the pro version with working PHP/AJAX contact form: [buy-url] -->
      Designed by <a href="#">JTS</a>
    </div>
  </div>

</footer>

<!-- Scroll Top -->
<a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

<!-- Preloader -->
<div id="preloader"></div>

<!-- Vendor JS Files -->
<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="assets/vendor/php-email-form/validate.js"></script>
<script src="assets/vendor/aos/aos.js"></script>
<script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
<script src="assets/vendor/purecounter/purecounter_vanilla.js"></script>
<script src="assets/vendor/swiper/swiper-bundle.min.js"></script>

<!-- Main JS File -->
<script src="assets/js/main.js"></script>

</body>


<!-- Mirrored from themewagon.github.io/Mentor/index.html by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 21 Jan 2026 05:19:01 GMT -->

</html>