{**
 * templates/frontend/pages/indexJournal.tpl
 * Q1-inspired journal homepage with Editorial Hero, Metrics Strip,
 * Current Issue Showcase, and Announcements.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal">
	{* Editorial Hero Section *}
	<section class="q1-hero">
		<div class="q1-container q1-hero__grid">
			<div>
				<div class="q1-hero__eyebrow">
					{if $activeTheme->getOption('quartileBadge')}
						{$activeTheme->getOption('quartileBadge')|escape}
					{else}
						{translate key="plugins.themes.uoMosulTheme2.openAccess"}
					{/if}
				</div>
				<h1 class="q1-hero__title">{$currentJournal->getLocalizedName()|escape}</h1>
				{if $currentJournal->getLocalizedData('description')}
					<div class="q1-hero__desc">
						{$currentJournal->getLocalizedData('description')|strip_tags|truncate:260|escape}
					</div>
				{/if}
				<div class="q1-hero__ctas">
					<a href="{url page="about" op="submissions"}" class="q1-btn q1-btn--accent">
						{translate key="plugins.themes.uoMosulTheme2.submitManuscript"}
					</a>
					{if $issue}
						<a href="{url page="issue" op="current"}" class="q1-btn q1-btn--ghost-light">
							{translate key="plugins.themes.uoMosulTheme2.browseCurrentIssue"}
						</a>
					{/if}
				</div>
			</div>

			{* Journal Metrics & Prestige Panel *}
			<div class="q1-hero__metrics">
				{if $activeTheme->getOption('impactFactor')}
					<div class="q1-hero__metric">
						<div class="q1-hero__metric-value">{$activeTheme->getOption('impactFactor')|escape}</div>
						<div class="q1-hero__metric-label">{translate key="plugins.themes.uoMosulTheme2.impactFactor"}</div>
					</div>
				{/if}
				{if $activeTheme->getOption('citeScore')}
					<div class="q1-hero__metric">
						<div class="q1-hero__metric-value">{$activeTheme->getOption('citeScore')|escape}</div>
						<div class="q1-hero__metric-label">{translate key="plugins.themes.uoMosulTheme2.citeScore"}</div>
					</div>
				{/if}
				{if $currentJournal->getData('onlineIssn')}
					<div class="q1-hero__metric">
						<div class="q1-hero__metric-value q1-mono" style="font-size: 1.15rem;">{$currentJournal->getData('onlineIssn')|escape}</div>
						<div class="q1-hero__metric-label">Online ISSN</div>
					</div>
				{/if}
				<div class="q1-hero__metric">
					<div class="q1-hero__metric-value" style="font-size: 1.15rem;">{translate key="plugins.themes.uoMosulTheme2.openAccess"}</div>
					<div class="q1-hero__metric-label">CC-BY · Peer-Reviewed</div>
				</div>
			</div>
		</div>
	</section>

	{* Announcements *}
	{if $numAnnouncementsHomepage && $announcements|@count}
		<section class="q1-announcements">
			<div class="q1-section-eyebrow">{translate key="announcement.announcements"}</div>
			<h2>{translate key="announcement.announcements"}</h2>
			<div class="q1-announcements__grid">
				{foreach name=announcements from=$announcements item=announcement}
					{if $smarty.foreach.announcements.iteration > $numAnnouncementsHomepage}{break}{/if}
					<article class="q1-announcements__card">
						{if $announcement->datePosted}
							<div class="date">{$announcement->datePosted|date_format:$dateFormatShort}</div>
						{/if}
						<h3>
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="announcement" op="view" path=$announcement->id}">
								{$announcement->getLocalizedData('title')|escape}
							</a>
						</h3>
						{if $announcement->getLocalizedData('descriptionShort')}
							<p>{$announcement->getLocalizedData('descriptionShort')|strip_tags|truncate:150|escape}</p>
						{/if}
					</article>
				{/foreach}
			</div>
		</section>
	{/if}

	{* Current Issue Showcase *}
	{if $issue}
		<section class="q1-issue-showcase">
			<div class="q1-section-eyebrow">{translate key="journal.currentIssue"}</div>
			<div class="q1-issue-showcase__header">
				{if $issue->getLocalizedCoverImageUrl()}
					<div class="q1-issue-showcase__cover">
						<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}">
							<img src="{$issue->getLocalizedCoverImageUrl()|escape}" alt="{$issue->getLocalizedCoverImageAltText()|escape|default:$issue->getIssueIdentification()|escape}" loading="lazy" decoding="async">
						</a>
					</div>
				{/if}
				<div class="q1-issue-showcase__meta">
					<div class="q1-issue-showcase__vol">{$issue->getIssueIdentification()|escape}</div>
					<h2>
						<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}">
							{$issue->getLocalizedTitle()|escape|default:$issue->getIssueIdentification()|escape}
						</a>
					</h2>
					{if $issue->getLocalizedDescription()}
						<div>{$issue->getLocalizedDescription()|strip_unsafe_html}</div>
					{/if}
				</div>
			</div>

			{include file="frontend/objects/issue_toc.tpl" heading="h3"}
		</section>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
