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
% package org.allbinary.logic.system.security.licensing.client
% import org.allbinary.business.init.LicenseInitInfo
% import org.allbinary.business.init.LicenseInitInfoUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.AbeLicenseInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('AbeLicenseClient').
-allbinary_package('org.allbinary.logic.system.security.licensing.client').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'MINSERVERS'}, 3),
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
get(This, AbeClientInformation) ->
        try
        try
            (fun(Target_N66059) -> (erlang:get({Target_N66059, '$class'})):putF(Target_N66059, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            XmlRpcAbeLicenseClient = 'XmlRpcAbeLicenseRetrievalClient':new(AbeClientInformation),
            AbeLicenseInterface = (erlang:get({XmlRpcAbeLicenseClient, '$class'})):get(XmlRpcAbeLicenseClient, undefined),
            LicenseId = (erlang:get({AbeLicenseInterface, '$class'})):getLicenseId(AbeLicenseInterface),
            Servers = (erlang:get({AbeLicenseInterface, '$class'})):getServers(AbeLicenseInterface),
            erlang:put({local, ?MODULE, 'N66040', isNewLicenseId}, false),
            erlang:put({local, ?MODULE, 'N66040', isBetterServerList}, false),
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case ((erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({AbeClientInformation, '$class'})):getLicenseId(AbeClientInformation)) andalso (not (erlang:get({AbeClientInformation, '$class'})):isSameId(AbeClientInformation, LicenseId))) of
                true ->
                erlang:put({local, ?MODULE, 'N66040', isNewLicenseId}, true);
                false -> ok
            end,
            case (((erlang:get({Servers, '$class'})):size(Servers) >= erlang:get({This, 'MINSERVERS'})) andalso (erlang:get({AbeClientInformation, '$class'})):isLargerOrDifferentServerList(AbeClientInformation, Servers)) of
                true ->
                erlang:put({local, ?MODULE, 'N66040', isBetterServerList}, true);
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N66040', isBetterServerList}) orelse erlang:get({local, ?MODULE, 'N66040', isNewLicenseId})) of
                true ->
                InitInfo = (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):read(Target_N66711) end)('LicenseInitInfoUtil':getInstance()),
                (erlang:get({InitInfo, '$class'})):setLicenseId(InitInfo, LicenseId),
                (erlang:get({InitInfo, '$class'})):setServerList(InitInfo, Servers),
                (fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):write(Target_N66816, InitInfo) end)('LicenseInitInfoUtil':getInstance()),
                (erlang:get({AbeClientInformation, '$class'})):init(AbeClientInformation);
                false -> ok
            end,
            (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):putF(Target_N66878, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            throw({'$return', AbeLicenseInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

