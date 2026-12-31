// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import { repo, branch, site, base } from './site.config.mjs';

// https://astro.build/config
export default defineConfig({
	site,
	base,
	integrations: [
		starlight({
			title: 'dotfiles',
			description: 'Declarative NixOS configuration for multiple machines.',
			logo: { src: './src/assets/profile.png', alt: 'QuackHack duck mascot' },
			favicon: '/favicon.png',
			social: [{ icon: 'github', label: 'GitHub', href: repo }],
			editLink: { baseUrl: `${repo}/edit/${branch}/docs/` },
			customCss: ['./src/styles/custom.css'],
			lastUpdated: true,
			sidebar: [
				{
					label: 'Add new host',
					items: [{ autogenerate: { directory: 'new-host' } }],
				},
				{
					label: 'View machines',
					items: [{ autogenerate: { directory: 'hosts' } }],
				},
				{
					label: 'Hyprland / QuickShell',
					items: [{ autogenerate: { directory: 'desktop' } }],
				},
				{
					label: 'Keybindings',
					items: [{ autogenerate: { directory: 'keybindings' } }],
				},
				{
                     label: 'CLI',
                     items: [
                         { label: 'View all commands', link: '/cli/index' },
                     ],
				},
				{
                     label: 'Voice',
                     items: [
                         { label: 'View all voice commands', link: '/voice/index' },
                     ],
				},
				{
					label: 'Home Directory',
					items: [{ autogenerate: { directory: 'home-management' } }],
				},				
				{
					label: 'Secrets',
					items: [{ autogenerate: { directory: 'secrets' } }],
				},
				{
					label: 'Tests',
					items: [{ autogenerate: { directory: 'tests' } }],
				},
				{
					label: 'Workflows',
					items: [{ autogenerate: { directory: 'workflows' } }],
				},
				{
					label: 'Packages',
					items: [{ autogenerate: { directory: 'packages' } }],
				},
				{
					label: 'Modules',
					items: [
						{ label: 'Hardware',       items: [{ autogenerate: { directory: 'modules/hardware' } }] },
						{ label: 'System',         items: [{ autogenerate: { directory: 'modules/system' } }] },
						{ label: 'Networking',     items: [{ autogenerate: { directory: 'modules/networking' } }] },
						{ label: 'Services',       items: [{ autogenerate: { directory: 'modules/services' } }] },
						{ label: 'Programs',       items: [{ autogenerate: { directory: 'modules/programs' } }] },
						{ label: 'Virtualisation', items: [{ autogenerate: { directory: 'modules/virtualisation' } }] },
					],
				},
				
				
				{
					label: 'Option reference',
					items: [{ autogenerate: { directory: 'reference/options' } }],
				},
			],
		}),
	],
});
