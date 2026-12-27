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
			title: 'QuackHack-McBLindy dotfiles',
			description:
				'Configuration flake for life.',
			logo: { src: './src/assets/profile.png', alt: 'dotfiles' },
			favicon: '/favicon.png',
			social: [{ icon: 'github', label: 'GitHub', href: repo }],
			editLink: { baseUrl: `${repo}/edit/${branch}/wiki/` },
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
					label: 'Option reference',
					items: [{ autogenerate: { directory: 'reference/options' } }],
				},
				{
					label: 'keybindings',
					items: [{ autogenerate: { directory: 'keybindings' } }],
				},
				{
					label: 'commands',
					items: [
						{ autogenerate: { directory: 'commands' } },
						{ label: 'Changelog', link: `${repo}/blob/${branch}/CHANGELOG.md`, attrs: { target: '_blank' } },
					],
				},
			],
		}),
	],
});
