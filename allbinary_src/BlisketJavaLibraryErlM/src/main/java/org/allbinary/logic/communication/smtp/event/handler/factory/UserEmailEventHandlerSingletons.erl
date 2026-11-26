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
% package org.allbinary.logic.communication.smtp.event.handler.factory
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.UserInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailEventHandlerSingletons').
-allbinary_package('org.allbinary.logic.communication.smtp.event.handler.factory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'UserEmailEventHandlerSingletons':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, userEmailEventHandlerHashMap}, (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):createHashMap(Target_N66325) end)('StdUtil':getInstance())),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('UserEmailEventHandlerSingletons', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):contains(Target_N66375, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):putF(Target_N66434, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
getInstance(This, AbeClientInformation, UserEmailEventNameData, UserInterface) ->
        try
        case (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):contains(Target_N66526, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66585) -> (erlang:get({Target_N66585, '$class'})):putF(Target_N66585, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        UserEmailEventHandler = (fun(Target_N66666) -> (erlang:get({Target_N66666, '$class'})):get(Target_N66666, UserEmailEventNameData) end)(erlang:get({This, userEmailEventHandlerHashMap})),
        case (UserEmailEventHandler =:= undefined) of
            true ->
            case (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):contains(Target_N66885, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):putF(Target_N66944, "Creating New Named UserEmailEventHandler", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            NewUserEmailEventHandler = 'UserEmailEventHandler':new(),
            Vector = 'EmailEventHandlerUtil':getUserEmailEventListenerVector(AbeClientInformation, UserEmailEventNameData, UserInterface),
            (erlang:get({NewUserEmailEventHandler, '$class'})):addListener(NewUserEmailEventHandler, Vector),
            (erlang:get({NewUserEmailEventHandler, '$class'})):addListener(NewUserEmailEventHandler, 'LogUserEmailEventListenerModule':new()),
            (fun(Target_N67178) -> (erlang:get({Target_N67178, '$class'})):put(Target_N67178, UserEmailEventNameData, NewUserEmailEventHandler) end)(erlang:get({This, userEmailEventHandlerHashMap})),
            throw({'$return', NewUserEmailEventHandler});
            false ->
            case (fun(Target_N66748) -> (erlang:get({Target_N66748, '$class'})):contains(Target_N66748, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):putF(Target_N66807, "Returning existing UserEmailEventHandler", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', UserEmailEventHandler})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

