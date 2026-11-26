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
% package org.allbinary.logic.system.hardware
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.string.CommonStrings

-module('SystemHardwareFactory').
-allbinary_package('org.allbinary.logic.system.hardware').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SystemHardwareFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, hardwareInterface}, 'NoHardware':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SystemHardwareFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(This, OperatingSystemInterface) ->
        try
            case (erlang:get({This, hardwareInterface}) =:= 'NoHardware':getInstance()) of
                true ->
                erlang:put({This, hardwareInterface}, (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):getInstance(Target_N66093, OperatingSystemInterface) end)('HardwareFactory':getInstance()));
                false -> ok
            end,
            (fun(Target_N66136) -> (erlang:get({Target_N66136, '$class'})):putF(Target_N66136, "Found Hardware", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):put(Target_N66204, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({This, hardwareInterface}).

static_toString() ->
        SystemHardwareFactory = 'SystemHardwareFactory':getInstance(),
        OsBuffer = 'StringMaker':new(),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, "Hardware Info: \n"),
        case (erlang:get({SystemHardwareFactory, hardwareInterface}) =/= undefined) of
            true ->
            (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):toString(Target_N66596) end)(erlang:get({SystemHardwareFactory, hardwareInterface})));
            false ->
            (erlang:get({OsBuffer, '$class'})):append(OsBuffer, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))
        end,
        (erlang:get({OsBuffer, '$class'})):toString(OsBuffer).

