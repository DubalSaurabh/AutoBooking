<?php
require('vendor/autoload.php'); // Assuming you installed Razorpay SDK using Composer

// Initialize Razorpay API key
$razorpayApiKey = 'YOUR_RAZORPAY_KEY_ID';
$razorpayApiSecret = 'YOUR_RAZORPAY_SECRET_KEY';
\Razorpay\Api\Api::setApiKey($razorpayApiKey, $razorpayApiSecret);

// Create a Razorpay order
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $amount = $_POST['amount']; // Get the amount from form input (in paise, i.e., 100 INR = 10000 paise)

    // Create an order in Razorpay
    $api = new \Razorpay\Api\Api($razorpayApiKey, $razorpayApiSecret);
    $orderData = [
        'amount' => $amount,
        'currency' => 'INR',
        'payment_capture' => 1 // Capture the payment immediately
    ];

    try {
        $order = $api->order->create($orderData); // Creating an order
        $orderId = $order['id']; // Get order ID

        // Send order ID back to frontend for processing
        echo json_encode(['order_id' => $orderId, 'amount' => $amount]);
    } catch (Exception $e) {
        echo json_encode(['error' => 'Error creating order']);
    }
}
?>
