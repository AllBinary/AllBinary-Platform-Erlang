%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.logic.java.jar
% import java.io.IOException
% import java.net.URL
% import java.net.URLConnection
% import java.util.jar.JarEntry
% import java.util.jar.JarInputStream

-module('JarUtil').
-allbinary_package('org.allbinary.logic.java.jar').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, jarURL, undefined),
    ok.


new(JarURL) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JarURL),
    This.

'$init'(This, JarURL) ->
    init_fields(This),
        erlang:put({This, jarURL}, JarURL).

show(This) ->
        erlang:put({local, ?MODULE, 'N65806', cache}, array:new(1024, {default, 0})),
        try
            Conn = (fun(Target_N65880) -> (erlang:get({Target_N65880, '$class'})):openConnection(Target_N65880) end)(erlang:get({This, jarURL})),
            Jis = 'JarInputStream':new((erlang:get({Conn, '$class'})):getInputStream(Conn)),
            try (fun Loop() -> case true of true ->
                Entry = (erlang:get({Jis, '$class'})):getNextJarEntry(Jis),
                case (Entry =/= undefined) of
                    true ->
                    case (not (erlang:get({Entry, '$class'})):isDirectory(Entry)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N65806', offset}, 0),
                        erlang:put({local, ?MODULE, 'N65806', i}, 0),
                        (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N65806', i}, (erlang:get({Jis, '$class'})):read(Jis, erlang:get({local, ?MODULE, 'N65806', cache}), erlang:get({local, ?MODULE, 'N65806', offset}), (array:size(erlang:get({local, ?MODULE, 'N65806', cache})) - erlang:get({local, ?MODULE, 'N65806', offset})))), erlang:get({local, ?MODULE, 'N65806', i}) end) =/= (-1)) of true ->
                            erlang:put({local, ?MODULE, 'N65806', offset}, (erlang:get({local, ?MODULE, 'N65806', offset}) + erlang:get({local, ?MODULE, 'N65806', i}))),
                            case (erlang:get({local, ?MODULE, 'N65806', offset}) >= array:size(erlang:get({local, ?MODULE, 'N65806', cache}))) of
                                true ->
                                erlang:put({local, ?MODULE, 'N65806', newcache}, array:new((array:size(erlang:get({local, ?MODULE, 'N65806', cache})) + 1024), {default, 0})),
                                erlang:put({local, ?MODULE, 'N65806', newcache}, allbinary_java:array_copy(erlang:get({local, ?MODULE, 'N65806', cache}), 0, erlang:get({local, ?MODULE, 'N65806', newcache}), 0, array:size(erlang:get({local, ?MODULE, 'N65806', cache})))),
                                erlang:put({local, ?MODULE, 'N65806', cache}, erlang:get({local, ?MODULE, 'N65806', newcache}));
                                false -> ok
                            end,
                            Loop();
                        false -> ok end end)(),
                        erlang:put({local, ?MODULE, 'N65806', tmp}, array:new(erlang:get({local, ?MODULE, 'N65806', offset}), {default, 0})),
                        erlang:put({local, ?MODULE, 'N65806', tmp}, allbinary_java:array_copy(erlang:get({local, ?MODULE, 'N65806', cache}), 0, erlang:get({local, ?MODULE, 'N65806', tmp}), 0, erlang:get({local, ?MODULE, 'N65806', offset}))),
                        io:format("~ts~n", [allbinary_java:to_string((erlang:get({Entry, '$class'})):getName(Entry))]);
                        false -> ok
                    end;
                    false ->
                    throw('$break')
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end
        catch _:Ex when Ex =/= '$break', Ex =/= '$continue', (not is_tuple(Ex) orelse element(1, Ex) =/= '$return') ->
            io:format("~ts~n", [allbinary_java:to_string(Ex)]),
            io:format("~p~n", [Ex])
        end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):show(Target_N66755) end)('JarUtil':new('URL':new("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar"))).

