<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <header>
        <h1>Student Registration System</h1>
        <p>Register and manage student information</p>
    </header>

    <div class="nav">
        <a href="index.jsp" class="active">Registration</a>
        <a href="students.jsp">View Students</a>
    </div>

    <section class="form-card">
        <h2>Student Registration Form</h2>

        <form action="save.jsp" method="POST" id="studentForm">

            <div class="form-grid">

                <div class="form-group">
                    <label>Roll Number *</label>
                    <input type="text" name="roll_number"
                           placeholder="Enter roll number" required>
                </div>

                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="name"
                           placeholder="Enter full name" required>
                </div>

                <div class="form-group">
                    <label>Date of Birth *</label>
                    <input type="date" name="dob" required>
                </div>

                <div class="form-group">
                    <label>Gender *</label>
                    <select name="gender" required>
                        <option value="">Select Gender</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email"
                           placeholder="example@gmail.com" required>
                </div>

                <div class="form-group">
                    <label>Mobile Number *</label>
                    <input type="tel" name="mobile"
                           placeholder="10 digit mobile number"
                           pattern="[6-9][0-9]{9}"
                           maxlength="10" required>
                </div>

                <div class="form-group">
                    <label>Department *</label>
                    <select name="department" required>
                        <option value="">Select Department</option>
                        <option value="Computer Science">Computer Science</option>
                        <option value="Information Technology">Information Technology</option>
                        <option value="Mechanical Engineering">Mechanical Engineering</option>
                        <option value="Electrical Engineering">Electrical Engineering</option>
                        <option value="Civil Engineering">Civil Engineering</option>
                        <option value="Electronics">Electronics</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Semester *</label>
                    <select name="semester" required>
                        <option value="">Select Semester</option>
                        <option value="1">Semester 1</option>
                        <option value="2">Semester 2</option>
                        <option value="3">Semester 3</option>
                        <option value="4">Semester 4</option>
                        <option value="5">Semester 5</option>
                        <option value="6">Semester 6</option>
                        <option value="7">Semester 7</option>
                        <option value="8">Semester 8</option>
                    </select>
                </div>

                <div class="form-group full-width">
                    <label>Address *</label>
                    <textarea name="address" rows="4"
                              placeholder="Enter full address"
                              required></textarea>
                </div>

            </div>

            <div id="errorMessage" class="error-message"></div>

            <button type="submit" class="submit-btn">
                Register Student
            </button>

            <button type="reset" class="reset-btn">
                Reset Form
            </button>

        </form>
    </section>

    <footer>
        <p>Student Registration Management System</p>
    </footer>
</div>

<script>
document.getElementById("studentForm").addEventListener("submit", function(e) {
    const error = document.getElementById("errorMessage");
    const email = document.querySelector('[name="email"]').value.trim();
    const mobile = document.querySelector('[name="mobile"]').value.trim();
    const dob = document.querySelector('[name="dob"]').value;

    error.textContent = "";

    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        e.preventDefault();
        error.textContent = "Please enter a valid email address.";
        return;
    }

    if (!/^[6-9][0-9]{9}$/.test(mobile)) {
        e.preventDefault();
        error.textContent = "Enter a valid 10-digit Indian mobile number.";
        return;
    }

    if (dob && new Date(dob) > new Date()) {
        e.preventDefault();
        error.textContent = "Date of birth cannot be in the future.";
    }
});
</script>

</body>
</html>
