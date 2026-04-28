<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>500 - Server Error | MagicalID-ABIS</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
  body { font-family: 'Inter', sans-serif; background: #0d0d0d; color: #fff; display: flex; align-items: center; justify-content: center; min-height: 100vh; margin: 0; }
  .error-box { text-align: center; padding: 40px; }
  .error-code { font-size: 72px; font-weight: 700; color: #ef4444; margin-bottom: 8px; }
  .error-msg { font-size: 18px; color: #aaa; margin-bottom: 24px; }
  .back-link { display: inline-block; padding: 12px 28px; background: #f0a500; color: #000; text-decoration: none; border-radius: 8px; font-weight: 600; font-size: 14px; }
  .back-link:hover { background: #d4920a; }
</style>
</head>
<body>
<div class="error-box">
  <div class="error-code">500</div>
  <div class="error-msg">Internal server error</div>
  <a href="${pageContext.request.contextPath}/login" class="back-link">Back to Login</a>
</div>
</body>
</html>
