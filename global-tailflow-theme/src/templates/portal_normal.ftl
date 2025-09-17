<!DOCTYPE html>

<#-- Liferay init (resolves variables like html_title, includes, etc.) -->
<#include init />

<html class="${root_css_class}" dir="<@liferay.language key="lang.dir" />" lang="${w3c_language_id}">
<head>
	<title>${html_title}</title>
	<meta content="initial-scale=1.0, width=device-width" name="viewport" />
	<@liferay_util["include"] page=top_head_include />
</head>

<body class="${css_class} bg-white dark:bg-gray-900 text-gray-900 dark:text-gray-100 antialiased">
<@liferay_ui["quick-access"] contentId="#main-content" />
<@liferay_util["include"] page=body_top_include />
<@liferay.control_menu />

<div id="wrapper" class="min-h-screen flex flex-col">

	<!-- ===========================
         Header / Flowbite Navbar
         =========================== -->
	<header id="banner" role="banner" class="border-b border-gray-200 dark:border-gray-800 bg-white dark:bg-gray-900">
		<nav class="bg-white border-gray-200 dark:bg-gray-900">
			<div class="max-w-screen-xl mx-auto p-4 flex flex-wrap items-center justify-between">

				<!-- Brand -->
				<a href="${site_default_url}" class="flex items-center space-x-3 rtl:space-x-reverse">
					<img src="${site_logo}" alt="${logo_description}" width="${site_logo_width}" height="${site_logo_height}" class="h-8 w-auto" />
					<#if show_site_name>
						<span class="self-center text-2xl font-semibold whitespace-nowrap dark:text-white">${site_name}</span>
					</#if>
				</a>

				<!-- Mobile burger -->
				<button
						data-collapse-toggle="navbar-default"
						type="button"
						class="inline-flex items-center p-2 w-10 h-10 justify-center text-sm text-gray-500 rounded-lg md:hidden hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-gray-200 dark:text-gray-400 dark:hover:bg-gray-700 dark:focus:ring-gray-600"
						aria-controls="navbar-default"
						aria-expanded="false">
					<span class="sr-only"><@liferay.language key="open-main-menu" /></span>
					<svg class="w-5 h-5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 17 14">
						<path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
							  d="M1 1h15M1 7h15M1 13h15"/>
					</svg>
				</button>

				<!-- Dynamic Navigation (Flowbite classes) -->
				<div class="hidden w-full md:block md:w-auto" id="navbar-default">
					<ul class="list-none font-medium flex flex-row items-center gap-8 m-0 p-0
                       border-0 bg-transparent dark:bg-transparent rtl:space-x-reverse">

						<#assign navItems = themeDisplay.getNavItems()![] />
						<#list navItems as ni>
							<#assign isActive = ni.isSelected() />
							<li>
								<a href="${ni.getURL()}"
								   class="block py-2 px-3 rounded-sm transition-colors duration-200
                            ${isActive?then(
								   'text-blue-700 dark:text-blue-400 font-semibold',
								   'text-gray-900 dark:text-white hover:text-blue-700 dark:hover:text-blue-400'
								   )}"
								   aria-current="${isActive?string('page','false')}">
									${ni.getName()}
								</a>
							</li>
						</#list>

						<#-- Optional: Sign in button -->
						<#if !is_signed_in>
							<li>
								<a id="sign-in" rel="nofollow" href="${sign_in_url}" data-redirect="${is_login_redirect_required?string}"
								   class="ml-2 inline-flex items-center rounded-lg bg-blue-600 px-4 py-2 text-sm font-medium text-white hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
									${sign_in_text}
								</a>
							</li>
						</#if>
					</ul>
				</div>
			</div>
		</nav>
	</header>

	<!-- ===========================
         Main Content
         =========================== -->
	<main id="main-content" class="container mx-auto max-w-screen-xl w-full px-4 py-6 flex-1">
		<h2 class="sr-only" role="heading" aria-level="1">${the_title}</h2>

		<#if selectable>
			<@liferay_util["include"] page=content_include />
		<#else>
			${portletDisplay.recycle()}
			${portletDisplay.setTitle(the_title)}
			<@liferay_theme["wrap-portlet"] page="portlet.ftl">
				<@liferay_util["include"] page=content_include />
			</@>
		</#if>
	</main>

	<!-- ===========================
         Footer
         =========================== -->
	<footer id="footer" role="contentinfo" class="border-t border-gray-200 dark:border-gray-800">
		<div class="mx-auto max-w-screen-xl px-4 py-6 text-sm text-gray-600 dark:text-gray-400">
			<p class="powered-by">
				<@liferay.language_format
				arguments='<a class="text-blue-600 hover:underline" href="http://www.liferay.com" rel="external">Liferay</a>'
				key="powered-by-x"
				/>
			</p>
		</div>
	</footer>

</div>

<@liferay_util["include"] page=body_bottom_include />
<@liferay_util["include"] page=bottom_include />

<!-- Flowbite JS must be enabled via your Client Extension (CDN). No inline JS required. -->
</body>
</html>
