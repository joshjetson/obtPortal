<!doctype html>
<html>
<head>
    <meta name="layout" content="login"/>
    <title>Login - OBT Portal</title>
</head>

<body>
    <div class="w-full max-w-md">
        <div class="card">
            <div class="text-center mb-8">
                <h1 class="text-2xl font-bold text-gray-800">OBT Portal</h1>
                <p class="text-gray-600 text-sm mt-2">Oral Bible Translation Project Management</p>
            </div>

            <g:if test="${loginError}">
                <div class="mb-4 bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg text-sm">
                    Invalid username or password
                </div>
            </g:if>

            <form action="${postUrl ?: '/login/authenticate'}" method="POST">
                <div class="mb-4">
                    <label class="form-label" for="username">
                        Username
                    </label>
                    <input class="form-input"
                           id="username"
                           name="username"
                           type="text"
                           placeholder="Enter your username"
                           required
                           autofocus/>
                </div>

                <div class="mb-6">
                    <label class="form-label" for="password">
                        Password
                    </label>
                    <input class="form-input"
                           id="password"
                           name="password"
                           type="password"
                           placeholder="Enter your password"
                           required/>
                </div>

                <div class="flex items-center justify-between mb-6">
                    <label class="flex items-center min-h-11">
                        <input type="checkbox" name="remember-me" class="form-checkbox h-5 w-5 text-primary-600 rounded"/>
                        <span class="ml-2 text-sm text-gray-600">Remember me</span>
                    </label>
                </div>

                <div>
                    <button class="btn-primary w-full" type="submit">
                        Sign In
                    </button>
                </div>
            </form>
        </div>

        <p class="text-center text-gray-500 text-xs mt-4">
            Faith Comes By Hearing
        </p>
    </div>
</body>
</html>
