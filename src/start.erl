-module(start).
-export([start/2]).

start(AnAtom, Fun) ->
    Pid = spawn(Fun),
    try register(AnAtom, Pid) of
        true -> {ok, Pid}
    catch
        error:badarg -> io:format("Error: '~p' atom already registered~n", [AnAtom]), {error, already_registered}
    end,
    Pid.
