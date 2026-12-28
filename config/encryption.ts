import env from '#start/env'
import { defineConfig, drivers } from '@adonisjs/core/encryption'

/**
 * The app key is used for encrypting cookies and generating signed URLs.
 *
 * Decryption fails if the key is lost or changed, so keep it secure. The "legacy"
 * driver reads values encrypted by AdonisJS 6.
 */
const encryptionConfig = defineConfig({
  default: 'legacy',
  list: {
    legacy: drivers.legacy({ keys: [env.get('APP_KEY')] }),
  },
})

export default encryptionConfig

declare module '@adonisjs/core/types' {
  export interface EncryptorsList extends InferEncryptors<typeof encryptionConfig> {}
}
