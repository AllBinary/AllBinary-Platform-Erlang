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
% package org.allbinary.logic.communication.smtp.event.modules.log
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.EmailEvent
% import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('LogUserEmailEventListenerModule').
-allbinary_package('org.allbinary.logic.communication.smtp.event.modules.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserEmailEventListenerInterface
-allbinary_implements(['UserEmailEventListenerInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
onEmailSendRequest(This, UserEmailInfoEvent) ->
        case (fun(Target_N65898) -> (erlang:get({Target_N65898, '$class'})):contains(Target_N65898, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            Message = allbinary_java:string_concat(["Logging EmailEvent - Temporary Listener for debugging.\n\n", (erlang:get({UserEmailInfoEvent, '$class'})):toString(UserEmailInfoEvent)]),
            (fun(Target_N66009) -> (erlang:get({Target_N66009, '$class'})):putF(Target_N66009, Message, This, "onEmailSendRequest") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

