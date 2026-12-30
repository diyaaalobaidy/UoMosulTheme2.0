<?php

/**
 * @file plugins/themes/uoMosulTheme/UoMosulThemePlugin.php
 *
 * Copyright (c) 2026 University of Mosul
 * Distributed under the GNU GPL v3. For full terms see the file LICENSE.
 *
 * @class UoMosulThemePlugin
 * @ingroup plugins_themes_uoMosulTheme
 *
 * @brief Q1-inspired academic journal theme for OJS 3.5+.
 */

namespace APP\plugins\themes\uoMosulTheme2;

use PKP\plugins\ThemePlugin;

class UoMosulTheme2Plugin extends ThemePlugin
{
    /**
     * @copydoc ThemePlugin::isActive()
     */
    public function isActive()
    {
        if (defined('SESSION_DISABLE_INIT')) {
            return true;
        }
        return parent::isActive();
    }

    /**
     * Initialize the theme's styles, scripts, and options.
     */
    public function init()
    {
        // Inherit from the OJS 3.5 default theme for full core compatibility
        $this->setParent('defaultthemeplugin');

        // Register customizable theme options
        $this->registerThemeOptions();

        // Load Google Fonts based on typography selection
        $typography = $this->getOption('typography') ?: 'editorialSerif';
        $this->loadTypography($typography);

        // Build LESS variable overrides from theme options
        $additionalLessVariables = $this->buildLessVariables();

        // Compile and load our Q1 academic stylesheet
        $this->addStyle(
            'uomosul-q1-stylesheet',
            'styles/index.less',
            [
                'addLessVariables' => implode("\n", $additionalLessVariables),
            ]
        );

        // Load RTL adjustments when active locale is right-to-left (e.g., Arabic)
        $locale = \PKP\facades\Locale::getLocale();
        if (\PKP\facades\Locale::getMetadata($locale)?->isRightToLeft()) {
            $this->addStyle('uomosul-rtl', 'styles/rtl.less');
        }

        // Load lightweight vanilla JS enhancements
        $this->addScript('uomosul-main', 'js/main.js');

        // Ensure navigation menu areas are registered
        $this->addMenuArea(['primary', 'user']);
    }

    /**
     * Register all configurable theme options in OJS 3.5 Settings > Website > Appearance.
     */
    protected function registerThemeOptions(): void
    {
        $this->addOption('colorPreset', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.uoMosulTheme2.option.colorPreset.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.colorPreset.description'),
            'options' => [
                [
                    'value' => 'oxfordNavy',
                    'label' => __('plugins.themes.uoMosulTheme2.option.colorPreset.oxfordNavy'),
                ],
                [
                    'value' => 'natureCrimson',
                    'label' => __('plugins.themes.uoMosulTheme2.option.colorPreset.natureCrimson'),
                ],
                [
                    'value' => 'lancetTeal',
                    'label' => __('plugins.themes.uoMosulTheme2.option.colorPreset.lancetTeal'),
                ],
                [
                    'value' => 'cambridgeEmerald',
                    'label' => __('plugins.themes.uoMosulTheme2.option.colorPreset.cambridgeEmerald'),
                ],
            ],
            'default' => 'oxfordNavy',
        ]);

        $this->addOption('accentColour', 'FieldColor', [
            'label' => __('plugins.themes.uoMosulTheme2.option.accentColour.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.accentColour.description'),
            'default' => '#C59B27',
        ]);

        $this->addOption('typography', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.uoMosulTheme2.option.typography.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.typography.description'),
            'options' => [
                [
                    'value' => 'editorialSerif',
                    'label' => __('plugins.themes.uoMosulTheme2.option.typography.editorialSerif'),
                ],
                [
                    'value' => 'classicAcademic',
                    'label' => __('plugins.themes.uoMosulTheme2.option.typography.classicAcademic'),
                ],
                [
                    'value' => 'modernScience',
                    'label' => __('plugins.themes.uoMosulTheme2.option.typography.modernScience'),
                ],
                [
                    'value' => 'systemFast',
                    'label' => __('plugins.themes.uoMosulTheme2.option.typography.systemFast'),
                ],
            ],
            'default' => 'editorialSerif',
        ]);

        $this->addOption('impactFactor', 'FieldText', [
            'label' => __('plugins.themes.uoMosulTheme2.option.impactFactor.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.impactFactor.description'),
            'default' => '',
        ]);

        $this->addOption('citeScore', 'FieldText', [
            'label' => __('plugins.themes.uoMosulTheme2.option.citeScore.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.citeScore.description'),
            'default' => '',
        ]);

        $this->addOption('quartileBadge', 'FieldText', [
            'label' => __('plugins.themes.uoMosulTheme2.option.quartileBadge.label'),
            'description' => __('plugins.themes.uoMosulTheme2.option.quartileBadge.description'),
            'default' => 'Q1 · Peer-Reviewed',
        ]);

        $this->addOption('showOpenAccessBadge', 'FieldOptions', [
            'type' => 'checkbox',
            'label' => __('plugins.themes.uoMosulTheme2.option.showOpenAccessBadge.label'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.uoMosulTheme2.option.showOpenAccessBadge.description'),
                ],
            ],
            'default' => true,
        ]);
    }

    /**
     * Load curated Google Fonts pairings for academic readability.
     */
    protected function loadTypography(string $typography): void
    {
        if ($typography === 'systemFast') {
            return;
        }

        $fontUrls = [
            'editorialSerif' => 'https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=Newsreader:ital,opsz,wght@0,6..72,400;0,6..72,600;0,6..72,700;1,6..72,400&family=Source+Sans+3:wght@400;500;600;700&display=swap',
            'classicAcademic' => 'https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=Lora:ital,wght@0,400;0,600;0,700;1,400&family=Playfair+Display:wght@600;700&display=swap',
            'modernScience' => 'https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=Inter:wght@400;500;600;700&family=Merriweather:wght@700&display=swap',
        ];

        $url = $fontUrls[$typography] ?? $fontUrls['editorialSerif'];
        $this->addStyle('uomosul-fonts', $url, ['baseUrl' => '']);
    }

    /**
     * Build LESS variable overrides from saved theme options.
     *
     * @return string[]
     */
    protected function buildLessVariables(): array
    {
        $presets = [
            'oxfordNavy' => ['primary' => '#0B2545', 'primaryDark' => '#071930', 'primaryLight' => '#163A66'],
            'natureCrimson' => ['primary' => '#7C1921', 'primaryDark' => '#581016', 'primaryLight' => '#9E2630'],
            'lancetTeal' => ['primary' => '#004E64', 'primaryDark' => '#003647', 'primaryLight' => '#006B87'],
            'cambridgeEmerald' => ['primary' => '#12402C', 'primaryDark' => '#0B2B1D', 'primaryLight' => '#1C5C40'],
        ];

        $presetKey = $this->getOption('colorPreset') ?: 'oxfordNavy';
        $palette = $presets[$presetKey] ?? $presets['oxfordNavy'];

        $rawAccent = (string) ($this->getOption('accentColour') ?: '#C59B27');
        $accent = preg_match('/^#[0-9a-fA-F]{3,8}$/', $rawAccent) ? $rawAccent : '#C59B27';

        $typography = $this->getOption('typography') ?: 'editorialSerif';
        $fontPairs = [
            'editorialSerif' => [
                'heading' => '"Newsreader", Georgia, "Times New Roman", serif',
                'body' => '"Source Sans 3", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif',
            ],
            'classicAcademic' => [
                'heading' => '"Playfair Display", Georgia, serif',
                'body' => '"Lora", Georgia, "Times New Roman", serif',
            ],
            'modernScience' => [
                'heading' => '"Merriweather", Georgia, serif',
                'body' => '"Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif',
            ],
            'systemFast' => [
                'heading' => 'Georgia, "Times New Roman", serif',
                'body' => 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif',
            ],
        ];
        $fonts = $fontPairs[$typography] ?? $fontPairs['editorialSerif'];

        return [
            "@q1-primary: {$palette['primary']};",
            "@q1-primary-dark: {$palette['primaryDark']};",
            "@q1-primary-light: {$palette['primaryLight']};",
            "@q1-accent: {$accent};",
            "@q1-font-heading: {$fonts['heading']};",
            "@q1-font-body: {$fonts['body']};",
        ];
    }

    /**
     * Get the display name of this theme plugin.
     */
    public function getDisplayName()
    {
        return __('plugins.themes.uoMosulTheme2.name');
    }

    /**
     * Get a description of this theme plugin.
     */
    public function getDescription()
    {
        return __('plugins.themes.uoMosulTheme2.description');
    }
}
