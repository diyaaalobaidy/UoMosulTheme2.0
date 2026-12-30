{**
 * templates/frontend/objects/article_summary.tpl
 * Q1-inspired article summary card for Issue TOC and Archives.
 *}
{assign var=articlePath value=$article->getBestId()}
{if !$sectionHeading}{assign var=sectionHeading value="h3"}{/if}

<article class="obj_article_summary">
	<div class="q1-article-card__top">
		{if $showAuthor || $section}
			{if $section}
				<span class="q1-badge q1-badge--section">{$section->getLocalizedTitle()|escape}</span>
			{/if}
		{/if}
		{if $activeTheme->getOption('showOpenAccessBadge')}
			<span class="q1-badge q1-badge--oa">{translate key="plugins.themes.uoMosulTheme2.openAccess"}</span>
		{/if}
	</div>

	<{$sectionHeading} class="title">
		<a id="article-{$article->getId()}" href="{url page="article" op="view" path=$articlePath}">
			{$article->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
		</a>
	</{$sectionHeading}>

	<div class="meta">
		{if $article->getCurrentPublication()->getAuthorString()}
			<div class="authors">
				{$article->getCurrentPublication()->getAuthorString()|escape}
			</div>
		{/if}
		{if $article->getCurrentPublication()->getData('pages')}
			<div class="pages">
				pp. {$article->getCurrentPublication()->getData('pages')|escape}
			</div>
		{/if}
	</div>

	{if $article->getCurrentPublication()->getStoredPubId('doi')}
		<div class="doi q1-mono" style="margin-bottom: 0.75rem; font-size: 0.8rem; color: var(--q1-ink-muted);">
			DOI: <a href="https://doi.org/{$article->getCurrentPublication()->getStoredPubId('doi')|escape}" rel="noopener noreferrer">https://doi.org/{$article->getCurrentPublication()->getStoredPubId('doi')|escape}</a>
		</div>
	{/if}

	{if !$hideGalleys}
		<ul class="galleys_links">
			{foreach from=$article->getGalleys() item=galley}
				<li>
					{include file="frontend/objects/galley_link.tpl" parent=$article publication=$article->getCurrentPublication() galley=$galley}
				</li>
			{/foreach}
		</ul>
	{/if}
</article>
