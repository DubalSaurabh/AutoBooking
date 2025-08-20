<?php
require_once('./config.php');
if (isset($_GET['id']) && $_GET['id'] > 0) {
    $qry = $conn->query("SELECT * from `booking_list` where id = '{$_GET['id']}' ");
    if ($qry->num_rows > 0) {
        foreach ($qry->fetch_assoc() as $k => $v) {
            $$k = $v;
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Booking Form</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        /* Styling for the payment modal */
        #paymentModal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 9999;
            align-items: center;
            justify-content: center;
        }
        .payment-modal-content {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            width: 400px;
            text-align: center;
        }
        .payment-modal-content button {
            margin-top: 10px;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .payment-modal-content button:hover {
            background-color: #45a049;
        }
        .payment-options {
            margin-top: 10px;
            text-align: left;
        }
        .payment-options label {
            display: block;
            margin-bottom: 5px;
            cursor: pointer;
        }
        #paymentNowButton {
            display: none;
        }

        /* Fake payment dashboards */
        .payment-dashboard {
            display: none;
            margin-top: 20px;
            padding: 10px;
            background-color: #f1f1f1;
            border-radius: 5px;
        }
        .payment-dashboard h4 {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <form action="" id="booking-form">
        <input type="hidden" name="id" value="<?= isset($id) ? $id : '' ?>">
        <input type="hidden" name="cab_id" value="<?= isset($_GET['cid']) ? $_GET['cid'] : (isset($cab_id) ? $cab_id : "") ?>">
        
        <!-- Pickup Zone Input -->
        <div class="form-group">
            <label for="pickup_zone" class="control-label">Pickup Zone</label>
            <textarea name="pickup_zone" id="pickup_zone" rows="4" class="form-control form-control-sm rounded-0" required></textarea>
        </div>
        
        <!-- Drop-off Zone Input -->
        <div class="form-group">
            <label for="drop_zone" class="control-label">Drop-off Zone</label>
            <textarea name="drop_zone" id="drop_zone" rows="4" class="form-control form-control-sm rounded-0" required></textarea>
        </div>

        <script>
            $(document).ready(function(){
                $('#booking-form').submit(function(e){
                    e.preventDefault();
                    var _this = $(this);
                    $('.err-msg').remove();
                    start_loader();
                    $.ajax({
                        url:_base_url_+"classes/Master.php?f=save_booking",
                        data: new FormData($(this)[0]),
                        cache: false,
                        contentType: false,
                        processData: false,
                        method: 'POST',
                        type: 'POST',
                        dataType: 'json',
                        error: err => {
                            console.log(err);
                            alert_toast("An error occured",'error');
                            end_loader();
                        },
                        success: function(resp){
                            if(typeof resp == 'object' && resp.status == 'success'){
                                location.href = './?p=booking_list';
                            } else if(resp.status == 'failed' && !!resp.msg){
                                var el = $('<div>');
                                el.addClass("alert alert-danger err-msg").text(resp.msg);
                                _this.prepend(el);
                                el.show('slow');
                                $("html, body").animate({ scrollTop: _this.closest('.card').offset().top }, "fast");
                                end_loader();
                            } else {
                                alert_toast("An error occured",'error');
                                end_loader();
                                console.log(resp);
                            }
                        }
                    });
                });
            });
        </script>

        <!-- Distance Display -->
        <div class="form-group">
            <label for="distance" class="control-label">Distance (in Km)</label>
            <input type="text" id="distance" class="form-control form-control-sm rounded-0" readonly>
        </div>
        
        <!-- Fare Display -->
        <div class="form-group">
            <label for="fare" class="control-label">Fare (in INR)</label>
            <input type="text" id="fare" class="form-control form-control-sm rounded-0" readonly>
        </div>
        
        <!-- Pay Button -->
        <button type="button" id="payButton" class="btn btn-success">Pay</button>
    </form>
</div>

<!-- Payment Modal -->
<div id="paymentModal">
    <div class="payment-modal-content">
        <h3>Select Payment Method</h3>
        
        <!-- Payment Options -->
        <div class="payment-options">
            <label><input type="radio" name="paymentOption" value="upi" /> UPI</label>
            <label><input type="radio" name="paymentOption" value="card" /> Credit/Debit Card</label>
            <label><input type="radio" name="paymentOption" value="netbanking" /> Net Banking</label>
        </div>

        <button id="payNowButton">Pay Now</button>
        
        <!-- Fake Payment Dashboards -->
        <div id="upiDashboard" class="payment-dashboard">
            <h4>UPI Payment Dashboard</h4>
            <p>Enter your UPI ID to proceed with the payment.</p>
            <input type="text" placeholder="Enter UPI ID" class="form-control" />
        </div>
        
        <div id="cardDashboard" class="payment-dashboard">
            <h4>Credit/Debit Card Payment</h4>
            <p>Enter your card details to proceed with the payment.</p>
            <input type="text" placeholder="Card Number" class="form-control" />
            <input type="text" placeholder="Expiry Date" class="form-control" />
            <input type="text" placeholder="CVV" class="form-control" />
        </div>
        
        <div id="netbankingDashboard" class="payment-dashboard">
            <h4>Net Banking Payment</h4>
            <p>Select your bank to proceed with the payment.</p>
            <select class="form-control">
                <option value="">Select Bank</option>
                <option value="sbi">State Bank of India</option>
                <option value="icici">ICICI Bank</option>
                <option value="hdfc">HDFC Bank</option>
            </select>
        </div>
    </div>
</div>

<script>
    // Function to generate a random distance between 5 and 50 km
    function generateRandomDistance() {
        const min = 5;  // Minimum distance (in km)
        const max = 50; // Maximum distance (in km)
        return (Math.random() * (max - min) + min).toFixed(2);  // Generate random distance
    }

    // Function to calculate fare: 10 INR per km
    function calculateFare(distance) {
        const farePerKm = 10;  // Fare in INR per kilometer
        return (distance * farePerKm).toFixed(2);  // Calculate total fare
    }

    $(document).ready(function () {
        // Trigger distance and fare calculation when Pickup or Drop-off Zone changes
        $('#pickup_zone, #drop_zone').on('input', function () {
            const pickup = $('#pickup_zone').val();
            const dropoff = $('#drop_zone').val();
            if (pickup && dropoff) {
                // Generate random distance
                const randomDistance = generateRandomDistance();
                $('#distance').val(randomDistance + " km");
                
                // Calculate fare based on the random distance
                const fare = calculateFare(randomDistance);
                $('#fare').val(fare + " INR");
            } else {
                $('#distance').val(""); // Clear distance if any zone is empty
                $('#fare').val(""); // Clear fare if any zone is empty
            }
        });

        // Pay button functionality
        $('#payButton').click(function () {
            const fare = $('#fare').val();
            if (fare) {
                // Show the payment modal with the fare amount
                $('#paymentModal').fadeIn();
            } else {
                alert("Please calculate the fare first.");
            }
        });

        // Handle selecting a payment method
        $('input[name="paymentOption"]').change(function () {
            const selectedOption = $('input[name="paymentOption"]:checked').val();
            if (selectedOption) {
                // Hide all payment dashboards
                $('.payment-dashboard').hide();
                
                // Show selected payment dashboard
                $('#' + selectedOption + 'Dashboard').show();
                
                // Enable the "Pay Now" button
                $('#payNowButton').show();
            }
        });

        // Pay Now button functionality
        $('#payNowButton').click(function () {
            const selectedOption = $('input[name="paymentOption"]:checked').val();
            if (selectedOption) {
                alert(`${selectedOption.toUpperCase()} Payment Successful! Thank you for booking.`);
                $('#paymentModal').fadeOut(); // Close the payment modal

                // Trigger form submission to save the booking after payment success
                $('#booking-form').submit(); 

            } else {
                alert("Please select a payment method.");
            }
        });
    });
</script>
</body>
</html>
