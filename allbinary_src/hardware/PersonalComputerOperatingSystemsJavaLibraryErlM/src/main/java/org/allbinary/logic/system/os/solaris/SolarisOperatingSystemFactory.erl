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
% package org.allbinary.logic.system.os.solaris
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.NoOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystems
% import org.allbinary.logic.system.os.SystemProperties
% import org.allbinary.string.CommonStrings

-module('SolarisOperatingSystemFactory').
-allbinary_package('org.allbinary.logic.system.os.solaris').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'SolarisOperatingSystemFactory':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('SolarisOperatingSystemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getOperatingSystemInstance(This) ->
        try
        try
            OperatingSystems = 'OperatingSystems':getInstance(),
            OsName = (fun(Target_N66139) -> (get({Target_N66139, '$class'})):getName(Target_N66139) end)('SystemProperties':getInstance()),
            put({local, operatingSystemInterface}, undefined),
            case ((get({OsName, '$class'})):compareTo(OsName, get({OperatingSystems, 'SOLARIS'})) =:= 0) of
                true ->
                put({local, operatingSystemInterface}, 'SolarisOS':new());
                false ->
                case (get({OperatingSystems, '$class'})):isUnknownSpecificOSAllowed(OperatingSystems) of
                    true ->
                    put({local, operatingSystemInterface}, 'SolarisOS':new());
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Specific Solaris OS Not Supported: ", OsName])})
                end
            end,
            throw({'$return', get({local, operatingSystemInterface})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66423) -> (get({Target_N66423, '$class'})):contains(Target_N66423, get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'GET_INSTANCE'}), E);
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

