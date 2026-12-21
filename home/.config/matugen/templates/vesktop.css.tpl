/**
 * @name Rice (system24 on midnight foundation)
 * @description Tema Discord TUI: adaptasi system24 oleh refact0r (MIT)
 *              di atas fondasi midnight-discord oleh refact0r (MIT),
 *              dirender dari palet wallpaper aktif Rice via matugen.
 *              Digenerate — jangan diedit manual; sumbernya
 *              ~/.config/matugen/templates/vesktop.css.tpl.
 *              Upstream: https://github.com/refact0r/system24
 *              Fondasi:  https://github.com/refact0r/midnight-discord
 */

/* ===== konfigurasi (nilai system24 upstream, disesuaikan rice) ===== */
body {
    --font: 'MesloLGS Nerd Font Mono';
    --code-font: 'MesloLGS Nerd Font Mono';
    font-weight: 400;
    letter-spacing: -0.03ch;

    --gap: 12px;
    --divider-thickness: 4px;
    --border-thickness: 2px;
    --border-hover-transition: 0.2s ease;

    --animations: on;
    --list-item-transition: 0.2s ease;
    --dms-icon-svg-transition: 0.4s ease;

    --top-bar-height: var(--gap);
    --top-bar-button-position: titlebar;
    --top-bar-title-position: off;
    --subtle-top-bar-title: off;

    --custom-window-controls: off;
    --window-control-size: 14px;

    --custom-dms-icon: off;
    --dms-icon-svg-url: url('');
    --dms-icon-svg-size: 90%;
    --dms-icon-color-before: var(--icon-subtle);
    --dms-icon-color-after: var(--white);
    --custom-dms-background: off;
    --dms-background-image-url: url('');
    --dms-background-image-size: cover;
    --dms-background-color: linear-gradient(70deg, var(--blue-2), var(--purple-2), var(--red-2));

    --background-image: off;
    --background-image-url: url('');

    --transparency-tweaks: off;
    --remove-bg-layer: off;
    --panel-blur: off;
    --blur-amount: 12px;
    --bg-floating: var(--bg-3);

    --small-user-panel: on;
    --custom-chatbar: separated;
    --chatbar-height: 56px;

    /* rice: sudut membulat dipertahankan (16px, selaras jendela desktop) */
    --unrounding: off;
    --round-pfp: on;
    --remove-pfp-decor: off;

    --custom-spotify-bar: on;
    --ascii-titles: on;
    --ascii-loader: system24;

    --panel-labels: on;
    --label-color: var(--text-muted);
    --label-font-weight: 500;
}

/* ===== warna (dari token palet matugen) ===== */
:root {
    --colors: on;

    --text-0: {{colors.surface.default.hex}};
    --text-1: {{colors.on_surface.default.hex}};
    --text-2: {{colors.on_surface_variant.default.hex}};
    --text-3: {{colors.on_surface_variant.default.hex}};
    --text-4: {{colors.outline.default.hex}};
    --text-5: {{colors.outline.default.hex}};

    --bg-1: {{colors.surface_container_high.default.hex}};
    --bg-2: {{colors.surface_container.default.hex}};
    --bg-3: {{colors.surface_container_low.default.hex}};
    --bg-4: {{colors.surface.default.hex}};
    --hover: color-mix(in srgb, {{colors.surface_variant.default.hex}} 35%, transparent);
    --active: color-mix(in srgb, {{colors.surface_variant.default.hex}} 50%, transparent);
    --active-2: color-mix(in srgb, {{colors.surface_variant.default.hex}} 65%, transparent);
    --message-hover: var(--hover);

    --accent-1: {{colors.on_primary_container.default.hex}};
    --accent-2: {{colors.primary.default.hex}};
    --accent-3: {{colors.primary.default.hex}};
    --accent-4: {{colors.primary_container.default.hex}};
    --accent-5: {{colors.primary_container.default.hex}};
    --accent-new: {{colors.error.default.hex}};
    --mention: linear-gradient(to right, color-mix(in hsl, var(--accent-2), transparent 90%) 40%, transparent);
    --mention-hover: linear-gradient(to right, color-mix(in hsl, var(--accent-2), transparent 95%) 40%, transparent);
    --reply: linear-gradient(to right, color-mix(in hsl, var(--text-3), transparent 90%) 40%, transparent);
    --reply-hover: linear-gradient(to right, color-mix(in hsl, var(--text-3), transparent 95%) 40%, transparent);

    --online: {{colors.tertiary.default.hex}};
    --dnd: {{colors.error.default.hex}};
    --idle: {{colors.tertiary.default.hex}};
    --streaming: {{colors.primary.default.hex}};
    --offline: {{colors.outline.default.hex}};

    --border-light: var(--hover);
    --border: var(--active);
    --border-hover: var(--accent-2);
    --button-border: color-mix(in srgb, {{colors.outline.default.hex}} 30%, transparent);

    --red-1: {{colors.on_error_container.default.hex}};
    --red-2: {{colors.error.default.hex}};
    --red-3: {{colors.error.default.hex}};
    --red-4: {{colors.error_container.default.hex}};
    --red-5: {{colors.error_container.default.hex}};

    --green-1: {{colors.on_tertiary_container.default.hex}};
    --green-2: {{colors.tertiary.default.hex}};
    --green-3: {{colors.tertiary.default.hex}};
    --green-4: {{colors.tertiary_container.default.hex}};
    --green-5: {{colors.tertiary_container.default.hex}};

    --blue-1: {{colors.on_secondary_container.default.hex}};
    --blue-2: {{colors.secondary.default.hex}};
    --blue-3: {{colors.secondary.default.hex}};
    --blue-4: {{colors.secondary_container.default.hex}};
    --blue-5: {{colors.secondary_container.default.hex}};

    --yellow-1: {{colors.on_tertiary_container.default.hex}};
    --yellow-2: {{colors.tertiary.default.hex}};
    --yellow-3: {{colors.tertiary_container.default.hex}};
    --yellow-4: {{colors.tertiary_container.default.hex}};
    --yellow-5: {{colors.tertiary_container.default.hex}};

    --purple-1: {{colors.on_primary_container.default.hex}};
    --purple-2: {{colors.primary.default.hex}};
    --purple-3: {{colors.primary.default.hex}};
    --purple-4: {{colors.primary_container.default.hex}};
    --purple-5: {{colors.primary_container.default.hex}};

    /* variabel Discord bawaan untuk elemen di luar midnight/system24 */
    --background-base-lower: {{colors.surface.default.hex}};
    --background-base-low: {{colors.surface_container_low.default.hex}};
    --background-base: {{colors.surface_container.default.hex}};
    --background-primary: {{colors.surface.default.hex}};
    --background-secondary: {{colors.surface_container_high.default.hex}};
    --background-secondary-alt: {{colors.surface_variant.default.hex}};
    --background-tertiary: {{colors.surface_container_low.default.hex}};
    --background-accent: {{colors.primary.default.hex}};
    --background-floating: {{colors.surface_container_highest.default.hex}};
    --background-modifier-hover: color-mix(in srgb, {{colors.surface_variant.default.hex}} 50%, transparent);
    --background-modifier-active: color-mix(in srgb, {{colors.surface_variant.default.hex}} 65%, transparent);
    --background-modifier-selected: {{colors.surface_container_high.default.hex}};
    --border-subtle: color-mix(in srgb, {{colors.outline.default.hex}} 45%, transparent);
    --border-normal: {{colors.outline.default.hex}};
    --text-normal: {{colors.on_surface.default.hex}};
    --text-muted: {{colors.on_surface_variant.default.hex}};
    --text-link: {{colors.primary.default.hex}};
    --header-primary: {{colors.on_surface.default.hex}};
    --header-secondary: {{colors.on_surface_variant.default.hex}};
    --interactive-normal: {{colors.on_surface_variant.default.hex}};
    --interactive-hover: {{colors.on_surface.default.hex}};
    --interactive-active: {{colors.on_surface.default.hex}};
    --interactive-muted: {{colors.outline.default.hex}};
    --channeltextarea-background: {{colors.surface_container.default.hex}};
    --brand-experiment: {{colors.primary.default.hex}};
    --brand-500: {{colors.primary.default.hex}};
    --info-help-background: {{colors.tertiary_container.default.hex}};
    --info-help-foreground: {{colors.on_tertiary_container.default.hex}};
    --scrollbar-thin-thumb: {{colors.outline.default.hex}};
    --scrollbar-auto-thumb: {{colors.outline.default.hex}};
    --scrollbar-auto-track: {{colors.surface_container_high.default.hex}};
    --guildbar-avatar-size: 48px;
    --custom-guild-list-padding: 12px;
    --custom-guild-sidebar-width: 240px;
    --radius-sm: 12px;
    --radius-md: 16px;
    --radius-lg: 16px;
}

/* ===== fondasi midnight (adaptasi MIT — lihat THIRD_PARTY_NOTICES) =====

:root {
    container-name: root;

    --custom-guild-list-padding: 12px;
    --panel-backdrop-filter: none;
}

body {
    container-name: body;

    /* font, change to '' for default discord font */
    --font: 'MesloLGS Nerd Font Mono';
    --code-font: '';

    /* sizes */
    --gap: 12px; /* spacing between panels */
    --divider-thickness: 4px; /* thickness of unread messages divider and highlighted message borders */
    --border-thickness: 2px; /* thickness of borders around main panels. DOES NOT AFFECT OTHER BORDERS */
    --custom-guild-list-width: calc(var(--guildbar-avatar-size) + var(--custom-guild-list-padding) * 2 + var(--border-thickness) * 2);

    --border-hover-transition: 0.2s ease;
    --elevation-low: none;
    --elevation-medium: none;
    --elevation-high: none;
}

/* panel separation */
.container_rhYbEd > .toolbar_rhYbEd /* server boosts titlebar */,
.container_rhYbEd > .contentContainer_rhYbEd /* server boosts tab */,
.guilds_pog62O /* server list */,
.sidebarList_pog62O /* channel list (includes dm list) */,
.panels_pog62O /* user panel */,
.chat_z_gUBg > .subtitleContainer_z_gUBg /* chat titlebar */,
.chatContent_z_gUBg /* chat */,
.container_86es0b /* member list */,
.content_z_gUBg > .membersWrap_86es0b /* forum post member list */,
.container_zrUwGA > .container_ybUK7Z /* friends titlebar */,
.container_nMe-a6 > .container_ybUK7Z /* message requests titlebar */,
.homeWrapper_8iSxT3 > .container_ybUK7Z /* nitro page titlebar */,
.container_FrbQJp > .container_ybUK7Z /* vc chat titlebar */,
.container_UU236g > .container_ybUK7Z /* new thread panel */,
.peopleColumn_zrUwGA /* online friends */,
.nowPlayingColumn_zrUwGA /* active now */,
.mainPageScroller_IRnLy8 /* nitro page */,
.headerBar_tSk_LE /* quests page titlebar */,
.scroller_jkJlMe /* quests page */,
.container_nMe-a6 > .content_z_gUBg /* message requests */,
.shop_Mqg79R > div > .container_ybUK7Z /* shop titlebar */,
.shopViewWrapper_Mqg79R /* shop inner container */,
.container_Og3lGk > .container_ybUK7Z /* game shop titlebar */,
.container_Og3lGk .scrollbarGutterStable_tqapBM /* game shop inner container */,
.applicationStore_6U3jXZ /* nitro shop outer container */,
.content_z_gUBg > aside > .outer_P1YEjQ /* dm user panel */,
.searchResultsWrap_QHVbp3 /* search results */,
.container_BkGrJJ /* forum */,
.chat_UU236g /* new thread panel */,
.container_I4BhVZ /* server discovery */,
.callContainer_hbKzX7 /* vc container */,
.wrapper_hbKzX7.sidebarOpen_hbKzX7 .callContainer_hbKzX7 /* vc container when chat open */,
.callContainer_DwQMm_ /* stage */,
.chat_z_gUBg > .header_zjGJlN /* server members header */,
.chat_z_gUBg > .scrollerBase_tqapBM /* server members page */,
.chat_z_gUBg > .header_xTP3zy  /* server channels and roles header */,
.chat_z_gUBg > .container_xTP3zy /* server channels and roles page */,
.container_dvN-MP /* popout modals */ {
    background-color: var(--background-base-lower);
    border-radius: var(--radius-lg);
    border: var(--border-thickness) solid var(--border-subtle);
    backdrop-filter: var(--panel-backdrop-filter);
    box-sizing: border-box;
    transition: border-color var(--border-hover-transition);

    &:hover {
        border-color: var(--border-hover);
    }
}

.panels_pog62O /* user panel */ {
    bottom: 0;
    left: 0;
    width: 100%;
}

.sidebar_pog62O /* server list + channel list + user panel group */,
.popout_9Aa-7R .content_9Aa-7R /* VC popout spacing */ {
    margin: 0 var(--gap) var(--gap) var(--gap);
}

.guilds_pog62O /* server list */ {
    margin-bottom: calc(var(--custom-app-panels-height, 0) + var(--gap));
    margin-right: var(--gap);
}
.guilds_pog62O + div:not(.sidebarList_pog62O) /* betterfolders */ {
    width: 100% !important;
}
.scroller_5dqHTG /* server list inner scroller */ {
    padding-top: var(--custom-guild-list-padding) !important;
    padding-bottom: var(--custom-guild-list-padding);
}
/* full scroller width (overlapping the scrollbar gutter) so items stay centered, like discord does */
.folderGroup_RTMSuZ,
.listItem_rwEpIL {
    width: calc(var(--guildbar-avatar-size) + var(--custom-guild-list-padding) * 2);
}

.sidebarList_pog62O /* channel list */ {
    margin-bottom: calc(var(--custom-app-panels-height, 0) + var(--gap));
    border-top: var(--border-thickness) solid var(--border-subtle) !important;

    &:hover {
        border-color: var(--border-hover) !important;
    }
}
.container_H5ozaj /* channel list inner */ {
    padding-bottom: 0;
}
.container_H5ozaj /* channel list inner */,
    .header_XH4OpX /* server name */ {
    background: none;
}
.scroller_ysO7Gy /* channel list inner scroller */ {
    margin-bottom: 0;
}

/* fix discord's idiotic server banners */
.bannerImage_XH4OpX,
.bannerImg_XH4OpX {
    width: 100%;
}
.bannerVisible_XH4OpX .headerEllipseBackdrop_XH4OpX {
    display: none;
}
.headerGlass_XH4OpX {
    top: 0;
    left: 0;
    right: 0;
    width: auto;
    border-radius: var(--radius-lg) var(--radius-lg) 0 0;
}

.sidebar_pog62O:after /* server list + channel list bottom shadow */ {
    display: none;
}

.wrapper_5dqHTG /* remove server list shadow */ {
    mask: none;
}

.chat_z_gUBg /* chat group outer */ {
    border: none !important;
    background: none;
}
.chatContent_z_gUBg {
    overflow: hidden;
}
.container_zrUwGA /* friends page group outer */,
.page_pog62O {
    padding-bottom: var(--gap);
    padding-right: var(--gap);
    border: none !important;
    background: none;
}
.page_pog62O > .chat_z_gUBg,
.page_pog62O > .container_zrUwGA {
    padding: 0;
}

#app-mount .container_ybUK7Z /* friends, message requests, + other stuff titlebar */ {
    margin-bottom: var(--gap);
}

.subtitleContainer_z_gUBg /* chat titlebar */ {
    margin-bottom: var(--gap);
}
.title_z_gUBg /* chat titlebar inner */ {
    border: none !important;
    background: none !important;
    margin-bottom: 0;
}

.headerBar_tSk_LE /* quests page titlebar */ {
    border: var(--border-thickness) solid var(--border-subtle) !important;
}

.page_pog62O > div > .chat_z_gUBg > .content_z_gUBg /* chat outer */ {
    border-left: none;
}
.tabBody_zrUwGA /* friends page */ {
    border: none !important;
}

.listeningAlong_Zar2Rk /* user panel listening along */ {
    border-top: none !important;
}

.container_86es0b /* member list */ {
    margin-left: var(--gap);
    overflow: hidden;
    height: auto;
    min-width: fit-content;
}
.content_z_gUBg > .membersWrap_86es0b /* forum post member list */ {
    margin-left: var(--gap);
    overflow: hidden;
    height: auto;
    min-width: fit-content;
}
.members_86es0b /* member list inner */,
    .member_86es0b /* member list item */ {
    background: none;
}

.resizeHandle_FrbQJp /* resize handle */ {
    background: transparent;
}

.privateChannels_u88IQl /* dm list */,
    .scroller_Bce46W /* dm list inner */ {
    background: none;
}
.scroller_Bce46W /* dm list inner */ {
    margin-bottom: 0;
}

.tabBody_zrUwGA /* online friends + active now group outer */ {
    background: none;
}

.nowPlayingColumn_zrUwGA /* active now */ {
    margin-left: var(--gap);
}
.container_GNEh_C /* active now inner */ {
    background: none;
}
.scroller_GNEh_C /* active now inner */ {
    border: none;
}

.homeWrapper_8iSxT3 /* nitro page group inner */ {
    border: none;
    background: none;
}

/* Shop outer */
.shop_Mqg79R {
    overflow: hidden;
    height: auto;
    background: none !important;
    border: 0;

    /* Shop inner */
    .shopViewWrapper_Mqg79R {
        overflow: hidden;
        border-radius: var(--radius-lg);
    }
}
/* Shop inner scroller */
.shop_XBXDcd {
    margin-top: calc(var(--custom-channel-header-height) * -1 - 16px);
}
/* Game Shop inner */
.container_Og3lGk {
    background: none;
    border: 0;
}
/* Nitro Shop outer */
.applicationStore_6U3jXZ {
    background: none;

    /* Nitro Shop header */
    .navBar_jHfUxk {
        background-color: var(--bg-4);
        border-color: var(--border-subtle);
    }
}

.container_ZTJWQo /* quests outer */ {
    border: none;
}

/* Profile / sidebar panels */
.outer_P1YEjQ {
    border: var(--border-thickness) solid var(--border-subtle);
    background-position: center calc(-1 * var(--border-thickness));
    background-size: 100% calc(100% + 2 * var(--border-thickness));
    
    &.user-profile-popout {
        --border-thickness: 2px;
        box-shadow: none;
    }
}
.outer_P1YEjQ,
.inner_P1YEjQ {
    border-radius: var(--radius-lg) !important;
}
.root_NxZlvf {
    background: none;
}
/* DM user profile sidebar */
.aside_HbUF2J {
    padding: 0;
    background: none;

    .user-profile-sidebar {
        margin-left: var(--gap);
        box-shadow: none;
    }
}
/* Fix border radius when profile editing panel is present */
#user-profile-editing-panel.isExpanded_s3DB6Y + .outer_P1YEjQ {
    border-radius: 0 var(--radius-lg) var(--radius-lg) 0 !important;
}

.searchResultsWrap_QHVbp3 /* search results */ {
    margin-left: var(--gap);
}

.notice_Q02kKo /* notice banner */,
.notice_6g5Jai /* nitro notice */,
#bd-notices .bd-notice /* BetterDiscord notice */ {
    margin: 0 var(--gap) var(--gap) 0;
    border-radius: var(--radius-md);
    box-sizing: border-box;
    height: 40px;
}
#bd-notices .bd-notice {
	color: var(--text-0);
	background-color: var(--accent-2);

	.bd-notice-close {
		mask: url(https://discord.com/assets/7731c77d99babca1a8faec204d98c380.svg) 50% 50% / 10px 10px no-repeat;
		background: var(--text-0);
		height: 100%;
		width: 40px;
	}
}

.container_FrbQJp /* vc chat + titlebar group */ {
    border: none;
    background: none;
}
.chat_fjXxyy::before /* VC / thread chat shadow */ {
    display: none;
}
.channelChatWrapper_hbKzX7 /* vc chat + titlebar group outer */ {
    background: none;
}

.page_pog62O > div > .chatLayerWrapper_FrbQJp /* forum/thread chat outer */ {
    margin: 0 var(--gap) var(--gap) 0;
    height: calc(100% - var(--gap));
}
.container_FrbQJp /* forum/thread chat */ {
    padding-left: calc((var(--gap) - var(--chat-resize-handle-width)));
}

.container_UU236g /* new thread panel */ {
    background: none;
}
.chat_UU236g::before /* new thread panel chat shadow */ {
    display: none;
}

.container_I4BhVZ /* server discovery */ {
    overflow: hidden;
}
.backdrop_Y0eJLL /* server discovery top bar */ {
    background-color: var(--background-base-lower);
}

/* DM / server VC containers */
.wrapper_hbKzX7 {
    background: none;
}
.wrapper_hbKzX7.fullScreen_hbKzX7 {
    margin-top: var(--gap);
    margin-left: var(--gap);
    width: calc(100% - var(--gap));
    height: calc(100% - var(--gap));

    + div + div .container_FrbQJp {
        margin-top: var(--gap);
    }
}
.popout_9Aa-7R .content_9Aa-7R:has(> div > .wrapper_hbKzX7.fullScreen_hbKzX7) {
    margin-left: 0;
}
/* padding between dm vc and chat*/
.wrapper_hbKzX7 ~ .content_z_gUBg {
    padding-top: var(--gap);
}

/* Fullscreen VC popout backdrop */
#app-mount::backdrop {
    display: none;
}

/* Mod View container */
.sidebarContainer_MLLsfk {
    margin-inline-start: var(--gap);
}

/* remove excess background from settings  */
.standardSidebarView_jnk11m,
.contentRegion_jnk11m,
.contentRegionScroller_jnk11m {
    background: none;
}
.standardSidebarView_jnk11m {
    backdrop-filter: var(--panel-backdrop-filter);
}

/* remove excess backgrounds */
.wrapper_oQjLgZ /* message loading placeholders */,
.wrapper_oQjLgZ > .wrapper_oITdBA {
    background: none;
}
.page_pog62O > .container_rhYbEd /* server boosts page */,
.page_pog62O > .chat_z_gUBg /* friend page, server members page */ {
    background: none !important;
}
.titleBar_9Aa-7R /* VC popout titlebar */ {
    background: none;
}

/* channel messages bar */
.barBase_j9Vvzj:not(.bottomBar_j9Vvzj) {
    top: 12px;
    left: 12px;
    right: 12px;
    border-radius: var(--radius-sm);
    padding: 0 8px;
    border-top: 1px solid var(--border-subtle);
}

/* "This channel is not in your channel list" header */
.chatHeaderBar_rsucr8 {
    margin: 12px;
    margin-bottom: 0;
    padding-left: 16px;
    background-color: var(--bg-3);
    border-radius: var(--radius-sm);
    border: 1px solid var(--border-subtle);

    &::after {
        display: none;
    }
}

.bottom_t1P8Sn /* channel list new unreads pill */,
.unreadBottom_ysO7Gy /* channel list non-community unread pill */ {
    bottom: 0;
}

.unreadMentionsIndicatorBottom_5dqHTG /* server list new pill */,
.unreadMentionsIndicatorTop_5dqHTG {
    width: calc(var(--guildbar-avatar-size) + var(--custom-guild-list-padding) * 2);
    padding: calc(var(--custom-guild-list-padding) / 2);
}

#vc-spotify-player /* vencord spotify plugin */ {
    background: none;
}

/* general chat bar improvements */
.channelTextArea_z_gUBg /* chat bar */ {
    border-radius: var(--radius-md);
}
.form_z_gUBg .themedBackground_2x8-Qn /* chat bar inner */ {
    background: none;
}
.slateTextArea_q99V_- /* actual typing area */ {
    margin-left: 2px;
}

/* improve unread divider */
.divider_4TfzT5 {
    border-width: var(--divider-thickness);
    border-radius: var(--divider-thickness);
}
.endCap_4TfzT5 {
    margin-top: calc(var(--divider-thickness) / -2);
}
.divider_4TfzT5 .content_4TfzT5 {
    margin-top: calc(var(--divider-thickness) - var(--divider-thickness) * 2);
}

/* improve highlighted message styling */
.message_SY_P2T.mentioned_SY_P2T::before,
.replying_SY_P2T::before,
.ephemeral_SY_P2T::before,
.flashOverlay_EajVQV::before {
    width: var(--divider-thickness);
    border-radius: var(--divider-thickness);
    height: calc(100% - 2 * var(--radius-sm));
    top: var(--radius-sm);
    left: calc(var(--radius-sm) / 2);
}
.message_SY_P2T,
.flashOverlay_EajVQV {
    border-radius: var(--radius-md);
    margin-left: calc(var(--radius-sm) / 2);
}
.flashOverlay_EajVQV {
    border: 0;
    background: var(--reply);

    &::before {
        content: '';
        position: absolute;
        background-color: var(--accent-1);
    }
}

/* improve server selected marker */
.item__o8_Xq {
    width: 4px;
    border-radius: 4px;
    margin-left: calc((var(--custom-guild-list-padding) - 4px) / 2);
}

/* improve embeds */
.embedFull_XyW1ZT {
    border: 4px solid var(--border-normal);
    border-top-color: var(--border-subtle) !important;
    border-top-width: 1px;
    border-bottom-color: var(--border-subtle) !important;
    border-bottom-width: 1px;
    border-right-color: var(--border-subtle) !important;
    border-right-width: 1px;
}

/* improve borders */
.reaction_MmKct8 /* message reactions */,
.reactionBtn_MmKct8.forceShow_MmKct8 /* add reaction button */ {
    border-width: 2px;
}

/* roundness */
.embedFull_XyW1ZT /* embeds */,
.hljs /* code block */,
.imageWrapper_W6wEGA /* image */,
.container_g2fiji /* thread link */ {
    border-radius: var(--radius-md);
}

.contentWrapper_58b0l2 /* gif panel */ {
    border-radius: var(--radius-lg) !important;
}

.container_g6VwXp {
    margin-inline-start: 0;
    -webkit-margin-start: 0;
}
.container_g6VwXp .container_AFi54G /* nameplate */ {
    border-radius: var(--radius-lg);
    width: 100%;
    height: 100%;
    top: 0;
    left: 0;
}

/* Fix screen share modal coloring and spacing */
.container_dvN-MP:has(> div > .footer_oszuaw) {
    padding-bottom: 0;

    .sourceOverlayCTA_4HfQya {
        color: var(--text-3);
    }

    .footer_oszuaw {
        border-radius: 0 0 var(--radius-lg) var(--radius-lg);

        .footerContent_oszuaw {
            padding: var(--space-16) var(--space-24);
        }
    }
}
.vcd-screen-picker-option-radio[data-checked='true'] span {
    color: var(--text-0);
}

/* Activity popout message field */
.replyInput_39obR1 {
    background-color: var(--bg-4);
}

/* keep the divider below the tags row within the bounds of the new forum post input box */
.tagsDivider_owUmX8 {
    inset-inline-start: 0px;
    width: 100%;
}

/* remove unnecessary backgrounds */
.app_QbT-Jy,
#app-mount,
body {
    background: transparent !important;
}

body {
    --font-primary: var(--font), 'MesloLGS Nerd Font Mono', monospace;
    --font-display: var(--font), 'MesloLGS Nerd Font Mono', monospace;
    --font-code: var(--code-font), 'MesloLGS Nerd Font Mono', monospace;
}

[class*='scroll'] {
    will-change: scroll-position;
}
.burstGlow_MmKct8 {
    display: none;
}

/* top-bar */
body {
    --top-bar-height: var(--gap);
    --custom-app-top-bar-height: var(--top-bar-height);
}
.refresh-title-bar-small {
    --custom-app-top-bar-height: var(--top-bar-height);
}

.platform-osx .wrapper_5dqHTG {
    margin-top: max(0px, calc(36px - var(--top-bar-height)));
}

/* Calculate and apply channel header height */
#app-mount {
    --custom-channel-header-height: calc(var(--guildbar-avatar-size) + var(--space-xs) + var(--border-thickness) * 2);
    
    /* Outer container */
    .subtitleContainer_z_gUBg {
        height: var(--custom-channel-header-height);
        
        /* Inner container fixes */
        .title_z_gUBg.container_ybUK7Z {
            height: auto;

            .followButton_z_gUBg {
                padding-top: 0;
                padding-bottom: 0;
            }
        }
    }
}

@property --top-bar-button-position {
    syntax: 'off | hide | titlebar';
    inherits: false;
    initial-value: titlebar;
}

@container body style(--top-bar-button-position: hide) {
    .bar_3zSH5d .backForwardButtons_nS9Yqn /* page seek arrows */,
    .title_3zSH5d /* top bar title */,
    .trailing_3zSH5d /* top bar buttons */ {
        opacity: 0;
        pointer-events: none;
    }
}

@container body style(--top-bar-button-position: titlebar) {
    /* Hide top bar elements */
    .bar_3zSH5d .backForwardButtons_nS9Yqn {
        opacity: 0;
        pointer-events: none;
    }
    .title_3zSH5d,
    .trailing_3zSH5d > a[href='https://support.discord.com'] {
        display: none;
    }

    .trailing_3zSH5d {
        position: absolute;
        top: calc(var(--top-bar-height) + 8px + var(--border-thickness));
        right: calc(var(--gap) + var(--border-thickness));
        gap: var(--space-xs);
        z-index: 1000;
        padding-right: var(--space-xs);
        height: 32px;
        transition:
            transform 0.2s ease-in-out,
            opacity 0.2s ease-in-out;
    }
    .popout_9Aa-7R .trailing_3zSH5d {
        z-index: 1100;
    }
    
    /* Fix window controls overlapping certain modals */
    #app-mount,
    .modal__F9ieB {
        --custom-viewport-padding: calc(var(--space-40) + var(--custom-app-top-bar-height) + var(--border-thickness));
    }
    .layerContainer_VVADeK .carouselModal_7QK1F9 {
        margin-top: var(--custom-viewport-padding);
    }
    /* Move window controls when mod view is open */
    #app-mount:has(> .appAsidePanelWrapper_YRXZu0 > div > .app_YRXZu0 .base_pog62O > .content_pog62O > .page_pog62O > div > :is(.guildSidebar_z_gUBg, .sidebarContainer_MLLsfk)) .trailing_3zSH5d {
        right: calc(var(--gap) + var(--border-thickness) + 480px);
    }
    .page_pog62O div[style='width: 480px;'] {
        min-width: 480px;
    }
    .winButtons_3zSH5d {
        padding: 0;
    }
    .winButton_3zSH5d {
        height: calc(var(--window-control-size) * 2);
    }
    .winButtons_3zSH5d::before {
        height: 16px;
        width: var(--space-xs);
        box-sizing: border-box;
        margin: 0;
    }
    .toolbar_ybUK7Z {
        padding-right: var(--top-bar-right-margin);
    }
    /* Remove unused space when thread or VC chat is open */
    .page_pog62O:has(> div > .chatLayerWrapper_FrbQJp) .chat_z_gUBg.threadSidebarOpen_z_gUBg .toolbar_ybUK7Z,
    .video_hbKzX7.sidebarOpen_hbKzX7 .toolbar_ybUK7Z {
        padding-right: 0;
    }
    .navBarContent_jHfUxk,
    .headerBarContent_tSk_LE {
        padding-right: var(--top-bar-right-margin);
    }
    .headerBar_Y0eJLL {
        padding-right: calc(var(--top-bar-right-margin) + var(--space-sm));
    }
    .searchFloating_B1ffsk {
        right: calc(var(--top-bar-right-margin) + var(--space-sm));
    }
    .inviteToolbar_zrUwGA {
        padding-right: 0;
    }
    .chat_z_gUBg > .layerContainer_VVADeK {
        z-index: 999;
    }

    /* Adjust top bar positioning when notice is present */
    .base_pog62O:has(> :is(.notice_Q02kKo, .notice_6g5Jai)),
    .base_pog62O:has(> #bd-notices > .bd-notice) {
        > .bar_3zSH5d > .trailing_3zSH5d {
            top: calc(var(--top-bar-height) + 8px + 40px + var(--gap) + var(--border-thickness));
        }
    }

    /* Fix header icons and window controls overlap */
    .base_pog62O {
        /* Supports up to 6 buttons */
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(1)) {
            --button-count: 1;
        }
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(2)) {
            --button-count: 2;
        }
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(3)) {
            --button-count: 3;
        }
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(4)) {
            --button-count: 4;
        }
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(5)) {
            --button-count: 5;
        }
        &:has(> .bar_3zSH5d > .trailing_3zSH5d > div:not(.winButtons_3zSH5d):nth-of-type(6)) {
            --button-count: 6;
        }

        &:has(> .bar_3zSH5d > .trailing_3zSH5d > .winButtons_3zSH5d) {
            --top-bar-right-margin: calc(32px * var(--button-count) + (var(--button-count) + 2) * var(--space-xs) + 6 * var(--window-control-size) + var(--window-controls-padding));
        }

        /* Apply fixed 32x32 size for titlebar icons */
        .trailing_3zSH5d {
            > div:not(.winButtons_3zSH5d),
            div.clickable_fErCLM {
                width: 32px !important;
                height: 32px !important;
                display: flex;
                justify-content: center;
                align-items: center;

                svg {
                    width: 20px;
                    height: 20px;
                }
            }
        }
    }
    /* Mac / Vesktop users */
    .base_pog62O {
        --top-bar-right-margin: calc(32px * var(--button-count) + var(--button-count) * var(--space-xs));
    }
    /* VC popout */
    .popout_9Aa-7R:has(> .titleBar_9Aa-7R) {
        --top-bar-right-margin: calc((var(--window-control-size) * 6) + var(--window-controls-padding) + var(--space-xs));
    }
    /* Adjust top bar and settings modal in portrait mode */
    @media screen and (max-width: 1080px) {
        #app-mount:has(> .appAsidePanelWrapper_YRXZu0 > div > .contents_qZv3Qq > div > .layerContainer_VVADeK > .layer_C_WHpX [aria-labelledby^="heading"]) {
            .modal__F9ieB {
                padding-top: 0;
            }

            > .bar_3zSH5d .trailing_3zSH5d {
                top: calc(8px + var(--border-thickness));
            }

            .contentHeader_3Rvb29 {
                padding-right: calc(var(--gap) + var(--border-thickness) + var(--space-xs) * 2 + var(--window-controls-padding) + var(--window-control-size) * 6);
            }
        }
    }

    /* Hide trailing in VC wrapper */
    .base_pog62O,
    .popout_9Aa-7R {
        &:has(:is(& > .content_pog62O > .page_pog62O .chat_z_gUBg, & > .content_9Aa-7R .root) > .video_hbKzX7:not(.sidebarOpen_hbKzX7) .callContainer_hbKzX7 > .root_rTsZa_.idle_rTsZa_)
            .trailing_3zSH5d {
            transform: translateY(-8px);
            opacity: 0;

            &:hover {
                transform: translateY(0);
                opacity: 1;
            }
        }
    }
}

@property --top-bar-title-position {
    syntax: 'off | hide | left';
    inherits: false;
    initial-value: off;
}

@container body style(--top-bar-title-position: hide) {
    .title_LnjVAX {
        display: none;
    }
}

@container body style(--top-bar-title-position: left) {
    .title_3zSH5d {
        padding-left: var(--gap);
        justify-content: flex-start;
    }
    .title_LnjVAX {
        gap: 4px;
    }
    /* Hide page seek arrows */
    .bar_3zSH5d .backForwardButtons_nS9Yqn {
        opacity: 0;
        pointer-events: none;
    }
}

@property --subtle-top-bar-title {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--subtle-top-bar-title: on) {
    .title_LnjVAX .icon_qqAqr1,
    .title_LnjVAX > svg {
        display: none;
    }
    .title_LnjVAX .text-sm\/medium_RAOoio {
        line-height: 90%;
        font-weight: 700;
        color: var(--text-muted);
    }
}


/* chatbar */
body {
    --chatbar-height: 47px; /* height of the chatbar (52px by default, 47px to align it with the user panel) */

    --custom-channel-textarea-text-area-height: var(--chatbar-height);
}

@property --custom-chatbar {
    syntax: 'off | separated';
    inherits: false;
    initial-value: off;
}

.attachWrapper_7TM4SO {
    padding-top: 0;
    padding-bottom: 0;
    display: flex;
    align-items: center;
    justify-content: center;
}
.icon_kgeBdh {
    padding-top: 0;
    padding-bottom: 0;
}
.attachButton_2x8-Qn {
    display: flex;
    align-items: center;
}

@container body style(--custom-chatbar: separated) {
    .chatContent_z_gUBg {
        background: none;
        border-radius: 0;
        border: none;
        backdrop-filter: none;
    }
    .messagesWrapper_8AE1Qq {
        background-color: var(--background-base-lower);
        border-radius: var(--radius-lg);
        border: var(--border-thickness) solid var(--border-subtle);
        backdrop-filter: var(--panel-backdrop-filter);
        transition: border-color var(--border-hover-transition);
        overflow: hidden;

        &:hover {
            border-color: var(--border-hover);
        }
    }
    .scrollerSpacer_8AE1Qq {
        height: calc(26px + var(--space-xs));
    }
    .scroller_8AE1Qq::-webkit-scrollbar-track {
        margin-bottom: calc(26px);
    }
    .chatContent_z_gUBg:has(> .form_z_gUBg > .typing_U9Tvvz) .messagesWrapper_8AE1Qq::before {
        content: '';
        position: absolute;
        bottom: 0;
        left: 0;
        right: 0;
        background: var(--background-base-lower);
        height: 26px;
        border-radius: 0 0 var(--radius-lg) var(--radius-lg);
        z-index: 2;
    }
    .form_z_gUBg {
        display: flex;
        flex-direction: column;
        padding: 0;
        width: 100%;
        margin-top: 0;
    }
    .typing_U9Tvvz {
        position: absolute;
        order: -1;
        top: calc(-26px + var(--border-thickness) * -1);
        left: calc(var(--border-thickness));
        border-radius: 0 0 0 var(--radius-lg);
        padding: 0 0 0 var(--space-sm);
        height: 26px;
    }
    .channelBottomBarArea_z_gUBg {
        margin-top: var(--gap);
    }
    #app-mount .channelTextArea_z_gUBg {
        margin: 0;
        background-color: var(--background-base-lower);
        border-radius: var(--radius-lg);
        border: var(--border-thickness) solid var(--border-subtle);
        backdrop-filter: var(--panel-backdrop-filter);
        transition: border-color var(--border-hover-transition);

        &:hover {
            border-color: var(--border-hover);
        }
    }
    .stackedBars_2x8-Qn {
        background: none !important;
    }
    .wrapper_ST_Y69 {
        margin: var(--gap) 0 0 0;
        height: var(--chatbar-height);
        padding: 0;
        border-radius: var(--radius-lg);
        border: var(--border-thickness) solid var(--border-subtle);
        background-color: var(--bg-4);
        backdrop-filter: var(--panel-backdrop-filter);
        transition: border-color var(--border-hover-transition);

        &:hover {
            border-color: var(--border-hover);
        }
    }
    /* "This channel is not in your channel list" header */
    .chatHeaderBar_rsucr8 {
        margin: 0px;
        margin-bottom: var(--gap);
        padding-left: 28px;
        border-width: var(--border-thickness);
        border-radius: var(--radius-lg);
        background-color: var(--bg-4);
    }
}


/* dms-button */
body {
    --dms-icon-svg-url: url(''); /* icon svg url. MUST BE A SVG. */
    --dms-icon-svg-size: 90%; /* size of the svg (css mask-size property) */
    --dms-icon-color-before: var(--icon-subtle); /* normal icon color */
    --dms-icon-color-after: var(--white); /* icon color when button is hovered/selected */
    --dms-background-image-url: url(''); /* url of the background image */
    --dms-background-image-size: cover; /* size of the background image (css background-size property) */
    --dms-background-color: linear-gradient(70deg, var(--blue-2), var(--purple-2), var(--red-2)); /* fixed color/gradient (css background property) */
}

@property --custom-dms-icon {
    syntax: 'off | hide | custom';
    inherits: false;
    initial-value: custom;
}

@container body style(--custom-dms-icon: off) {
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR {
        color: var(--dms-icon-color-before);
    }
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home']:hover > .childWrapper_JJ-hgR,
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'].selected_JJ-hgR > .childWrapper_JJ-hgR {
        color: var(--dms-icon-color-after);
    }
}

@container body style(--custom-dms-icon: custom) {
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR > svg {
        display: none;
    }
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR::before {
        content: '';
        display: block;
        position: absolute;
        width: 65%;
        height: 65%;
        background: var(--dms-icon-color-before);
        mask-image: var(--dms-icon-svg-url);
        mask-size: var(--dms-icon-svg-size);
        mask-position: center;
        mask-repeat: no-repeat;
        transition: background-color 0.15s ease-out;
    }
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home']:hover > .childWrapper_JJ-hgR::before {
        transform: rotate(0deg) scale(1);
    }
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home']:hover > .childWrapper_JJ-hgR::before,
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'].selected_JJ-hgR > .childWrapper_JJ-hgR::before {
        background: var(--dms-icon-color-after);
        transform: rotate(-360deg) scale(0.8);
    }

    @container body style(--animations: on) {
        .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] .childWrapper_JJ-hgR::before {
            transition:
                background-color 0.15s ease-out,
                transform var(--dms-icon-svg-transition);
        }
    }
}

@container body style(--custom-dms-icon: hide) {
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR > svg {
        display: none;
    }
}

@property --custom-dms-background {
    syntax: 'off | image | color';
    inherits: false;
    initial-value: off;
}

@container body style(--custom-dms-background: image) {
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR {
        background-image: var(--dms-background-image-url);
        background-color: transparent !important;
        background-size: var(--dms-background-image-size);
        background-position: center;
        background-repeat: no-repeat;
    }
}

@container body style(--custom-dms-background: color) {
    .wrapper_JJ-hgR[data-list-item-id='guildsnav___home'] > .childWrapper_JJ-hgR {
        background: var(--dms-background-color);
    }
}


/* user-panel */
@property --small-user-panel {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--small-user-panel: on) {
    .panels_pog62O /* user panel */ {
        right: 0;
        left: unset;
        width: calc(var(--custom-guild-sidebar-width) - var(--custom-guild-list-width));
    }
    .guilds_pog62O /* server list */ {
        margin-bottom: 0;
    }
}

/* Extra spacing for CallTimer plugin */
.connection_9U6LUN:has(> .inner_9U6LUN .labelWrapper_4LJE6I > a .lineClamp1_MMUIw6 p) {
    padding: calc(var(--custom-guild-list-padding) - var(--custom-panels-spacing) + 4px) 0;
}


/* window-controls */
body {
    --window-control-size: 14px;
    --window-controls-padding: calc(var(--gap) - (var(--window-control-size) / 2) + 1px);
}

.winButtons_3zSH5d {
    padding-right: var(--window-controls-padding);
}

@property --custom-window-controls {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@container body style(--custom-window-controls: on) {
    .winButtons_3zSH5d {
        gap: 0;
    }
    .winButton_3zSH5d > svg {
        display: none;
    }
    .winButton_3zSH5d {
        background: none !important;
        width: calc(var(--window-control-size) * 2);
        height: var(--custom-app-top-bar-height);
    }
    .winButton_3zSH5d::after {
        display: block;
        content: '';
        height: var(--window-control-size);
        width: var(--window-control-size);
        border-radius: 50%;
    }
    .winButton_3zSH5d:hover::after {
        filter: brightness(0.7);
    }
    .winButton_3zSH5d:active::after {
        transform: scale(0.9);
    }
    .winButtonClose_3zSH5d::after {
        background-color: var(--dnd) !important;
    }
    .winButtonMinMax_3zSH5d:nth-child(1)::after {
        background-color: var(--idle) !important;
    }
    .winButtonMinMax_3zSH5d:nth-child(2)::after {
        background-color: var(--online) !important;
    }
}

@container body style(--custom-window-controls: off) and style(--top-bar-button-position: titlebar) {
    .winButton_3zSH5d {
        width: calc(var(--window-control-size) * 2);
        height: calc(var(--window-control-size) * 2);
    }
    .winButtons_3zSH5d {
        gap: 0;
    }
}


/* transparency/blur */
@property --panel-blur {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--panel-blur: on) {
    #app-mount {
        --panel-backdrop-filter: blur(var(--blur-amount));
    }

    .popover_DpHsW6.popover_DpHsW6 /* message hover quick action bar */,
    .tooltip_3_v8qp /* tooltip class 1 */,
    .contentWrapper_58b0l2 /* emoji/gif panel */,
    .root__KoJTP /* modals like invite */,
    .outer_P1YEjQ.user-profile-popout:not(.custom-theme-background) /* small profile popup */,
    .autocomplete_rg6La1 /* autocomplete */,
    .container_cbVzxY /* search suggestions */,
    .messagesPopoutWrap_6bgemo /* inbox */,
    .popout_j5xNzb /* channel hover popout */,
    .bar_t1P8Sn /* channel list new unreads bar */,
    .orbWalletContainer_hSuDqh /* orb wallet container */ {
        background: var(--bg-floating);
        backdrop-filter: var(--panel-backdrop-filter);
    }

    /* Tooltip class 2 */
    .tooltipLayer_ZDdyhE > div {
        border-radius: var(--radius-sm);
        backdrop-filter: var(--panel-backdrop-filter);

        .tooltip_ZDdyhE {
            background: var(--bg-floating);
        }
    }

    /* Context menus */
    .menu_M3qk4j {
        background: var(--bg-floating);

        /* Fix menu positioning by applying pseudo element */
        &::before {
            --size: calc(100% - 1px);
            
            content: '';
            position: absolute;
            width: var(--size);
            height: var(--size);
            border-radius: inherit;
            backdrop-filter: var(--panel-backdrop-filter);
            z-index: -1;
        }
    }
    .submenuPaddingContainer_M3qk4j > .menu_M3qk4j::before {
        width: calc(var(--size) - 16px);
    }
    .submenuPaddingContainer_nitlyF > .menu_M3qk4j::before {
        width: calc(var(--size) - 24px);
    }
}

@property --transparency-tweaks {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--transparency-tweaks: on) {
    .children_ybUK7Z:after {
        display: none;
    }
    .chatGradient_8AE1Qq {
        display: none;
    }
    .form_z_gUBg {
        margin-top: 0;
    }
}

@property --remove-bg-layer {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--remove-bg-layer: on) {
    .bg_Fd0FEH {
        background: transparent !important;
    }
}


/* background-image */
body {
    --background-image-url: url('');
}

@property --background-image {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--background-image: on) {
    #app-mount .bg_Fd0FEH {
        background: var(--background-image-url);
        background-size: cover;
        background-position: center;
    }
}


/* animations */
body {
    --list-item-transition: 0.2s ease; /* transition for list items */
    --dms-icon-svg-transition: 0.4s ease; /* transition for the dms icon */
}

@property --animations {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@container body style(--animations: on) {
    /* list hover animations */
    .wrapper_TNyK-N .link_TNyK-N /* channels */,
        .container_J1Adu_ /* members */,
        .channel_zln_tS /* dms */,
        .side_6zZYhF .item_6zZYhF /* settings */ {
        transition: margin-left var(--list-item-transition);
        will-change: margin-left;
    }
    .wrapper_TNyK-N:hover .link_TNyK-N,
    .side_6zZYhF .item_6zZYhF:hover {
        margin-left: 10px;
    }
    .container_J1Adu_:hover,
    .channel_zln_tS:hover {
        margin-left: 18px;
    }
    /* list hover channel dot */
    .unread_TNyK-N {
        border-radius: 50%;
        width: 8px;
        height: 8px;
        margin-left: -4px;
        transition: var(--list-item-transition);
        will-change: margin-left;
    }
    .wrapper_TNyK-N:hover .unread_TNyK-N {
        margin-left: 4px;
    }
    .typeThread_TNyK-N .unread_TNyK-N {
        margin-left: -8px;
    }
    .wrapper_TNyK-N.typeThread_TNyK-N:hover .unread_TNyK-N {
        margin-left: 0px;
    }
}


/* ===== komponen system24 (adaptasi MIT) =====
body {
    --label-color: var(--text-muted);
    --label-hover-color: var(--brand-360);
    --label-font-weight: 500;
}

@property --panel-labels {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@container body style(--panel-labels: on) {
    .guilds_pog62O,
    .panels_pog62O,
    .sidebarList_pog62O,
    .subtitleContainer_z_gUBg,
    .messagesWrapper_8AE1Qq,
    .channelTextArea_z_gUBg,
    .content_z_gUBg > .membersWrap_86es0b,
    .container_86es0b,
    .container_zrUwGA > .container_ybUK7Z,
    .peopleColumn_zrUwGA,
    .nowPlayingColumn_zrUwGA,
    .container_FrbQJp > .container_ybUK7Z,
    .callContainer_hbKzX7 {
        &::after {
            display: block;
            color: var(--label-color);
            font-weight: var(--label-font-weight);
            position: absolute;
            top: -10px;
            left: 8px;
            background-color: var(--background-base-low);
            padding: 0 4px;
            z-index: 100;
            font-size: 16px;
            transition: color var(--border-hover-transition);
        }

        &:hover::after {
            color: var(--label-hover-color);
        }
    }

    .guilds_pog62O::after {
        content: 'nav';
    }
    .panels_pog62O::after {
        content: 'user';
    }
    .sidebarList_pog62O::after {
        content: 'channels';
    }
    .subtitleContainer_z_gUBg::after {
        content: 'channel';
    }
    .messagesWrapper_8AE1Qq::after {
        content: 'chat';
    }
    .channelTextArea_z_gUBg::after {
        content: 'input';
    }
    .container_86es0b::after,
    .content_z_gUBg > .membersWrap_86es0b::after {
        content: 'members';
    }
    .container_zrUwGA > .container_ybUK7Z:after {
        content: 'friends';
    }
    .peopleColumn_zrUwGA::after {
        content: 'list';
    }
    .nowPlayingColumn_zrUwGA::after {
        content: 'activity';
    }
    .container_FrbQJp > .container_ybUK7Z::after {
        content: 'thread';
    }
    .callContainer_hbKzX7::after {
        content: 'vc';
    }

    .content_z_gUBg > .membersWrap_86es0b,
    .panels_pog62O,
    .sidebar_pog62O,
    .sidebarList_pog62O,
    .chat_z_gUBg,
    .page_pog62O,
    .channelTextArea_z_gUBg,
    .container_zrUwGA,
    .container_86es0b,
    .guilds_pog62O,
    .peopleColumn_zrUwGA,
    .tabBody_zrUwGA,
    .container_FrbQJp,
    .chatContent_z_gUBg,
    .messagesWrapper_8AE1Qq {
        overflow: visible !important;
    }
    .page_pog62O,
    .tabBody_zrUwGA {
        min-height: 0;
    }
    .peopleColumn_zrUwGA {
        min-width: 0;
    }
    .sidebarList_pog62O,
    .container_86es0b,
    .peopleColumn_zrUwGA,
    .nowPlayingColumn_zrUwGA,
    .messagesWrapper_8AE1Qq,
    .channelTextArea_z_gUBg {
        position: relative;
    }

    .scroller_8AE1Qq {
        top: 8px;
    }
    .membersWrap_86es0b {
        height: calc(100% - 8px);
    }

    .scroller_5dqHTG {
        padding-top: calc(var(--custom-guild-list-padding) - 8px);
    }

    .animatedContainer_XH4OpX,
    .headerGlass_XH4OpX {
        top: 8px;
        left: 8px;
        right: 8px;
        width: auto;
    }
    .header_XH4OpX {
        margin: 0 8px;
    }
    .container_H5ozaj {
        overflow: hidden;
    }

    .headerEllipseForeground_XH4OpX {
        display: none;
    }

    .callContainer_hbKzX7 {
        padding: 8px;
    }

    .messagesWrapper_8AE1Qq {
        mask: none !important;
    }

    /* hide double label in dm vc */
    .topControls_rTsZa_.controlSection_rTsZa_ .subtitleContainer_z_gUBg::after {
        display: none;
    }

    /* reduce padding and realign top row in vc */
    .headerBar_neq5ug.container_ybUK7Z {
        padding: 0px 0px 12px 0px;
        min-height: 0px;
        height: 46px;
    }
    .videoControls_rTsZa_ {
        padding: 0 8px 8px;
    }
    .headerWrapper_hbKzX7 {
        margin: 0;
    }
}

@property --ascii-titles {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@container body style(--ascii-titles: on) {
    h3[data-text-variant='heading-xxl/extrabold'] {
        font-family: 'MesloLGS Nerd Font Mono', monospace;
        font-size: 50px;
        font-weight: 400;
    }
}

@property --ascii-loader {
    syntax: 'off | system24 | cats';
    inherits: false;
    initial-value: system24;
}

@container body style(--ascii-loader: system24) {
    .content_oDjP9R {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 20px;
    }
    .content_oDjP9R > .spinner_oDjP9R {
        display: none;
    }
    .content_oDjP9R::before {
        display: block;
        content: '                    __                ___  __ __\A    _______  _______/ /____  ____ ___ |__ \\/ // /\A   / ___/ / / / ___/ __/ _ \\/ __ `__ \\__/ / // /_\A  (__  ) /_/ (__  ) /_/  __/ / / / / / __/__  __/\A/____/\\__, /____/\\__/\\___/_/ /_/ /_/____/ /_/   \A      /____/                                     ';
        font-size: 18px;
        font-family: monospace;
        white-space: pre;
        line-height: 1.2;
        background: linear-gradient(to right, var(--brand-360) 0%, var(--background-accent) 25%, var(--background-accent) 75%, var(--brand-360) 100%);
        -webkit-background-clip: text;
        background-clip: text;
        -webkit-text-fill-color: transparent;
        background-size: 200% auto;
        animation: textShine 1.5s linear infinite reverse;
    }
    .text_oDjP9R {
        position: static;
    }

    @keyframes textShine {
        0% {
            background-position: 0% 50%;
        }
        50% {
            background-position: 100% 50%;
        }
        50.0001% {
            background-position: -100%, 50%;
        }
        100% {
            background-position: 0% 50%;
        }
    }
}


@property --custom-spotify-bar {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@container body style(--custom-spotify-bar: on) {
    /* text-like spotify progress bar */
    .slider_p3RiOL {
        --bar-size: 22px !important;
    }
    #vc-spotify-progress-bar {
        margin: 8px 0 0 0;
    }
    .vc-spotify-button-row {
        margin-top: 8px;
    }
    #app-mount #vc-spotify-progress-bar .bar_p3RiOL {
        height: 22px !important;
        top: 0 !important;
        background-color: var(--background-surface-high);
    }
    #vc-spotify-progress-bar .barFill_p3RiOL {
        border: none;
    }
    #app-mount #vc-spotify-progress-bar .track_p3RiOL:hover {
        cursor: col-resize;
    }
    #vc-spotify-progress-bar .vc-spotify-time-left,
    #vc-spotify-progress-bar .vc-spotify-time-right {
        z-index: 1;
        top: 0;
        margin-top: 0;
        mix-blend-mode: difference;
        font-size: 16px;
        line-height: 22px;
        pointer-events: none;
    }
    #vc-spotify-progress-bar .vc-spotify-time-left {
        left: 6px;
    }
    #vc-spotify-progress-bar .vc-spotify-time-right {
        right: 6px;
    }
    #vc-spotify-progress-bar .grabber_p3RiOL {
        visibility: hidden;
    }
}

@property --unrounding {
    syntax: 'off | on';
    inherits: false;
    initial-value: on;
}

@property --round-pfp {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@property --remove-pfp-decor {
    syntax: 'off | on';
    inherits: false;
    initial-value: off;
}

@container body style(--unrounding: on) {
    *::before,
    *::after,
    /* Exclude avatar wrapper so that --round-pfp has full control */
    *:not(.wrapper_XpIUHy):not(.container_pfDcF-):not(.avatar_2i8Bfm):not(.replyAvatar_2i8Bfm) {
        border-radius: 0 !important;
        --radius-none: 0px !important;
        --radius-xs: 0px !important;
        --radius-sm: 0px !important;
        --radius-md: 0px !important;
        --radius-lg: 0px !important;
        --radius-xl: 0px !important;
        --radius-xxl: 0px !important;
        --radius-round: 0px !important;
    }

    /* Server icons */
    .svg_hqZPsU > mask {
        display: none;
    }

    .svg_SZ8p4i.imageContainer_1AI0dL > foreignObject {
        mask: none;
    }

    .wrapper_XpIUHy,
    .container_pfDcF- {
        --online-2: #43a25a;
        --dnd-2: #d83a41;
        --idle-2: #ca9654;
        --offline-2: #82838b;
        --streaming-2: #9147ff;
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g > rect)::after,
    .container_pfDcF-:has(> .mask_PlwcO5 .status_PlwcO5)::after {
        content: '';
        display: block;
        position: absolute;
        height: 8px;
        width: 8px;
        bottom: -4px;
        right: -4px;
        border: 2px solid var(--background-base-lower);
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g rect[fill='#45a366'])::after,
    .container_pfDcF-:has(> .mask_PlwcO5 .status_PlwcO5[style='background-color: rgb(69, 163, 102);'])::after {
        background: var(--online-2) !important;
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g rect[fill='#da3e44'])::after {
        background: var(--dnd-2) !important;
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g rect[fill='#ffc04e'])::after {
        background: var(--idle-2) !important;
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g rect[fill='#84858d'])::after {
        background: var(--offline-2) !important;
    }
    .wrapper_XpIUHy:has(> .svg_XpIUHy > g rect[fill='#9147ff'])::after {
        background: var(--streaming-2);
    }

    .lowerBadge_hqZPsU {
        border: 2px solid var(--background-base-lower);
        bottom: -4px;
        right: -4px;
    }
    .upperBadge_hqZPsU {
        border: 2px solid var(--background-base-lower);
        top: -4px;
        right: -4px;
    }
    .folderGroup_RTMSuZ.isExpanded_RTMSuZ > .stack_TWWX0S {
        overflow: visible !important;
    }

    /* vencord membercount plugin */
    .vc-membercount-online-count circle,
    .vc-membercount-total-count circle {
        display: none !important;
    }
    .vc-membercount-online-count {
        background-color: var(--online) !important;
        height: 12px !important;
        width: 12px !important;
    }
    .vc-membercount-total-count {
        border: 3px solid var(--offline) !important;
        box-sizing: border-box !important;
        height: 12px !important;
        width: 12px !important;
    }

    /* equicord switches */
    .vc-switch-indicator .vc-switch-thumb rect {
        rx: var(--radius-lg) !important;
    }

    ::-webkit-scrollbar-thumb {
        border-radius: 0 !important;
    }

    :is(.vc-switch-slider, .thumb_9AraPt) > rect {
        rx: 0px !important;
    }

    /* sticker panel */
    .assetWrapper_1399Om.assetWrapperMasked_1399Om,
    .inspectedIndicator_5z8c5P {
        -webkit-mask: none;
        mask: none;
    }

    /* context menu radio buttons */
    .radioIndicator_oJuRbG {
        background-color: var(--checkbox-background-default);
        background-image: linear-gradient(var(--white) 0 0);
        background-position: center;
        background-repeat: no-repeat;
        background-size: 0 0;
        border: 1px solid var(--checkbox-border-default);
        box-sizing: border-box;
        transition: background-size 0.25s cubic-bezier(0.35, 1.6, 0.45, 1);
    }
    .radioIndicator_oJuRbG > circle {
        display: none;
    }
    .standaloneRadioIndicator_oJuRbG[data-selected='true'] .radioIndicator_oJuRbG,
    .radioGroupOption_oJuRbG[data-selected='true'] .radioIndicator_oJuRbG {
        background-color: var(--checkbox-background-selected-default);
        background-size: 8px 8px;
        border-color: var(--checkbox-border-selected-default);
    }
}

/* Active only when unrounding is enabled. */
@container body style(--round-pfp: off) and style(--unrounding: on) {
    /* Remove avatar masks to allow square profile pictures. */
    .wrapper_XpIUHy > svg > foreignObject,
    /* Moved here so the avatar mask is only removed for square profile pictures. */
    .svg_XpIUHy > foreignObject,
    .svg_SZ8p4i > foreignObject {
        mask: none !important;
    }

    /* Remove the border radius from reply avatars. */
    .avatar_2i8Bfm,
    .replyAvatar_2i8Bfm {
        border-radius: 0 !important;
    }

    /* Remove the banner cutout since it only fits rounded avatars. */
    .banner_vNEdYY > .banner_s9bWOi {
        --custom-cutout-radius: 0px !important;
    }

    .wrapper_XpIUHy {
        border-radius: 0 !important;
    }

    /* Replace Discord's rounded status indicator with the square variant. */
    .svg_XpIUHy > rect,
    .svg_XpIUHy > circle,
    .svg_XpIUHy > g,
    .svg_XpIUHy rect[mask='url(#:rhi:)'],
    .avatar_TBNqol .status_PlwcO5 {
        display: none;
    }
}

@container body style(--round-pfp: on) and style(--unrounding: on) {
    /* Restore Discord's native status indicator. */
    .wrapper_XpIUHy::after,
    .container_pfDcF-::after {
        content: none !important;
        display: none !important;
    }
}

@container body style(--remove-pfp-decor: on) {
    /* Hide avatar decorations to avoid rounded overlays on square profile pictures. */
    .avatarDecoration_2i8Bfm,
    .avatarDecoration_XpIUHy {
        display: none !important;
    }
}

@container root style(--colors: on) {
    #app-mount .wrapper_XpIUHy,
    #app-mount .container_pfDcF- {
        --online-2: var(--online);
        --dnd-2: var(--dnd);
        --idle-2: var(--idle);
        --offline-2: var(--offline);
        --streaming-2: var(--streaming);
    }
}

/* ===== rice: simetri panel (override lokal terhadap midnight) =====
   Fondasi upstream menelanjangi panel tengah (tabBody tanpa border),
   sehingga Friends dan Active Now terlihat tanpa bingkai. Di sini
   keduanya diberi bingkai yang sama dengan panel kiri. */
.tabBody_zrUwGA {
    background-color: var(--background-base-lower);
    border: var(--border-thickness) solid var(--border-subtle);
    border-radius: var(--radius-lg);
    box-sizing: border-box;
    backdrop-filter: var(--panel-backdrop-filter);
    transition: border-color var(--border-hover-transition);
    padding: var(--gap);
}
.tabBody_zrUwGA:hover {
    border-color: var(--border-hover);
}
.tabBody_zrUwGA > .nowPlayingColumn_zrUwGA {
    margin-left: 0;
}
