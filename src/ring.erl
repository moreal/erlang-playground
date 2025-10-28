-module(ring).
-export([ring_main/3]).

ring_main(ProcessCount, IterateCount, Message) ->
    Loops = spawn_loop(ProcessCount),
    repeat(IterateCount, fun() -> [Pid ! Message || Pid <- Loops] end).

repeat(0, _) -> ok;
repeat(Count, Fun) ->
    Fun(),
    repeat(Count - 1, Fun).

repeat_list(0, _) -> [];
repeat_list(Count, Fun) -> [Fun() | repeat_list(Count - 1, Fun)].

spawn_loop(0) -> [];
spawn_loop(ProcessCount) -> repeat_list(ProcessCount, fun() -> spawn(fun loop/0) end).

loop() ->
    receive
        % Msg -> io:format("[~p] received '~p' message.~n", [self(), Msg]), loop()
        _ -> loop()
    end.
