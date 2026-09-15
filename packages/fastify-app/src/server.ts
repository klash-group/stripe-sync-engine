import { FastifyInstance } from 'fastify'
import { Server, IncomingMessage, ServerResponse } from 'node:http'
import { runMigrations } from '@supabase/stripe-sync-engine'
import { createServer } from './app'
import { getConfig } from './utils/config'
import { logger } from './logger'

const main = async () => {
  const app: FastifyInstance<Server, IncomingMessage, ServerResponse> = await createServer({
    loggerInstance: logger,
    disableRequestLogging: true,
    exposeDocs: false,
    requestIdHeader: 'Request-Id',
  })

  const config = getConfig()

  if (!config.disableMigrations) {
    await runMigrations({
      databaseUrl: config.databaseUrl,
      schema: config.schema,
      logger: logger,
      ssl: config.sslConnectionOptions,
    })
    if (config.exitAfterMigrations) {
      process.exit(0)
    }
  } else {
    if (config.exitAfterMigrations) {
      logger.error(
        'invalid configuration. EXIT_AFTER_MIGRATIONS can not be TRUE without setting DISABLE_MIGRATIONS to FALSE'
      )
      process.exit(1)
    }
  }

  // Start the server
  app.listen({ port: Number(config.port), host: '0.0.0.0' }, (err, address) => {
    if (err) {
      logger.error(err)
      process.exit(1)
    }
    logger.info(`Server listening at ${address}`)
  })
}

main()
