<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Something Went Wrong - Q4I Host</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            background-color: #F8FAFC;
            color: #1F2937;
            font-family: 'Inter', "Helvetica Neue", Helvetica, Arial, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            box-sizing: border-box;
        }
        .error-container {
            max-width: 680px;
            width: 100%;
            background: #FFFFFF;
            border: 1px solid #D1D5DB;
            border-top: 4px solid #0878F8;
            border-radius: 16px;
            padding: 48px 40px;
            box-shadow: 0 12px 32px rgba(11, 58, 117, 0.08);
            font-size: 15px;
            line-height: 1.6;
        }
        .error-badge {
            display: inline-block;
            background: rgba(239, 68, 68, 0.1);
            color: #EF4444;
            font-weight: 600;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            padding: 6px 12px;
            border-radius: 999px;
            margin-bottom: 16px;
        }
        h1 {
            margin: 0 0 8px;
            font-size: 36px;
            font-weight: 700;
            color: #0B3A75;
        }
        h2 {
            margin: 0 0 18px;
            font-size: 20px;
            font-weight: 500;
            color: #1F2937;
        }
        a {
            color: #0878F8;
            text-decoration: none;
            font-weight: 600;
        }
        a:hover {
            text-decoration: underline;
        }
        .back-to-home {
            margin-top: 28px;
        }
        .btn-home {
            display: inline-block;
            background: #0878F8;
            color: #FFFFFF !important;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none !important;
        }
        .btn-home:hover {
            background: #0B3A75;
        }
        p.debug {
            margin-top: 24px;
            padding: 16px;
            background: #F8FAFC;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
            font-size: 13px;
            overflow-x: auto;
        }
        .info {
            border: 1px solid #22C7F8;
            border-radius: 8px;
            padding: 12px 16px;
            background-color: rgba(34, 199, 248, 0.08);
            margin-top: 16px;
        }
    </style>
</head>
<body>
<div class="error-container">
    <span class="error-badge">System Notice</span>
    <h1>Oops!</h1>
    <h2>Something went wrong and we couldn't process your request.</h2>
    <p>Please go back to the previous page and try again. If the problem persists, please <a href="mailto:{{email}}">contact us</a>.</p>
    <p class="back-to-home"><a class="btn-home" href="{{systemurl}}">&laquo; Back to Homepage</a></p>
    {{environmentIssues}}
    <p class="debug">{{adminHelp}}<br/>{{stacktrace}}</p>
</div>
</body>
</html>
