# "lore-hello" Example

Example project to help verify the ability to:

- Clone sources from a [Lore][lore] VCS.

## Notables

Start a Lore instance:

```console
$ cd support/
$ docker compose up --build --detach --force-recreate
$ ./setup-example-project.sh
```

If needed, sanity check access:

```shell
curl -i http://127.0.0.1:41339/health_check
```

When done:

```shell
docker compose down
```


[lore]: https://lore.org/
