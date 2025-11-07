<!DOCTYPE html>
<html>
<head>
    <title>Network Ping Utility</title>
</head>
<body>
    <h2>Ping a Host</h2>
    <p>Enter an IP address to ping:</p>
    <form method="GET">
        <input type="text" name="ip" placeholder="e.g., 8.8.8.8">
        <input type="submit" value="Ping">
    </form>
    <pre>
<?php
    if (isset($_GET['ip'])) {
        $ip = $_GET['ip'];
        // VULNERABLE LINE: No sanitization!
        echo "Pinging $ip...\n";
        system("ping -c 3 " . $ip);
    }
?>
    </pre>
</body>
</html>