import { PageProps as InertiaPageProps } from '@inertiajs/core';

export interface User {
    id: number;
    name: string;
    email: string;
    email_verified_at?: string;
}

export type PageProps<T extends Record<string, unknown> = Record<string, unknown>> =
    T &
        InertiaPageProps & {
            auth: {
                user: User;
            };
        };

declare global {
    function route(name?: string, params?: unknown, absolute?: boolean): any;
}
