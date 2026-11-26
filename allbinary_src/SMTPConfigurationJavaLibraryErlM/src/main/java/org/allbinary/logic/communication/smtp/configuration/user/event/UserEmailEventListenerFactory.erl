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
% package org.allbinary.logic.communication.smtp.configuration.user.event
% import org.allbinary.business.user.UserInterface
% import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('UserEmailEventListenerFactory').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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
getInstance(AbeClientInformation, UserEmailEventConfigurationInterface, UserInterface) ->
        erlang:put({local, ?MODULE, 'N65766', params}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65766', classes}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65766', classes}, array:set(0, 'UserInterface', erlang:get({local, ?MODULE, 'N65766', classes}))),
        erlang:put({local, ?MODULE, 'N65766', params}, array:set(0, UserInterface, erlang:get({local, ?MODULE, 'N65766', params}))),
        (fun(Target_N65972) -> (erlang:get({Target_N65972, '$class'})):getInstance(Target_N65972, AbeClientInformation, (erlang:get({UserEmailEventConfigurationInterface, '$class'})):getEventListenerClassPath(UserEmailEventConfigurationInterface), erlang:get({local, ?MODULE, 'N65766', classes}), erlang:get({local, ?MODULE, 'N65766', params})) end)('AbeFactory':getInstance()).

