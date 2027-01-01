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
			logo: { src: './src/assets/profile.png', alt: 'QuackHack profile' },
			favicon: '/favicon.png',
			social: [{ icon: 'github', label: 'GitHub', href: repo }],
			editLink: { baseUrl: `${repo}/edit/${branch}/docs/` },
			customCss: ['./src/styles/custom.css'],
			lastUpdated: true,
			sidebar: [
				{
					label: 'Add new host',
					collapsed: true,
					items: [{ autogenerate: { directory: 'new-host', collapsed: true } }],
				},
				{
					label: 'View machines',
					collapsed: true,
					items: [{ autogenerate: { directory: 'hosts', collapsed: true } }],
				},
				{
					label: 'Desktop',
					collapsed: true,
					items: [{ autogenerate: { directory: 'desktop', collapsed: true } }],
				},
				{
					label: 'Keybindings',
					collapsed: true,
					items: [{ autogenerate: { directory: 'keybindings', collapsed: true } }],
				},
				{
                     label: 'CLI',
                     collapsed: true,
                     items: [
                         { label: 'View all commands', link: '/cli/index' },
                     ],
				},
				{
                     label: 'Voice',
                     collapsed: true,
                     items: [
                         { label: 'View all voice commands', link: '/voice/index' },
                     ],
				},
				{
					label: 'Home Directory',
					collapsed: true,
					items: [{ autogenerate: { directory: 'home-management', collapsed: true } }],
				},
				{
					label: 'Home Automation',
					collapsed: true,
					items: [{ autogenerate: { directory: 'home-automations', collapsed: true } }],
				},
				{
					label: 'Secrets',
					collapsed: true,
					items: [{ autogenerate: { directory: 'secrets', collapsed: true } }],
				},
				{
					label: 'Tests',
					collapsed: true,
					items: [{ autogenerate: { directory: 'tests', collapsed: true } }],
				},
				{
					label: 'Workflows',
					collapsed: true,
					items: [{ autogenerate: { directory: 'workflows', collapsed: true } }],
				},
				{
					label: 'Packages',
					collapsed: true,
					items: [{ autogenerate: { directory: 'packages', collapsed: true } }],
				},
				{
					label: 'Modules',
					items: [
						{ label: 'Hardware',       items: [{ autogenerate: { directory: 'modules/hardware', collapsed: true } }] },
						{ label: 'System',         items: [{ autogenerate: { directory: 'modules/system', collapsed: true } }] },
						{ label: 'Networking',     items: [{ autogenerate: { directory: 'modules/networking', collapsed: true } }] },
						{ label: 'Services',       items: [{ autogenerate: { directory: 'modules/services', collapsed: true } }] },
						{ label: 'Programs',       items: [{ autogenerate: { directory: 'modules/programs', collapsed: true } }] },
						{ label: 'Virtualisation', items: [{ autogenerate: { directory: 'modules/virtualisation', collapsed: true } }] },
					],
				},
				
				
				{
					label: 'Option reference',
					collapsed: true,
					items: [{ autogenerate: { directory: 'reference/options', collapsed: true } }],
				},
			],
		}),
	],
});
