{**
 * templates/frontend/objects/article_details.tpl
 * Q1-inspired two-column academic article landing page with sticky sidebar,
 * reading progress bar, and one-click DOI copy.
 *}
<div class="q1-reading-progress" aria-hidden="true"></div>

<article class="obj_article_details">
	{* Editorial Article Header *}
	<header class="q1-article-header">
		<div class="q1-article-header__badges">
			{if $section}
				<span class="q1-badge q1-badge--section">{$section->getLocalizedTitle()|escape}</span>
			{/if}
			{if $activeTheme->getOption('showOpenAccessBadge')}
				<span class="q1-badge q1-badge--oa">{translate key="plugins.themes.uoMosulTheme2.openAccess"}</span>
			{/if}
		</div>

		<h1 class="page_title">
			{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
		</h1>

		{if $publication->getLocalizedData('subtitle')}
			<h2 class="subtitle">
				{$publication->getLocalizedData('subtitle')|escape}
			</h2>
		{/if}

		{if $publication->getData('authors')}
			<ul class="authors">
				{foreach from=$publication->getData('authors') item=author}
					<li>
						<span class="name">{$author->getFullName()|escape}</span>
						{if $author->getLocalizedData('affiliation')}
							<span class="affiliation">{$author->getLocalizedData('affiliation')|escape}</span>
						{/if}
					</li>
				{/foreach}
			</ul>
		{/if}

		{assign var=doi value=$publication->getStoredPubId('doi')}
		{if $doi}
			{assign var=doiUrl value="https://doi.org/`$doi`"}
			<div class="q1-article-header__doi">
				<span class="q1-mono">DOI: <a href="{$doiUrl|escape}" rel="noopener noreferrer">{$doiUrl|escape}</a></span>
				<button type="button" class="q1-copy-btn" data-q1-copy="{$doiUrl|escape}" data-q1-copied="{translate|escape key="plugins.themes.uoMosulTheme2.copied"}">
					{translate key="plugins.themes.uoMosulTheme2.copyDoi"}
				</button>
			</div>
		{/if}
	</header>

	{* Two-Column Academic Body *}
	<div class="q1-article-body">
		<div class="q1-article-main">
			{if $publication->getLocalizedData('abstract')}
				<section class="item abstract">
					<h2 class="label">{translate key="article.abstract"}</h2>
					{$publication->getLocalizedData('abstract')|strip_unsafe_html}
				</section>
			{/if}

			{if !empty($publication->getLocalizedData('keywords'))}
				<section class="item keywords">
					<h2 class="label">{translate key="article.subject"}</h2>
					<div class="value">
						{foreach from=$publication->getLocalizedData('keywords') item=keyword}
							<span class="q1-badge q1-badge--section">{$keyword|escape}</span>
						{/foreach}
					</div>
				</section>
			{/if}

			{if $parsedCitations || $publication->getData('citationsRaw')}
				<section class="item references">
					<h2 class="label">{translate key="submission.citations"}</h2>
					<div class="value">
						{if $parsedCitations}
							{foreach from=$parsedCitations item=parsedCitation}
								<p>{$parsedCitation->getCitationWithLinks()|strip_unsafe_html}</p>
							{/foreach}
						{else}
							{$publication->getData('citationsRaw')|escape|nl2br}
						{/if}
					</div>
				</section>
			{/if}

			{call_hook name="Templates::Article::Main"}
		</div>

		{* Sticky Right Action & Metadata Sidebar *}
		<aside class="q1-article-sidebar">
			{if $primaryGalleys}
				<div class="q1-sidebar-card">
					<h3>{translate key="submission.layout.galleys"}</h3>
					<ul class="galleys_links">
						{foreach from=$primaryGalleys item=galley}
							<li>
								{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley}
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}

			<div class="q1-sidebar-card">
				<h3>{translate key="submissions.published"}</h3>
				{if $publication->getData('datePublished')}
					<p class="q1-mono" style="margin: 0 0 0.5rem;">
						{$publication->getData('datePublished')|date_format:$dateFormatShort}
					</p>
				{/if}
				{if $issue}
					<p style="margin: 0;">
						<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}">
							{$issue->getIssueIdentification()|escape}
						</a>
					</p>
				{/if}
			</div>

			{if $citation}
				<div class="q1-sidebar-card">
					<h3>{translate key="submission.howToCite"}</h3>
					<div style="font-size: 0.85rem; line-height: 1.55;">
						{$citation}
					</div>
				</div>
			{/if}

			{call_hook name="Templates::Article::Details"}
		</aside>
	</div>
</article>
