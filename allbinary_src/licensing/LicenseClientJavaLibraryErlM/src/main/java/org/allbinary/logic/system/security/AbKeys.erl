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
% package org.allbinary.logic.system.security
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('AbKeys').
-allbinary_package('org.allbinary.logic.system.security').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbKeys':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbKeys', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws LicensingException
getKey(This, AbeClientInformation, KeyName) when (is_list(KeyName) orelse KeyName =:= undefined) ->
        try
        try
            (fun(Target_N65934) -> (erlang:get({Target_N65934, '$class'})):putF(Target_N65934, allbinary_java:string_concat(["Getting Key: ", KeyName]), This, "getKey") end)(erlang:get({This, logUtil})),
            case (((((erlang:get({KeyName, '$class'})):compareTo(KeyName, "DirectX 8") =:= 0) orelse ((erlang:get({KeyName, '$class'})):compareTo(KeyName, "DirectX") =:= 0)) orelse ((erlang:get({KeyName, '$class'})):compareTo(KeyName, "Low Level") =:= 0)) orelse ((erlang:get({KeyName, '$class'})):compareTo(KeyName, "System Drivers") =:= 0)) of
                true ->
                throw({'$return', "Temp For Input Library"});
                false -> ok
            end,
            throw({'$return', (fun(Target_N66154) -> (erlang:get({Target_N66154, '$class'})):getKey(Target_N66154, KeyName) end)((fun(Target_N66161) -> (erlang:get({Target_N66161, '$class'})):getLicenseInstance(Target_N66161, AbeClientInformation) end)('AbeLicenseInterfaceFactory':getInstance()))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

