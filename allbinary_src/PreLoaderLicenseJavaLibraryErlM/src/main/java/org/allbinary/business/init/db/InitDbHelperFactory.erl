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
% package org.allbinary.business.init.db
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('InitDbHelperFactory').
-allbinary_package('org.allbinary.business.init.db').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "org.allbinary.business.installer.InitDbCrypted"),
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

% throws LicensingException
getInstance(AbeClientInformation, DatabaseConnectionInfoInterface) ->
        erlang:put({local, ?MODULE, 'N65767', params}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65767', classes}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65767', classes}, array:set(0, 'DatabaseConnectionInfoInterface', erlang:get({local, ?MODULE, 'N65767', classes}))),
        erlang:put({local, ?MODULE, 'N65767', params}, array:set(0, DatabaseConnectionInfoInterface, erlang:get({local, ?MODULE, 'N65767', params}))),
        AnyType = (fun(Target_N65986) -> (erlang:get({Target_N65986, '$class'})):getInstance(Target_N65986, AbeClientInformation, erlang:get(allbinary_java:static_key('InitDbHelperFactory', 'CLASSNAME')), erlang:get({local, ?MODULE, 'N65767', classes}), erlang:get({local, ?MODULE, 'N65767', params})) end)('AbeFactory':getInstance()),
        AnyType.

% throws LicensingException
getInstance(AbeClientInformation) ->
        AnyType = (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):getInstance(Target_N66177, AbeClientInformation, erlang:get(allbinary_java:static_key('InitDbHelperFactory', 'CLASSNAME')), undefined, undefined) end)('AbeFactory':getInstance()),
        AnyType.

