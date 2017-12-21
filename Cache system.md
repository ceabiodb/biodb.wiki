Cache system
============

The cache system is handled by the `BiodbCache` class.

It can be turned off through the 'cache.system' configuration variable (see [Configuration](Configuration)).

It allows you to speed requests to databases by caching (write on disk) results of previous requests.
Several types of caching are handled by the cache system:

 * The download of whole databases. Some databases (like miRBase) require the download of all their data in order to be accessible by biodb. If you turn off this feature or turn off the whole cache system, those databases won't be accessible.
 * The download of entries. Entries will be saved individually
 * The results of all requests.
