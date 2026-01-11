<!doctype html>
<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <title>
        <g:layoutTitle default="OBT Portal"/>
    </title>
    <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no"/>
    <meta name="theme-color" content="#2563eb"/>

    <!-- PWA Meta Tags -->
    <meta name="mobile-web-app-capable" content="yes">
    <meta name="apple-mobile-web-app-capable" content="yes">
    <meta name="apple-mobile-web-app-status-bar-style" content="default">
    <meta name="apple-mobile-web-app-title" content="OBT Portal">

    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>
    <asset:link rel="apple-touch-icon" href="apple-touch-icon.png"/>
    <asset:link rel="manifest" href="manifest.json"/>

    <asset:stylesheet src="application.css"/>

    <!-- HTMX indicator styles -->
    <style>
        .htmx-indicator {
            display: none;
        }

        .htmx-request .htmx-indicator {
            display: inline-block;
        }

        .htmx-request button {
            opacity: 0.6;
            cursor: not-allowed;
        }
    </style>

    <g:layoutHead/>
</head>

<body class="bg-gray-50 min-h-screen safe-top safe-bottom">
    <!-- Navigation -->
    <nav class="bg-white shadow-sm border-b border-gray-200">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <a href="/" class="flex-shrink-0 flex items-center">
                        <span class="text-xl font-bold text-primary-600">OBT Portal</span>
                    </a>
                </div>

                <sec:ifLoggedIn>
                    <div class="flex items-center space-x-4">
                        <span class="text-gray-600 text-sm">
                            <sec:username/>
                        </span>
                        <form action="/logout" method="POST" class="inline">
                            <button type="submit" class="btn-secondary text-sm py-2 px-4">
                                Logout
                            </button>
                        </form>
                    </div>
                </sec:ifLoggedIn>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
        <!-- Flash Messages -->
        <g:if test="${flash.message}">
            <div class="mb-4 bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded-lg">
                ${flash.message}
            </div>
        </g:if>
        <g:if test="${flash.error}">
            <div class="mb-4 bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg">
                ${flash.error}
            </div>
        </g:if>

        <g:layoutBody/>
    </main>

    <!-- HTMX loading indicator -->
    <div id="htmx-indicator" class="fixed top-4 right-4 bg-primary-500 text-white px-4 py-2 rounded-lg shadow-lg opacity-0 transition-opacity duration-300 z-50">
        Loading...
    </div>

    <asset:javascript src="application.js"/>
</body>
</html>
