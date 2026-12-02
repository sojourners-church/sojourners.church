import type { APIRoute } from 'astro';

export const GET: APIRoute = () =>
	new Response(process.env.COMMIT_REF ?? 'local', {
		headers: { 'Content-Type': 'text/plain' },
	});
