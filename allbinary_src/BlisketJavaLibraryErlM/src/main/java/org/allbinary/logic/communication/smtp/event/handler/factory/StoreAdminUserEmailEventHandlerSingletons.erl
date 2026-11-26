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
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreAdminUserEmailEventHandlerSingletons').
-allbinary_package('org.allbinary.logic.communication.smtp.event.handler.factory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreAdminUserEmailEventHandlerSingletons':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, userEmailEventHandlerHashMap}, (fun(Target_N66316) -> (erlang:get({Target_N66316, '$class'})):createHashMap(Target_N66316) end)('StdUtil':getInstance())),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreAdminUserEmailEventHandlerSingletons', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):contains(Target_N66366, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):putF(Target_N66425, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
getInstance(This, UserEmailEventNameData, AbeClientInformation, StoreFrontInterface) ->
        try
        case (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):contains(Target_N66517, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):putF(Target_N66576, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        UserEmailEventHandler = (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):get(Target_N66657, UserEmailEventNameData) end)(erlang:get({This, userEmailEventHandlerHashMap})),
        case (UserEmailEventHandler =:= undefined) of
            true ->
            case (fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):contains(Target_N66876, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):putF(Target_N66935, "Creating New Named UserEmailEventHandler", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            UserVector = (fun(Target_N66998) -> (erlang:get({Target_N66998, '$class'})):getStoreManagers(Target_N66998, StoreFrontInterface) end)('UserEntityFactory':getInstance()),
            NewUserEmailEventHandler = (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):getEventHandler(Target_N67064, AbeClientInformation, UserEmailEventNameData, UserVector) end)('EmailEventHandlerUtil':getInstance()),
            (fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):put(Target_N67138, UserEmailEventNameData, NewUserEmailEventHandler) end)(erlang:get({This, userEmailEventHandlerHashMap})),
            throw({'$return', NewUserEmailEventHandler});
            false ->
            case (fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):contains(Target_N66739, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66798) -> (erlang:get({Target_N66798, '$class'})):putF(Target_N66798, "Returning existing UserEmailEventHandler", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', UserEmailEventHandler})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

