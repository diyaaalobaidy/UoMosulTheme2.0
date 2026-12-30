{**
 * templates/frontend/components/header.tpl
 * Q1-inspired academic masthead, utility bar, and sticky navigation for OJS 3.5+.
 *}
{strip}
	{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
	{if $pageCrumbTitle}
		{capture assign="pageTitleTranslated"}{$pageTitleTranslated} | {$currentContext->getLocalizedName()|escape}{/capture}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"|escape}" xml:lang="{$currentLocale|replace:"_":"-"|escape}"{if $currentLocale|substr:0:2 == 'ar' || $currentLocale|substr:0:2 == 'fa' || $currentLocale|substr:0:2 == 'he'} dir="rtl"{/if}>
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}">

<div class="pkp_structure_page">
	<header class="q1-header" id="headerNavigationContainer" role="banner">
		{* Top Academic Utility Bar *}
		<div class="q1-utility-bar">
			<div class="q1-container q1-utility-bar__inner">
				<div class="q1-utility-bar__meta">
					{if $activeTheme->getOption('quartileBadge')}
						<span class="q1-badge q1-badge--prestige">{$activeTheme->getOption('quartileBadge')|escape}</span>
					{/if}
					{if $currentJournal && $currentJournal->getData('onlineIssn')}
						<span class="q1-issn">e-ISSN: {$currentJournal->getData('onlineIssn')|escape}</span>
					{/if}
					{if $currentJournal && $currentJournal->getData('printIssn')}
						<span class="q1-issn">p-ISSN: {$currentJournal->getData('printIssn')|escape}</span>
					{/if}
					{if $activeTheme->getOption('showOpenAccessBadge')}
						<span class="q1-badge q1-badge--oa">{translate key="plugins.themes.uoMosulTheme2.openAccess"}</span>
					{/if}
				</div>
				<div class="q1-utility-bar__user">
					{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user"}
				</div>
			</div>
		</div>

		{* Masthead *}
		<div class="q1-masthead">
			<div class="q1-container q1-masthead__inner">
				{capture assign="homeUrl"}
					{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}
				{/capture}
				<a href="{$homeUrl}" class="q1-masthead__brand">
					{if $displayPageHeaderLogo}
						<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}"{if $displayPageHeaderLogo.altText != ''} alt="{$displayPageHeaderLogo.altText|escape}"{else} alt="{$displayPageHeaderTitle|escape}"{/if} />
					{/if}
					<span class="q1-masthead__title">{$displayPageHeaderTitle|escape}</span>
				</a>

				<div class="q1-masthead__actions">
					{if $currentJournal}
						<a href="{url page="about" op="submissions"}" class="q1-btn q1-btn--primary">
							{translate key="plugins.themes.uoMosulTheme2.submitManuscript"}
						</a>
					{/if}
					<button type="button" class="q1-mobile-toggle" aria-expanded="false" aria-controls="navigationPrimaryWrapper">
						&#9776; Menu
					</button>
				</div>
			</div>
		</div>

		{* Primary Navigation Bar *}
		<nav class="q1-nav-bar" id="navigationPrimaryWrapper" aria-label="{translate|escape key="common.navigation.site"}">
			<div class="q1-container q1-nav-bar__inner">
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
			</div>
		</nav>
	</header>

	<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
		<div class="pkp_structure_main" role="main">
			<a id="pkp_content_main"></a>
