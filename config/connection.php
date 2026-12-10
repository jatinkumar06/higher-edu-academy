<?php
// $conn = mysqli_connect(
//     "localhost",
//     "u869521967_education",
//     "Education@2027",
//     "u869521967_education"
// );

$conn = mysqli_connect(
    "localhost",
    "root",
    "",
    "education"
);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
?>