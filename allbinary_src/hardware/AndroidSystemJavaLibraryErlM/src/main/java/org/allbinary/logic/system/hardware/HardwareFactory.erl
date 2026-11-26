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
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.hardware.android.AndroidHardware
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystems
% import org.allbinary.string.CommonStrings

-module('HardwareFactory').
-allbinary_package('org.allbinary.logic.system.hardware').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HardwareFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('HardwareFactory', instance)).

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
getInstance(This, Os) ->
        try
        try
            OperatingSystems = 'OperatingSystems':getInstance(),
            case ((fun(Target_N66073) -> (erlang:get({Target_N66073, '$class'})):compareTo(Target_N66073, (erlang:get({Os, '$class'})):getName(Os), erlang:get({OperatingSystems, 'ANDROID'})) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                throw({'$return', 'AndroidHardware':new()});
                false ->
                case ((fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):compareTo(Target_N66139, (erlang:get({Os, '$class'})):getName(Os), erlang:get({OperatingSystems, 'HARMONY'})) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                throw({'$return', 'AndroidHardware':new()});
                false -> ok
            end
            end,
            erlang:error({'Exception', allbinary_java:string_concat(["No Hardware Imp for: ", (erlang:get({Os, '$class'})):getName(Os)])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):put(Target_N66355, "Ignoring Exception Returning NoHardware", This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', 'NoHardware':new()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

