<?php

/**
 * @file plugins/themes/uoMosulTheme/index.php
 *
 * Copyright (c) 2026 University of Mosul
 * Distributed under the GNU GPL v3. For full terms see the file LICENSE.
 *
 * @ingroup plugins_themes_uoMosulTheme
 * @brief Wrapper for UoMosulTheme 2.0 theme plugin.
 */

require_once __DIR__ . '/UoMosulTheme2Plugin.php';

return new \APP\plugins\themes\uoMosulTheme2\UoMosulTheme2Plugin();
