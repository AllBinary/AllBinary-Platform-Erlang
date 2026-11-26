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
% package org.allbinary.logic.communication.log.config
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('LoggingInitInfo').
-allbinary_package('org.allbinary.logic.communication.log.config').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, logConfigInfoList}, undefined),
    erlang:put({?MODULE, hasRead}, false),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
write() ->
        try
            erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

% throws Exception
read() ->
        try
            ok
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

setHasRead(Value) when is_boolean(Value) ->
        erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), Value).

% throws Exception
updateIfNeeded() ->
        case (not erlang:get(allbinary_java:static_key('LoggingInitInfo', hasRead))) of
            true ->
            'LoggingInitInfo':read(),
            erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), true),
            case (erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)) =:= undefined) of
                true ->
                erlang:error({'Exception', "Read Failed"});
                false -> ok
            end;
            false -> ok
        end.

isValid(This) ->
        try
        try
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(LogConfigInfoList) ->
        erlang:put(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList), LogConfigInfoList).

% throws Exception
get() ->
        'LoggingInitInfo':updateIfNeeded(),
        erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)).

% throws Exception
getTypeList() ->
        'LoggingInitInfo':updateIfNeeded(),
        AllLogTypeVector = 'BasicArrayListD':new(),
        Size = (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):size(Target_N66573) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList))),
        lists:foreach(fun(Index) ->
            LogConfigInfo = array:get(Index, erlang:get({erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)), objectArray})),
            LogTypeVector = (erlang:get({LogConfigInfo, '$class'})):getTypeVector(LogConfigInfo),
            case (erlang:get({LogConfigInfo, '$class'})):isEnabled(LogConfigInfo) of
                true ->
                (erlang:get({AllLogTypeVector, '$class'})):addAllList(AllLogTypeVector, LogTypeVector);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        AllLogTypeVector.

% throws Exception
getNumberOfLogConfigs(This) ->
        (fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):size(Target_N66937) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList))).

toString(This) ->
        try
        try
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

