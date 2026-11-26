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
% package org.allbinary.logic.system.os
% import org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('OperatingSystemFactory').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OperatingSystemFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, genericOperatingSystem}, erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))),
    erlang:put({This, hasDetected}, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OperatingSystemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getOperatingSystemInstance(This) ->
        CommonStrings = 'CommonStrings':getInstance(),
        try
            SystemProperties = 'SystemProperties':getInstance(),
            OsName = (erlang:get({SystemProperties, '$class'})):getName(SystemProperties),
            case (not erlang:get({This, hasDetected})) of
                true ->
                erlang:put({This, hasDetected}, true),
                case (allbinary_java:index_of(OsName, erlang:get({'OperatingSystems':getInstance(), 'ANDROID'})) >= 0) of
                    true ->
                    (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):putF(Target_N66586, "Found a Android OS", This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
                    erlang:put({This, genericOperatingSystem}, (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getOperatingSystemInstance(Target_N66650) end)('AndroidOperatingSystemFactory':getInstance())),
                    (fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):putF(Target_N66679, (fun(Target_N66699) -> (erlang:get({Target_N66699, '$class'})):toString(Target_N66699) end)((fun(Target_N66706) -> (erlang:get({Target_N66706, '$class'})):append(Target_N66706, (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):toString(Target_N66742) end)(erlang:get({This, genericOperatingSystem}))) end)((fun(Target_N66713) -> (erlang:get({Target_N66713, '$class'})):append(Target_N66713, "Operating System Info: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                    false ->
                    case (allbinary_java:index_of(OsName, erlang:get({'OperatingSystems':getInstance(), 'HARMONY'})) >= 0) of
                    true ->
                    (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):putF(Target_N66371, "Found a Harmony OS", This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
                    erlang:put({This, genericOperatingSystem}, (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):getOperatingSystemInstance(Target_N66435) end)('AndroidOperatingSystemFactory':getInstance())),
                    (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):putF(Target_N66464, (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):toString(Target_N66484) end)((fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):append(Target_N66491, (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):toString(Target_N66527) end)(erlang:get({This, genericOperatingSystem}))) end)((fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):append(Target_N66498, "Operating System Info: ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                    false ->
                    erlang:error({'Exception', (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):toString(Target_N66304) end)((fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):append(Target_N66311, OsName) end)((fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):append(Target_N66318, "OS Not Supported: ") end)('StringMaker':new())))})
                end
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({This, genericOperatingSystem}, erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))),
            (fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):put(Target_N66851, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({This, genericOperatingSystem}).

