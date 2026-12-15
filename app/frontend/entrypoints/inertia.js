import '@unocss/reset/tailwind.css'
import 'virtual:uno.css'

import { actionCable } from 'inertiax-core/actionCable'
import { createConsumer } from '@rails/actioncable'

import { createInertiaApp } from 'inertiax-svelte'
import Default from '~/layouts/default.svelte'

if (!import.meta.env.SSR) {
  await import('~/lib/flash.js')
}

createInertiaApp({
  live: actionCable({ consumer: () => createConsumer() }),
  pages: "../pages",
  layout: () => Default,
  withApp(app, { ssr }) {
    if (ssr) return;
    import('~/lib/setup.js')
  }
})
