-module(main).
-import(start, [start/2]).
-import(ring, [ring_main/3]).
-export([start_test/0, ring_test/0]).

start_test() ->
    start(atom, fun() -> io:format("Hello, World!") end),
    start(atom, fun() -> io:format("Hello, World!") end).

ring_test() ->
    {ProcessCount, IterateCount} = {10000, 10000},
    statistics(runtime),
    ring_main(ProcessCount, IterateCount, "Message"),
    {_, Time} = statistics(runtime),
    io:format("runtime: ~p~n", [Time]).
