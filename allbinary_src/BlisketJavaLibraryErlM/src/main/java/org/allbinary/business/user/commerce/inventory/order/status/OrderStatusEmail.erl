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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, orderHistory, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, user, undefined),
    ok.


new(AbeClientInformation, OrderHistory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, OrderHistory),
    This.

'$init'(This, AbeClientInformation, OrderHistory) ->
    init_fields(This),
        put({This, abeClientInformation}, AbeClientInformation),
        put({This, orderHistory}, OrderHistory),
        StoreName = (get({OrderHistory, '$class'})):getStoreName(OrderHistory),
        put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName)),
        put({This, user}, (fun(Target_N66774) -> (get({Target_N66774, '$class'})):getUser(Target_N66774, (get({OrderHistory, '$class'})):getUserName(OrderHistory)) end)('UserEntityFactory':getInstance())).

% throws Exception
process(This) ->
        (get({This, '$class'})):notifyStoreAdmin(This),
        (get({This, '$class'})):notifyUser(This).

% throws Exception
notifyStoreAdmin(This) ->
        try
            case (fun(Target_N66984) -> (get({Target_N66984, '$class'})):contains(Target_N66984, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Order Email", This, "emailStoreAdmin");
                false -> ok
            end,
            AdminEmailSubject = allbinary_java:string_concat([allbinary_java:string_concat(["Order ", (get({get({This, orderHistory}), '$class'})):getStatus(get({This, orderHistory}))]), " Attempt"]),
            AdminEmailTextBody = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Order attempt: ", (get({get({This, orderHistory}), '$class'})):getId(get({This, orderHistory}))]), " Preprocessing by: "]), (get({get({This, user}), '$class'})):getUserName(get({This, user}))]),
            AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
            StoreAdminBasicEmailInfo = 'StoreEmailInfo':new(get({This, storeFrontInterface}), AdminEmailSubject, AdminEmailTextBody),
            StoreAdminEmailInfo = 'EmailInfo':new(StoreAdminBasicEmailInfo),
            AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
            UserEmailEventNameData = 'UserEmailEventNameData':getInstance((get({get({This, orderHistory}), '$class'})):getStatus(get({This, orderHistory}))),
            AdminUserEmailEventHandler = (fun(Target_N67559) -> (get({Target_N67559, '$class'})):getInstance(Target_N67559, get({This, abeClientInformation}), UserEmailEventNameData) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
            StoreAdminUserEmailEventHandler = (fun(Target_N67636) -> (get({Target_N67636, '$class'})):getInstance(Target_N67636, UserEmailEventNameData, get({This, abeClientInformation}), get({This, storeFrontInterface})) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
            (get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, UserEmailEventNameData, StoreAdminEmailInfo),
            (get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, UserEmailEventNameData, AdminEmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67802) -> (get({Target_N67802, '$class'})):contains(Target_N67802, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "emailAdmin", E);
                false -> ok
            end
        end.

% throws Exception
notifyUser(This) ->
        try
            case (fun(Target_N67990) -> (get({Target_N67990, '$class'})):contains(Target_N67990, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Email User", This, "notifyUser()");
                false -> ok
            end,
            Subject = allbinary_java:string_concat([allbinary_java:string_concat(["Order ", (get({get({This, orderHistory}), '$class'})):getStatus(get({This, orderHistory}))]), " Attempt"]),
            TextBody = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Order attempt: ", (get({get({This, orderHistory}), '$class'})):getId(get({This, orderHistory}))]), " Preprocessing by: "]), (get({get({This, user}), '$class'})):getUserName(get({This, user}))]),
            BasicEmailInfo = 'StoreEmailInfo':new(get({This, storeFrontInterface}), Subject, TextBody),
            EmailInfo = 'EmailInfo':new(BasicEmailInfo),
            UserEmailEventNameData = 'UserEmailEventNameData':getInstance((get({get({This, orderHistory}), '$class'})):getStatus(get({This, orderHistory}))),
            UserEmailEventHandler = (fun(Target_N68445) -> (get({Target_N68445, '$class'})):getInstance(Target_N68445, get({This, abeClientInformation}), UserEmailEventNameData, get({This, user})) end)('UserEmailEventHandlerSingletons':getInstance()),
            (get({UserEmailEventHandler, '$class'})):receiveEmailInfo(UserEmailEventHandler, UserEmailEventNameData, EmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68572) -> (get({Target_N68572, '$class'})):contains(Target_N68572, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "notifyUser", E);
                false -> ok
            end,
            erlang:error(E)
        end.

