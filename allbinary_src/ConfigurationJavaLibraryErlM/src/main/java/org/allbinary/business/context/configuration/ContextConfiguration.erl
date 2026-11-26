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
% package org.allbinary.business.context.configuration
% import java.util.HashMap
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration
% import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface
% import org.allbinary.string.CommonStrings

-module('ContextConfiguration').
-allbinary_package('org.allbinary.business.context.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ContextConfigurationInterface
-allbinary_implements(['ContextConfigurationInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, emailServerConfigurationInterface, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):putF(Target_N65910, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "ContextConfiguration") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setEmailServerConfigurationInterface(This, 'EmailServerConfiguration':new()).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):putF(Target_N66026, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "ContextConfiguration(HashMap)") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setEmailServerConfigurationInterface(This, 'EmailServerConfiguration':new(HashMap)).

getEmailServerConfigurationInterface(This) ->
        erlang:get({This, emailServerConfigurationInterface}).

setEmailServerConfigurationInterface(This, EmailServerConfigurationInterface) ->
        erlang:put({This, emailServerConfigurationInterface}, EmailServerConfigurationInterface).

