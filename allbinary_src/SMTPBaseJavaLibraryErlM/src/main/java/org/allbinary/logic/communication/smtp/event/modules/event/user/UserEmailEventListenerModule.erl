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
% package org.allbinary.logic.communication.smtp.event.modules.event.user
% import org.allbinary.business.user.UserInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.BasicEmail
% import org.allbinary.logic.communication.smtp.EmailInterface
% import org.allbinary.logic.communication.smtp.event.EmailEvent
% import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
% import org.allbinary.logic.communication.smtp.queue.EmailQueueFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailEventListenerModule').
-allbinary_package('org.allbinary.logic.communication.smtp.event.modules.event.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserEmailEventListenerInterface
-allbinary_implements(['UserEmailEventListenerInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userInterface, undefined),
    ok.


new(UserInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserInterface),
    This.

'$init'(This, UserInterface) ->
    init_fields(This),
        erlang:put({This, userInterface}, UserInterface).

% throws Exception
onEmailSendFailure(This, EmailEvent) ->
        To = (fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):getSecondaryEmail(Target_N66133) end)(erlang:get({This, userInterface})),
        Email = 'BasicEmail':new((erlang:get({EmailEvent, '$class'})):getEmailInfo(EmailEvent), To),
        (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):offer(Target_N66245, (erlang:get({Email, '$class'})):getEmail(Email)) end)('EmailQueueFactory':getInstance()).

% throws Exception
onEmailSendRequest(This, EmailEvent) ->
        case (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):contains(Target_N66364, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66423) -> (erlang:get({Target_N66423, '$class'})):putF(Target_N66423, allbinary_java:string_concat(["Add Email To Que For Sending: ", (erlang:get({EmailEvent, '$class'})):toString(EmailEvent)]), This, "onEmailSendRequest") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        To = (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):getMainEmail(Target_N66492) end)(erlang:get({This, userInterface})),
        Email = 'BasicEmail':new((erlang:get({EmailEvent, '$class'})):getEmailInfo(EmailEvent), To),
        (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):offer(Target_N66596, (erlang:get({Email, '$class'})):getEmail(Email)) end)('EmailQueueFactory':getInstance()).

