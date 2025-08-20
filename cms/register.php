<?php require_once('./config.php') ?>
<!DOCTYPE html>
<html lang="en">
<?php require_once('inc/header.php') ?>
<body class="">
<script>start_loader()</script>

<style>
html, body {
    width: 100%;
    height: 100%;
}
body {
    background-image: url('<?= validate_image($_settings->info('cover')) ?>');
    background-repeat: no-repeat;
    background-size: cover;
}
#logo-img {
    width: 15em;
    height: 15em;
    object-fit: scale-down;
    object-position: center center;
}
#cimg {
    width: 15vw;
    height: 20vh;
    object-fit: scale-down;
    object-position: center center;
}
.pass_type {
    cursor: pointer;
}
.required-label::after {
    content: " *";
    color: red;
}
</style>

<div class="d-flex align-items-center justify-content-center h-100">
  <!-- Logo Section -->
  <div class="d-flex h-100 justify-content-center align-items-center col-lg-5">
    <center><img src="<?= validate_image($_settings->info('logo')) ?>" alt="System Logo" class="img-thumbnail rounded-circle" id="logo-img"></center>
    <div class="clear-fix my-2"></div>
  </div>

  <!-- Form Section -->
  <div class="d-flex h-100 justify-content-center align-items-center col-lg-7 bg-gradient-light text-dark">
    <div class="card card-outline card-warning w-75">
      <div class="card-header text-center">
        <a href="./" class="text-decoration-none text-dark"><b>Create an Account</b></a>
      </div>
      <div class="card-body">
        <form id="register-frm" action="" method="post" enctype="multipart/form-data">
          <input type="hidden" name="id">

          <!-- Name Fields -->
          <div class="row">
            <div class="form-group col-md-6">
              <label for="firstname" class="required-label ml-1">First Name</label>
              <input type="text" name="firstname" id="firstname" placeholder="Enter First Name" autofocus class="form-control form-control-sm form-control-border" required>
            </div>

            <div class="form-group col-md-6">
              <label for="middlename" class="ml-1">Middle Name</label>
              <input type="text" name="middlename" id="middlename" placeholder="Enter Middle Name (optional)" class="form-control form-control-sm form-control-border">
            </div>

            <div class="form-group col-md-6">
              <label for="lastname" class="required-label ml-1">Last Name</label>
              <input type="text" name="lastname" id="lastname" placeholder="Enter Last Name" class="form-control form-control-sm form-control-border" required>
            </div>
          </div>

          <!-- Gender and Contact -->
          <div class="row">
            <div class="form-group col-md-6">
              <label for="gender" class="required-label ml-1">Gender</label>
              <select name="gender" id="gender" class="custom-select custom-select-sm form-control-border" required>
                <option value="" disabled selected>Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
              </select>
            </div>

            <div class="form-group col-md-6">
              <label for="contact" class="required-label ml-1">Contact #</label>
              <input type="text" name="contact" id="contact" placeholder="Enter Contact #" class="form-control form-control-sm form-control-border" required>
            </div>
          </div>

          <!-- Address -->
          <div class="row">
            <div class="form-group col-md-12">
              <label for="address" class="required-label ml-1">Address</label>
              <textarea name="address" id="address" rows="3" class="form-control form-control-sm rounded-0" placeholder="Block 6 Lot 23, Here Subd., There City, Anywhere, 2306" required></textarea>
            </div>
          </div>

          <hr>

          <!-- Email -->
          <div class="row">
            <div class="form-group col-md-12">
              <label for="email" class="required-label ml-1">Email</label>
              <input type="email" name="email" id="email" placeholder="jsmith@sample.com" class="form-control form-control-sm form-control-border" required>
            </div>
          </div>

          <!-- Password -->
          <div class="row">
            <div class="form-group col-md-6">
              <label for="password" class="required-label ml-1">Password</label>
              <div class="input-group">
                <input type="password" name="password" id="password" class="form-control form-control-sm form-control-border" required>
                <div class="input-group-append">
                  <span class="input-append-text text-sm"><i class="fa fa-eye-slash text-muted pass_type" data-type="password"></i></span>
                </div>
              </div>
            </div>

            <div class="form-group col-md-6">
              <label for="cpassword" class="required-label ml-1">Confirm Password</label>
              <div class="input-group">
                <input type="password" id="cpassword" class="form-control form-control-sm form-control-border" required>
                <div class="input-group-append">
                  <span class="input-append-text text-sm"><i class="fa fa-eye-slash text-muted pass_type" data-type="password"></i></span>
                </div>
              </div>
            </div>
          </div>

          <!-- Avatar Upload -->
          <div class="row">
            <div class="form-group col-md-6">
              <label for="img" class="control-label ml-1">Avatar</label>
              <div class="custom-file">
                <input type="file" class="custom-file-input rounded-0 form-control form-control-sm form-control-border" id="customFile" name="img" onchange="displayImg(this, $(this))">
                <label class="custom-file-label" for="customFile">Choose file</label>
              </div>
            </div>

            <div class="form-group col-md-6 d-flex justify-content-center">
              <img src="<?php echo validate_image(isset($image_path) ? $image_path : "") ?>" alt="" id="cimg" class="img-fluid img-thumbnail bg-gradient-gray">
            </div>
          </div>

          <!-- Submit Buttons -->
          <div class="row align-items-center">
            <div class="col-8">
              <a href="<?php echo base_url ?>">Back to Site</a>
            </div>
            <div class="col-4">
              <button type="submit" class="btn btn-warning btn-sm btn-flat btn-block">Register</button>
            </div>
          </div>

          <div class="row">
            <div class="col-12 text-center">
              <a href="<?php echo base_url.'login.php' ?>">Already have an Account</a>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<!-- Scripts -->
<script src="<?= base_url ?>plugins/jquery/jquery.min.js"></script>
<script src="<?= base_url ?>plugins/bootstrap/js/bootstrap.bundle.min.js"></script>

<script>
window.displayImg = function(input, _this) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function (e) {
            $('#cimg').attr('src', e.target.result);
            _this.siblings('.custom-file-label').html(input.files[0].name);
        }
        reader.readAsDataURL(input.files[0]);
    } else {
        $('#cimg').attr('src', "<?php echo validate_image(isset($image_path) ? $image_path : "") ?>");
        _this.siblings('.custom-file-label').html("Choose file");
    }
}

$(document).ready(function() {
    end_loader();

    $('.pass_type').click(function() {
        var type = $(this).attr('data-type');
        if (type == 'password') {
            $(this).attr('data-type', 'text');
            $(this).closest('.input-group').find('input').attr('type', "text");
            $(this).removeClass("fa-eye-slash").addClass("fa-eye");
        } else {
            $(this).attr('data-type', 'password');
            $(this).closest('.input-group').find('input').attr('type', "password");
            $(this).removeClass("fa-eye").addClass("fa-eye-slash");
        }
    });

    $('#register-frm').submit(function(e) {
        e.preventDefault();
        var _this = $(this);
        $('.err-msg').remove();
        var el = $('<div>').hide();

        if ($('#password').val() != $('#cpassword').val()) {
            el.addClass('alert alert-danger err-msg').text('Password does not match.');
            _this.prepend(el);
            el.show('slow');
            return false;
        }

        start_loader();
        $.ajax({
            url: _base_url_ + "classes/Users.php?f=save_client",
            data: new FormData($(this)[0]),
            cache: false,
            contentType: false,
            processData: false,
            method: 'POST',
            type: 'POST',
            dataType: 'json',
            error: err => {
                console.log(err);
                alert_toast("An error occurred", 'error');
                end_loader();
            },
            success: function(resp) {
                if (typeof resp == 'object' && resp.status == 'success') {
                    location.href = "./login.php";
                } else if (resp.status == 'failed' && !!resp.msg) {
                    el.addClass("alert alert-danger err-msg").text(resp.msg);
                    _this.prepend(el);
                    el.show('slow');
                } else {
                    alert_toast("An error occurred", 'error');
                    end_loader();
                    console.log(resp);
                }
                $('html, body').scrollTop(0);
            }
        });
    });
});
</script>

</body>
</html>
