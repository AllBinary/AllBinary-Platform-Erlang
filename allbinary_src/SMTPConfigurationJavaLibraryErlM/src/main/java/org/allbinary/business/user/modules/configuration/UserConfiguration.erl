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
% package org.allbinary.business.user.modules.configuration
% import java.util.HashMap
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.time.created.TimeCreated
% import org.allbinary.business.time.modified.TimeLastModified
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface

-module('UserConfiguration').
-allbinary_package('org.allbinary.business.user.modules.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserConfigurationInterface
-allbinary_implements(['UserConfigurationInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, userEmailConfigurationInterface, undefined),
    allbinary_java:init_field(This, timeCreated, undefined),
    allbinary_java:init_field(This, timeLastModified, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, userEmailConfigurationInterface}, 'UserEmailConfiguration':new()),
        erlang:put({This, timeCreated}, 'TimeCreated':new(0)),
        erlang:put({This, timeLastModified}, 'TimeLastModified':new(0)).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, userEmailConfigurationInterface}, 'UserEmailConfiguration':new(HashMap)),
        erlang:put({This, timeCreated}, 'TimeCreated':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})))),
        erlang:put({This, timeLastModified}, 'TimeLastModified':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})))).

getUserEmailConfigurationInterface(This) ->
        erlang:get({This, userEmailConfigurationInterface}).

setUserEmailConfigurationInterface(This, UserEmailConfigurationInterface) ->
        erlang:put({This, userEmailConfigurationInterface}, UserEmailConfigurationInterface).

getTimeCreated(This) ->
        erlang:get({This, timeCreated}).

getTimeLastModified(This) ->
        erlang:get({This, timeLastModified}).

setTimeCreated(This, TimeCreated) ->
        erlang:put({This, timeCreated}, TimeCreated).

setTimeLastModified(This, TimeLastModified) ->
        erlang:put({This, timeLastModified}, TimeLastModified).

