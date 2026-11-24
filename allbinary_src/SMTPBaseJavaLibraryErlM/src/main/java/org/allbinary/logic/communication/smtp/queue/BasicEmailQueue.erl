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
    put({?MODULE, instance}, 'BasicEmailQueue':new()),
    put({?MODULE, basicEmailQueue}, undefined),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicQueue':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        case (get(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue)) =:= undefined) of
            true ->
            put(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue), 'BasicEmailQueue':new());
            false -> ok
        end,
        get(allbinary_java:static_key('BasicEmailQueue', basicEmailQueue)).

% throws Exception
offer(This, EmailInterface) ->
        (get({This, '$class'})):offer(This, EmailInterface),
        (get({This, '$class'})):post(This, EmailInterface),
        true.

remove(This, EmailInterface) ->
        (get({This, '$class'})):remove(This, EmailInterface).

remove(This) ->
        undefined.

% throws Exception
post(This, EmailInterface) ->
        case (get({This, '$class'})):send(This, EmailInterface) of
            true ->
            (get({This, '$class'})):remove(This, EmailInterface),
            (get({This, '$class'})):processAllUnsent(This);
            false -> ok
        end.

% throws Exception
processAllUnsent(This) ->
        Size = (get({get({This, queueVector}), '$class'})):size(get({This, queueVector})),
        lists:foreach(fun(Index) ->
            EmailInterface = (get({get({This, queueVector}), '$class'})):get(get({This, queueVector}), Index),
            case (get({This, '$class'})):send(This, EmailInterface) of
                true ->
                (get({This, '$class'})):remove(This, EmailInterface),
                (get({This, '$class'})):processAllUnsent(This);
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

send(This, EmailInterface) ->
        try
        try
            case (fun(Target_N66830) -> (get({Target_N66830, '$class'})):contains(Target_N66830, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Sending: ", (get({EmailInterface, '$class'})):log(EmailInterface)]), This, "send");
                false -> ok
            end,
            'Transport':send((get({EmailInterface, '$class'})):getMimeMessage(EmailInterface)),
            case (fun(Target_N66993) -> (get({Target_N66993, '$class'})):contains(Target_N66993, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Email Send Debug: ", (get({EmailInterface, '$class'})):getDebugInfo(EmailInterface)]), This, "send");
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67133) -> (get({Target_N67133, '$class'})):contains(Target_N67133, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat(["Failed Email Send Debug: ", (get({EmailInterface, '$class'})):getDebugInfo(EmailInterface)]), This, "send", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

