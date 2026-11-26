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
% package org.allbinary.logic.communication.smtp.queue
% import javax.mail.Transport
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.EmailInterface
% import org.allbinary.logic.util.queue.BasicQueue
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicEmailQueue').
-allbinary_package('org.allbinary.logic.communication.smtp.queue').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements EmailQueueInterface
-allbinary_super(['BasicQueue']).
-allbinary_implements(['EmailQueueInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicQueue', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicEmailQueue':new()),
    erlang:put({?MODULE, basicEmailQueue}, undefined),
    ok.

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
    'BasicQueue':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        case (erlang:get(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue)) =:= undefined) of
            true ->
            erlang:put(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue), 'BasicEmailQueue':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue)).

% throws Exception
offer(This, EmailInterface) ->
        (erlang:get({This, '$class'})):offer(This, EmailInterface),
        (erlang:get({This, '$class'})):post(This, EmailInterface),
        true.

remove(This, EmailInterface) ->
        (erlang:get({This, '$class'})):remove(This, EmailInterface).

remove(This) ->
        undefined.

% throws Exception
post(This, EmailInterface) ->
        case (erlang:get({This, '$class'})):send(This, EmailInterface) of
            true ->
            (erlang:get({This, '$class'})):remove(This, EmailInterface),
            (erlang:get({This, '$class'})):processAllUnsent(This);
            false -> ok
        end.

% throws Exception
processAllUnsent(This) ->
        Size = (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):size(Target_N66533) end)(erlang:get({This, queueVector})),
        lists:foreach(fun(Index) ->
            EmailInterface = (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):get(Target_N66583, Index) end)(erlang:get({This, queueVector})),
            case (erlang:get({This, '$class'})):send(This, EmailInterface) of
                true ->
                (erlang:get({This, '$class'})):remove(This, EmailInterface),
                (erlang:get({This, '$class'})):processAllUnsent(This);
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

send(This, EmailInterface) ->
        try
        try
            case (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):contains(Target_N66830, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):putF(Target_N66889, allbinary_java:string_concat(["Sending: ", (erlang:get({EmailInterface, '$class'})):log(EmailInterface)]), This, "send") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            'Transport':send((erlang:get({EmailInterface, '$class'})):getMimeMessage(EmailInterface)),
            case (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):contains(Target_N66993, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):putF(Target_N67052, allbinary_java:string_concat(["Email Send Debug: ", (erlang:get({EmailInterface, '$class'})):getDebugInfo(EmailInterface)]), This, "send") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67133) -> (erlang:get({Target_N67133, '$class'})):contains(Target_N67133, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):put(Target_N67192, allbinary_java:string_concat(["Failed Email Send Debug: ", (erlang:get({EmailInterface, '$class'})):getDebugInfo(EmailInterface)]), This, "send", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

