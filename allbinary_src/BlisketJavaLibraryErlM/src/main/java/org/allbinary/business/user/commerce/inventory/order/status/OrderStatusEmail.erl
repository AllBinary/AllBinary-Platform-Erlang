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
% package org.allbinary.business.user.commerce.inventory.order.status
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.AdminEmailInfo
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.communication.smtp.info.StoreEmailInfo
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderStatusEmail').
-allbinary_package('org.allbinary.business.user.commerce.inventory.order.status').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, orderHistory, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, user, undefined),
    ok.


new(AbeClientInformation, OrderHistory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, OrderHistory),
    This.

'$init'(This, AbeClientInformation, OrderHistory) ->
    init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, orderHistory}, OrderHistory),
        StoreName = (erlang:get({OrderHistory, '$class'})):getStoreName(OrderHistory),
        erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName)),
        erlang:put({This, user}, (fun(Target_N66774) -> (erlang:get({Target_N66774, '$class'})):getUser(Target_N66774, (erlang:get({OrderHistory, '$class'})):getUserName(OrderHistory)) end)('UserEntityFactory':getInstance())).

% throws Exception
process(This) ->
        (erlang:get({This, '$class'})):notifyStoreAdmin(This),
        (erlang:get({This, '$class'})):notifyUser(This).

% throws Exception
notifyStoreAdmin(This) ->
        try
            case (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):contains(Target_N66984, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67043) -> (erlang:get({Target_N67043, '$class'})):putF(Target_N67043, "Order Email", This, "emailStoreAdmin") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            AdminEmailSubject = allbinary_java:string_concat([allbinary_java:string_concat(["Order ", (fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):getStatus(Target_N67103) end)(erlang:get({This, orderHistory}))]), " Attempt"]),
            AdminEmailTextBody = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Order attempt: ", (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):getId(Target_N67171) end)(erlang:get({This, orderHistory}))]), " Preprocessing by: "]), (fun(Target_N67196) -> (erlang:get({Target_N67196, '$class'})):getUserName(Target_N67196) end)(erlang:get({This, user}))]),
            AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
            StoreAdminBasicEmailInfo = 'StoreEmailInfo':new(erlang:get({This, storeFrontInterface}), AdminEmailSubject, AdminEmailTextBody),
            StoreAdminEmailInfo = 'EmailInfo':new(StoreAdminBasicEmailInfo),
            AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
            UserEmailEventNameData = 'UserEmailEventNameData':getInstance((fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):getStatus(Target_N67511) end)(erlang:get({This, orderHistory}))),
            AdminUserEmailEventHandler = (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):getInstance(Target_N67559, erlang:get({This, abeClientInformation}), UserEmailEventNameData) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
            StoreAdminUserEmailEventHandler = (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):getInstance(Target_N67636, UserEmailEventNameData, erlang:get({This, abeClientInformation}), erlang:get({This, storeFrontInterface})) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
            (erlang:get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, UserEmailEventNameData, StoreAdminEmailInfo),
            (erlang:get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, UserEmailEventNameData, AdminEmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):contains(Target_N67802, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):put(Target_N67861, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "emailAdmin", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
notifyUser(This) ->
        try
            case (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):contains(Target_N67990, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68049) -> (erlang:get({Target_N68049, '$class'})):putF(Target_N68049, "Email User", This, "notifyUser()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Subject = allbinary_java:string_concat([allbinary_java:string_concat(["Order ", (fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):getStatus(Target_N68109) end)(erlang:get({This, orderHistory}))]), " Attempt"]),
            TextBody = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Order attempt: ", (fun(Target_N68177) -> (erlang:get({Target_N68177, '$class'})):getId(Target_N68177) end)(erlang:get({This, orderHistory}))]), " Preprocessing by: "]), (fun(Target_N68202) -> (erlang:get({Target_N68202, '$class'})):getUserName(Target_N68202) end)(erlang:get({This, user}))]),
            BasicEmailInfo = 'StoreEmailInfo':new(erlang:get({This, storeFrontInterface}), Subject, TextBody),
            EmailInfo = 'EmailInfo':new(BasicEmailInfo),
            UserEmailEventNameData = 'UserEmailEventNameData':getInstance((fun(Target_N68397) -> (erlang:get({Target_N68397, '$class'})):getStatus(Target_N68397) end)(erlang:get({This, orderHistory}))),
            UserEmailEventHandler = (fun(Target_N68445) -> (erlang:get({Target_N68445, '$class'})):getInstance(Target_N68445, erlang:get({This, abeClientInformation}), UserEmailEventNameData, erlang:get({This, user})) end)('UserEmailEventHandlerSingletons':getInstance()),
            (erlang:get({UserEmailEventHandler, '$class'})):receiveEmailInfo(UserEmailEventHandler, UserEmailEventNameData, EmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):contains(Target_N68572, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68631) -> (erlang:get({Target_N68631, '$class'})):put(Target_N68631, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "notifyUser", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

