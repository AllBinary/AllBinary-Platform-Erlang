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
% package org.allbinary.logic.communication.smtp.event.handler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.smtp.event.EmailEvent
% import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.info.EmailInfo

-module('UserEmailEventHandler').
-allbinary_package('org.allbinary.logic.communication.smtp.event.handler').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, emailVector, undefined),
    allbinary_java:init_field(This, emailInfo, undefined),
    allbinary_java:init_field(This, userEmailEventNameData, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, emailVector}, 'BasicArrayListD':new()).

% throws Exception
receiveEmailInfo(This, UserEmailEventNameData, EmailInfo) ->
        erlang:put({This, userEmailEventNameData}, UserEmailEventNameData),
        erlang:put({This, emailInfo}, EmailInfo),
        (erlang:get({This, '$class'})):fireEmailEvent(This).

addListener(This, Vector) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Vector, 'UserEmailEventListenerInterface')), addListener__LUserEmailEventListenerInterface_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N66125} -> apply(?MODULE, AllBinaryOverload_N66125, [This, Vector]);
        false -> addListener__LBasicArrayList_2(This, Vector)
    end
% unreachable Java overload addListener(UserEmailEventListenerInterface emailEventListenerInterface) has the same guards as an earlier clause
.

addListener__LBasicArrayList_2(This, Vector) ->
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            UserEmailEventListenerInterface = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({This, '$class'})):addListener(This, UserEmailEventListenerInterface)
        end, lists:seq(0, Size - 1)).

addListener__LUserEmailEventListenerInterface_2(This, EmailEventListenerInterface) ->
        (fun(Target_N66397) -> (erlang:get({Target_N66397, '$class'})):add(Target_N66397, EmailEventListenerInterface) end)(erlang:get({This, emailVector})).


removeListener(This, EmailEventListenerInterface) ->
        (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):remove(Target_N66480, EmailEventListenerInterface) end)(erlang:get({This, emailVector})).

% throws Exception
fireEmailEvent(This) ->
        EmailEvent = 'EmailEvent':new(This, erlang:get({This, userEmailEventNameData}), erlang:get({This, emailInfo}), 0),
        Size = (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):size(Target_N66649) end)(erlang:get({This, emailVector})),
        lists:foreach(fun(Index) ->
            EmailEventListenerInterface = (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):get(Target_N66702, Index) end)(erlang:get({This, emailVector})),
            (erlang:get({EmailEventListenerInterface, '$class'})):onEmailSendRequest(EmailEventListenerInterface, EmailEvent)
        end, lists:seq(0, Size - 1)).

