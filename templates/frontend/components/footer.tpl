{**
 * templates/frontend/components/footer.tpl
 * Authoritative academic journal footer for OJS 3.5+.
 *}
		</div>{* pkp_structure_main *}

		{if empty($isFullWidth)}
			{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
			{if $sidebarCode}
				<aside class="pkp_structure_sidebar left" role="complementary" aria-label="{translate|escape key="common.navigation.sidebar"}">
					{$sidebarCode}
				</aside>
			{/if}
		{/if}
	</div>{* pkp_structure_content *}

	<footer class="q1-footer" role="contentinfo">
		<div class="q1-container">
			<div class="q1-footer__grid">
				<div>
					<h3 class="q1-footer__heading">{$currentContext->getLocalizedName()|escape}</h3>
					{if $pageFooter}
						<div class="q1-footer__custom">
							{$pageFooter}
						</div>
					{/if}
				</div>
				<div>
					<h4 class="q1-footer__heading">{translate key="navigation.about"}</h4>
					<ul class="q1-footer__links">
						<li><a href="{url page="about"}">{translate key="about.aboutContext"}</a></li>
						<li><a href="{url page="about" op="editorialTeam"}">{translate key="about.editorialTeam"}</a></li>
						<li><a href="{url page="about" op="submissions"}">{translate key="about.submissions"}</a></li>
						<li><a href="{url page="about" op="contact"}">{translate key="about.contact"}</a></li>
					</ul>
				</div>
				<div>
					<h4 class="q1-footer__heading">{translate key="navigation.browse"}</h4>
					<ul class="q1-footer__links">
						<li><a href="{url page="issue" op="current"}">{translate key="navigation.current"}</a></li>
						<li><a href="{url page="issue" op="archive"}">{translate key="navigation.archives"}</a></li>
						<li><a href="{url page="announcement"}">{translate key="announcement.announcements"}</a></li>
						<li><a href="{url page="search"}">{translate key="common.search"}</a></li>
					</ul>
				</div>
			</div>

			<div class="q1-footer__bottom">
				<div>
					&copy; {$smarty.now|date_format:"%Y"} {$currentContext->getLocalizedName()|escape}
				</div>
				<div class="pkp_brand_footer">
					<a href="{url page="about" op="aboutThisPublishingSystem"}">
						<img alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}" style="max-height: 28px; filter: brightness(0) invert(1); opacity: 0.85;">
					</a>
				</div>
			</div>
		</div>
	</footer>
</div>{* pkp_structure_page *}

{load_script context="frontend"}
{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
