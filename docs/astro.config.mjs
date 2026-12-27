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
					label: 'Keybindings',
					items: [{ autogenerate: { directory: 'keybindings' } }],
				},
				{
					label: 'Secrets',
					items: [{ autogenerate: { directory: 'secrets' } }],
				},		
				{
					label: 'CLI',
					items: [{ autogenerate: { directory: 'cli' } }],
				},
				{
					label: 'Voice',
					items: [{ autogenerate: { directory: 'voice' } }],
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
					label: 'Option reference',
					items: [{ autogenerate: { directory: 'reference/options' } }],
				},

				{
					label: 'dotfiles',
					items: [
						{ autogenerate: { directory: 'dotfiles' } },
						{ label: 'Changelog', link: `${repo}/blob/${branch}/CHANGELOG.md`, attrs: { target: '_blank' } },
					],
				},
			],
		}),
	],
});
