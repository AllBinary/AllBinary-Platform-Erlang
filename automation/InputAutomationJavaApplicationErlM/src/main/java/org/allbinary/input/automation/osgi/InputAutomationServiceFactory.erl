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
% package org.allbinary.input.automation.osgi
% import org.osgi.framework.Bundle
% import org.osgi.framework.ServiceFactory
% import org.osgi.framework.ServiceRegistration
% import org.allbinary.input.automation.InputAutomationJFrame
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('InputAutomationServiceFactory').
-allbinary_package('org.allbinary.input.automation.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ServiceFactory
-allbinary_implements(['ServiceFactory']).

static_init() ->
    erlang:put({?MODULE, inputAutomationServiceFactory}, 'InputAutomationServiceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

getInstance() ->
        erlang:get(allbinary_java:static_key('InputAutomationServiceFactory', inputAutomationServiceFactory)).

getService(This, Bundle, Registration) ->
        (fun(Target_N65997) -> (erlang:get({Target_N65997, '$class'})):putF(Target_N65997, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getService") end)(erlang:get({This, logUtil})),
        'InputAutomationJFrame':getInstance().

ungetService(This, Bundle, Registration, Service) ->
        ok.

