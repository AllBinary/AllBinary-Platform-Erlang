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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userInterface, undefined),
    ok.


new(UserInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, UserInterface),
    This.

'$init'(This, UserInterface) ->
    init_fields(This),
        put({This, userInterface}, UserInterface).

% throws Exception
onEmailSendFailure(This, EmailEvent) ->
        To = (get({get({This, userInterface}), '$class'})):getSecondaryEmail(get({This, userInterface})),
        Email = 'BasicEmail':new((get({EmailEvent, '$class'})):getEmailInfo(EmailEvent), To),
        (fun(Target_N66245) -> (get({Target_N66245, '$class'})):offer(Target_N66245, (get({Email, '$class'})):getEmail(Email)) end)('EmailQueueFactory':getInstance()).

% throws Exception
onEmailSendRequest(This, EmailEvent) ->
        case (fun(Target_N66364) -> (get({Target_N66364, '$class'})):contains(Target_N66364, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Add Email To Que For Sending: ", (get({EmailEvent, '$class'})):toString(EmailEvent)]), This, "onEmailSendRequest");
            false -> ok
        end,
        To = (get({get({This, userInterface}), '$class'})):getMainEmail(get({This, userInterface})),
        Email = 'BasicEmail':new((get({EmailEvent, '$class'})):getEmailInfo(EmailEvent), To),
        (fun(Target_N66596) -> (get({Target_N66596, '$class'})):offer(Target_N66596, (get({Email, '$class'})):getEmail(Email)) end)('EmailQueueFactory':getInstance()).

