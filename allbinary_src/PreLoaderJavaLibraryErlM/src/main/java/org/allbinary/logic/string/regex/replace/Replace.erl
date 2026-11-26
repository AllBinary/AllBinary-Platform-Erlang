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
% package org.allbinary.logic.string.regex.replace
% import java.util.HashMap
% import org.allbinary.J2SEUtil
% import org.allbinary.globals.AppUrlGlobals
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory

-module('Replace').
-allbinary_package('org.allbinary.logic.string.regex.replace').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, j2seUtil}, 'J2SEUtil':getInstance()),
    erlang:put({This, 'REPLACERS_'}, "Replacers: "),
    erlang:put({This, 'ALL'}, "all"),
    erlang:put({This, 'FOUND_KEY'}, "found key total: "),
    allbinary_java:init_field(This, hashMap, undefined),
    ok.


new(Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Key, Value),
    This;
new(Keys, Values) when (is_tuple(Keys) orelse Keys =:= undefined), (is_tuple(Values) orelse Values =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Keys, Values),
    This.

'$init'(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    init_fields(This),
        erlang:put({This, hashMap}, (fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):createHashMap(Target_N66171) end)('StdUtil':getInstance())),
        (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):put(Target_N66200, array:from_list([Key]), array:from_list([Value])) end)(erlang:get({This, hashMap}));
'$init'(This, Keys, Values) when (is_tuple(Keys) orelse Keys =:= undefined), (is_tuple(Values) orelse Values =:= undefined) ->
    init_fields(This),
        erlang:put({This, hashMap}, (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):createHashMap(Target_N66380) end)('StdUtil':getInstance())),
        (fun(Target_N66409) -> (erlang:get({Target_N66409, '$class'})):put(Target_N66409, Keys, Values) end)(erlang:get({This, hashMap})).


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, hashMap}, HashMap).

all(This, Replace) when (is_list(Replace) orelse Replace =:= undefined) ->
        (erlang:get({This, '$class'})):upTo(This, Replace, 'Integer':'MIN_VALUE'()).

upTo(This, Replace, Total) when (is_list(Replace) orelse Replace =:= undefined), is_integer(Total) ->
        erlang:put({local, ?MODULE, 'N66685', replace}, Replace),
        NewStringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N66685', totalNumberOfReplaces}, 0),
        erlang:put({local, ?MODULE, 'N66685', keys}, undefined),
        erlang:put({local, ?MODULE, 'N66685', values}, undefined),
        KeyArray = (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):getHashMapAsArray(Target_N66852, erlang:get({This, hashMap})) end)(erlang:get({This, j2seUtil})),
        Size = array:size(KeyArray),
        lists:foreach(fun(Index2) ->
            erlang:put({local, ?MODULE, 'N66685', keys}, array:get(Index2, KeyArray)),
            erlang:put({local, ?MODULE, 'N66685', values}, (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):get(Target_N67032, erlang:get({local, ?MODULE, 'N66685', keys})) end)(erlang:get({This, hashMap}))),
            erlang:put({local, ?MODULE, 'N66685', foundTotal}, 0),
            erlang:put({local, ?MODULE, 'N66685', index}, 0),
            erlang:put({local, ?MODULE, 'N66685', nextKey}, undefined),
            erlang:put({local, ?MODULE, 'N66685', 'end'}, 0),
            erlang:put({local, ?MODULE, 'N66685', nextSecondKey}, undefined),
            erlang:put({local, ?MODULE, 'N66685', begin2}, 0),
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66685', index}) < string:length(erlang:get({local, ?MODULE, 'N66685', replace}))) of true ->
                Begin = (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):indexOf(Target_N67262, array:get(0, erlang:get({local, ?MODULE, 'N66685', keys})), erlang:get({local, ?MODULE, 'N66685', index})) end)(erlang:get({local, ?MODULE, 'N66685', replace})),
                case (Begin =/= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66685', foundTotal}, erlang:get({local, ?MODULE, 'N66685', foundTotal}) + 1),
                    case ((erlang:get({local, ?MODULE, 'N66685', foundTotal}) rem 100) =:= 0) of
                        true ->
                        io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat([erlang:get({This, 'FOUND_KEY'}), erlang:get({local, ?MODULE, 'N66685', foundTotal})]))]);
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N66685', nextKey}, array:get(0, erlang:get({local, ?MODULE, 'N66685', keys}))),
                    erlang:put({local, ?MODULE, 'N66685', 'end'}, (Begin + string:length(erlang:get({local, ?MODULE, 'N66685', nextKey})))),
                    (erlang:get({NewStringBuffer, '$class'})):delete(NewStringBuffer, 0, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                    (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N66685', replace}), 0, (Begin) - (0))),
                    (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, array:get(0, erlang:get({local, ?MODULE, 'N66685', values}))),
                    erlang:put({local, ?MODULE, 'N66685', index}, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                    (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N66685', replace}), erlang:get({local, ?MODULE, 'N66685', 'end'}), (string:length(erlang:get({local, ?MODULE, 'N66685', replace}))) - (erlang:get({local, ?MODULE, 'N66685', 'end'})))),
                    erlang:put({local, ?MODULE, 'N66685', replace}, (erlang:get({NewStringBuffer, '$class'})):toString(NewStringBuffer)),
                    case (array:size(erlang:get({local, ?MODULE, 'N66685', keys})) > 1) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66685', nextSecondKey}, array:get(1, erlang:get({local, ?MODULE, 'N66685', keys}))),
                        erlang:put({local, ?MODULE, 'N66685', begin2}, (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):indexOf(Target_N67898, erlang:get({local, ?MODULE, 'N66685', nextSecondKey}), erlang:get({local, ?MODULE, 'N66685', index})) end)(erlang:get({local, ?MODULE, 'N66685', replace}))),
                        case (erlang:get({local, ?MODULE, 'N66685', begin2}) =/= (-1)) of
                            true ->
                            End2 = (erlang:get({local, ?MODULE, 'N66685', begin2}) + string:length(erlang:get({local, ?MODULE, 'N66685', nextSecondKey}))),
                            (erlang:get({NewStringBuffer, '$class'})):delete(NewStringBuffer, 0, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                            (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N66685', replace}), 0, (erlang:get({local, ?MODULE, 'N66685', begin2})) - (0))),
                            (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, array:get(1, erlang:get({local, ?MODULE, 'N66685', values}))),
                            erlang:put({local, ?MODULE, 'N66685', index}, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                            (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N66685', replace}), End2, (string:length(erlang:get({local, ?MODULE, 'N66685', replace}))) - (End2))),
                            erlang:put({local, ?MODULE, 'N66685', replace}, (erlang:get({NewStringBuffer, '$class'})):toString(NewStringBuffer));
                            false -> ok
                        end;
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N66685', totalNumberOfReplaces}, erlang:get({local, ?MODULE, 'N66685', totalNumberOfReplaces}) + 1),
                    case ((Total =/= 'Integer':'MIN_VALUE'()) andalso (erlang:get({local, ?MODULE, 'N66685', totalNumberOfReplaces}) >= Total)) of
                        true ->
                        throw('$break');
                        false -> ok
                    end;
                    false ->
                    throw('$break')
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end
        end, lists:seq(0, Size - 1)),
        case (erlang:get({local, ?MODULE, 'N66685', totalNumberOfReplaces}) > 0) of
            true ->
            case (fun(Target_N68513) -> (erlang:get({Target_N68513, '$class'})):contains(Target_N68513, erlang:get({'LogConfigTypeFactory':getInstance(), 'REPLACE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):putF(Target_N68572, allbinary_java:string_concat(["Total Number Of Replaces: ", erlang:get({local, ?MODULE, 'N66685', totalNumberOfReplaces})]), This, erlang:get({This, 'ALL'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66685', replace}).

line(This, Replace) when (is_list(Replace) orelse Replace =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68703', replace}, Replace),
        NewStringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N68703', totalNumberOfReplaces}, 0),
        erlang:put({local, ?MODULE, 'N68703', key}, undefined),
        erlang:put({local, ?MODULE, 'N68703', value}, undefined),
        KeyArray = (fun(Target_N68860) -> (erlang:get({Target_N68860, '$class'})):getHashMapAsArray(Target_N68860, erlang:get({This, hashMap})) end)(erlang:get({This, j2seUtil})),
        Size = array:size(KeyArray),
        lists:foreach(fun(Index2) ->
            erlang:put({local, ?MODULE, 'N68703', key}, array:get(Index2, KeyArray)),
            erlang:put({local, ?MODULE, 'N68703', value}, (fun(Target_N69035) -> (erlang:get({Target_N69035, '$class'})):get(Target_N69035, erlang:get({local, ?MODULE, 'N68703', key})) end)(erlang:get({This, hashMap}))),
            erlang:put({local, ?MODULE, 'N68703', index}, 0),
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68703', index}) < string:length(erlang:get({local, ?MODULE, 'N68703', replace}))) of true ->
                (erlang:get({NewStringBuffer, '$class'})):delete(NewStringBuffer, 0, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                Begin = (fun(Target_N69176) -> (erlang:get({Target_N69176, '$class'})):indexOf(Target_N69176, erlang:get({local, ?MODULE, 'N68703', key}), erlang:get({local, ?MODULE, 'N68703', index})) end)(erlang:get({local, ?MODULE, 'N68703', replace})),
                case (Begin =/= (-1)) of
                    true ->
                    io:format("~ts~n", [allbinary_java:to_string(erlang:get({This, 'FOUND_KEY'}))]),
                    End = ((fun(Target_N69327) -> (erlang:get({Target_N69327, '$class'})):indexOf(Target_N69327, $\n, (Begin + string:length(erlang:get({local, ?MODULE, 'N68703', key})))) end)(erlang:get({local, ?MODULE, 'N68703', replace})) + 1),
                    case (End >= 0) of
                        true ->
                        (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N68703', replace}), 0, (Begin) - (0))),
                        erlang:put({local, ?MODULE, 'N68703', index}, (erlang:get({NewStringBuffer, '$class'})):length(NewStringBuffer)),
                        (erlang:get({NewStringBuffer, '$class'})):append(NewStringBuffer, string:slice(erlang:get({local, ?MODULE, 'N68703', replace}), End, (string:length(erlang:get({local, ?MODULE, 'N68703', replace}))) - (End))),
                        erlang:put({local, ?MODULE, 'N68703', replace}, (erlang:get({NewStringBuffer, '$class'})):toString(NewStringBuffer)),
                        erlang:put({local, ?MODULE, 'N68703', totalNumberOfReplaces}, erlang:get({local, ?MODULE, 'N68703', totalNumberOfReplaces}) + 1);
                        false -> ok
                    end;
                    false ->
                    throw('$break')
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N69735) -> (erlang:get({Target_N69735, '$class'})):contains(Target_N69735, erlang:get({'LogConfigTypeFactory':getInstance(), 'REPLACE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):putF(Target_N69794, allbinary_java:string_concat(["Total Number Of Replaces: ", erlang:get({local, ?MODULE, 'N68703', totalNumberOfReplaces})]), This, erlang:get({This, 'ALL'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68703', replace}).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            StringUtil = 'StringUtil':getInstance(),
            AppUrlGlobals = 'AppUrlGlobals':new(),
            (erlang:get({AppUrlGlobals, '$class'})):setWebappPath(AppUrlGlobals, "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools"),
            'URLGLOBALS':init(AppUrlGlobals),
            erlang:put({local, ?MODULE, 'N69909', testString}, "\"super gun\" big tank \"goodgunriflegun"),
            Replace = 'Replace':new("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"),
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["Old String: ", erlang:get({local, ?MODULE, 'N69909', testString})]))]),
            erlang:put({local, ?MODULE, 'N69909', testString}, (erlang:get({Replace, '$class'})):all(Replace, erlang:get({local, ?MODULE, 'N69909', testString}))),
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["New String: ", erlang:get({local, ?MODULE, 'N69909', testString})]))]),
            ReplaceCat = 'Replace':new("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", erlang:get({StringUtil, 'EMPTY_STRING'})),
            erlang:put({local, ?MODULE, 'N69909', testString}, (erlang:get({ReplaceCat, '$class'})):all(ReplaceCat, erlang:get({local, ?MODULE, 'N69909', testString}))),
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["New String: ", erlang:get({local, ?MODULE, 'N69909', testString})]))])
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

