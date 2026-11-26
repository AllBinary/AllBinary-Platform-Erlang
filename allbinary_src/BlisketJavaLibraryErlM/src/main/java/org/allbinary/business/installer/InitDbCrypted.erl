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
% package org.allbinary.business.installer
% import org.allbinary.business.init.InitInfoEntity
% import org.allbinary.business.init.db.DatabaseConnectionInfoInterface
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.business.init.db.HistoryDbInitInfo
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.init.db.LogDbInitInfo
% import org.allbinary.business.init.db.StaticPagesDbInitInfo
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory
% import org.allbinary.data.tables.log.LogTableEntityFactory
% import org.allbinary.data.tables.staticpages.StaticPagesEntityFactory
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory
% import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory
% import org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory
% import org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory
% import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbDatabaseManagement
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.logic.string.StringMaker

-module('InitDbCrypted').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbDatabaseManagement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbDatabaseManagement', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userDbInitInfo, undefined),
    allbinary_java:init_field(This, inventoryDbInitInfo, undefined),
    allbinary_java:init_field(This, historyDbInitInfo, undefined),
    allbinary_java:init_field(This, staticpagesDbInitInfo, undefined),
    allbinary_java:init_field(This, logDbInitInfo, undefined),
    erlang:put({This, 'SQL_FILE'}, "initWeblisket.sql"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbDatabaseManagement':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

addUsers(This) ->
        try
        try
            (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):putF(Target_N67123, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, userDbInitInfo}, 'UserDbInitInfo':new()),
            erlang:put({This, inventoryDbInitInfo}, 'InventoryDbInitInfo':new()),
            erlang:put({This, historyDbInitInfo}, 'HistoryDbInitInfo':new()),
            erlang:put({This, staticpagesDbInitInfo}, 'StaticPagesDbInitInfo':new()),
            erlang:put({This, logDbInitInfo}, 'LogDbInitInfo':new()),
            CUSTOMERDB = (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):getName(Target_N67350) end)(erlang:get({This, userDbInitInfo})),
            CUSTOMERDBUSER = (fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):getUserName(Target_N67396) end)(erlang:get({This, userDbInitInfo})),
            CUSTOMERDBPASSWORD = (fun(Target_N67442) -> (erlang:get({Target_N67442, '$class'})):getPassword(Target_N67442) end)(erlang:get({This, userDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDbUser(This, CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)) of
                true ->
                (fun(Target_N67531) -> (erlang:get({Target_N67531, '$class'})):putF(Target_N67531, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), CUSTOMERDBUSER]), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            INVENTORYDB = (fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):getName(Target_N67626) end)(erlang:get({This, inventoryDbInitInfo})),
            INVENTORYDBUSER = (fun(Target_N67672) -> (erlang:get({Target_N67672, '$class'})):getUserName(Target_N67672) end)(erlang:get({This, inventoryDbInitInfo})),
            INVENTORYDBPASSWORD = (fun(Target_N67718) -> (erlang:get({Target_N67718, '$class'})):getPassword(Target_N67718) end)(erlang:get({This, inventoryDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDbUser(This, INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)) of
                true ->
                (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):putF(Target_N67807, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), INVENTORYDBUSER]), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            HISTORYDB = (fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):getName(Target_N67902) end)(erlang:get({This, historyDbInitInfo})),
            HISTORYDBUSER = (fun(Target_N67948) -> (erlang:get({Target_N67948, '$class'})):getUserName(Target_N67948) end)(erlang:get({This, historyDbInitInfo})),
            HISTORYDBPASSWORD = (fun(Target_N67994) -> (erlang:get({Target_N67994, '$class'})):getPassword(Target_N67994) end)(erlang:get({This, historyDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDbUser(This, HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)) of
                true ->
                (fun(Target_N68083) -> (erlang:get({Target_N68083, '$class'})):putF(Target_N68083, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), HISTORYDBUSER]), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            STATICPAGESDB = (fun(Target_N68178) -> (erlang:get({Target_N68178, '$class'})):getName(Target_N68178) end)(erlang:get({This, staticpagesDbInitInfo})),
            STATICPAGESDBUSER = (fun(Target_N68224) -> (erlang:get({Target_N68224, '$class'})):getUserName(Target_N68224) end)(erlang:get({This, staticpagesDbInitInfo})),
            STATICPAGESDBPASSWORD = (fun(Target_N68270) -> (erlang:get({Target_N68270, '$class'})):getPassword(Target_N68270) end)(erlang:get({This, staticpagesDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDbUser(This, STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)) of
                true ->
                (fun(Target_N68359) -> (erlang:get({Target_N68359, '$class'})):putF(Target_N68359, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), STATICPAGESDBUSER]), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            LOGDB = (fun(Target_N68454) -> (erlang:get({Target_N68454, '$class'})):getName(Target_N68454) end)(erlang:get({This, logDbInitInfo})),
            LOGDBUSER = (fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):getUserName(Target_N68500) end)(erlang:get({This, logDbInitInfo})),
            LOGDBPASSWORD = (fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):getPassword(Target_N68546) end)(erlang:get({This, logDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDbUser(This, LOGDB, LOGDBUSER, LOGDBPASSWORD)) of
                true ->
                (fun(Target_N68635) -> (erlang:get({Target_N68635, '$class'})):putF(Target_N68635, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), LOGDBUSER]), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            (fun(Target_N68722) -> (erlang:get({Target_N68722, '$class'})):putF(Target_N68722, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({This, 'METHOD_ADD_USERS'})) end)(erlang:get({This, logUtil})),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68813) -> (erlang:get({Target_N68813, '$class'})):put(Target_N68813, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'METHOD_ADD_USERS'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDatabases(This) ->
        try
        try
            (fun(Target_N68964) -> (erlang:get({Target_N68964, '$class'})):putF(Target_N68964, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, userDbInitInfo}, 'UserDbInitInfo':new()),
            erlang:put({This, inventoryDbInitInfo}, 'InventoryDbInitInfo':new()),
            erlang:put({This, historyDbInitInfo}, 'HistoryDbInitInfo':new()),
            erlang:put({This, staticpagesDbInitInfo}, 'StaticPagesDbInitInfo':new()),
            erlang:put({This, logDbInitInfo}, 'LogDbInitInfo':new()),
            CUSTOMERDB = (fun(Target_N69191) -> (erlang:get({Target_N69191, '$class'})):getName(Target_N69191) end)(erlang:get({This, userDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDb(This, CUSTOMERDB)) of
                true ->
                (fun(Target_N69264) -> (erlang:get({Target_N69264, '$class'})):putF(Target_N69264, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), CUSTOMERDB]), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            INVENTORYDB = (fun(Target_N69359) -> (erlang:get({Target_N69359, '$class'})):getName(Target_N69359) end)(erlang:get({This, inventoryDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDb(This, INVENTORYDB)) of
                true ->
                (fun(Target_N69432) -> (erlang:get({Target_N69432, '$class'})):putF(Target_N69432, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), INVENTORYDB]), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            HISTORYDB = (fun(Target_N69527) -> (erlang:get({Target_N69527, '$class'})):getName(Target_N69527) end)(erlang:get({This, historyDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDb(This, HISTORYDB)) of
                true ->
                (fun(Target_N69600) -> (erlang:get({Target_N69600, '$class'})):putF(Target_N69600, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), HISTORYDB]), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            STATICPAGESDB = (fun(Target_N69695) -> (erlang:get({Target_N69695, '$class'})):getName(Target_N69695) end)(erlang:get({This, staticpagesDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDb(This, STATICPAGESDB)) of
                true ->
                (fun(Target_N69768) -> (erlang:get({Target_N69768, '$class'})):putF(Target_N69768, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), STATICPAGESDB]), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            LOGDB = (fun(Target_N69863) -> (erlang:get({Target_N69863, '$class'})):getName(Target_N69863) end)(erlang:get({This, logDbInitInfo})),
            case (not (erlang:get({This, '$class'})):addDb(This, LOGDB)) of
                true ->
                (fun(Target_N69936) -> (erlang:get({Target_N69936, '$class'})):putF(Target_N69936, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), LOGDB]), This, erlang:get({This, 'METHOD_ADD_DATABASES'})) end)(erlang:get({This, logUtil})),
                throw({'$return', false});
                false -> ok
            end,
            File = (fun(Target_N70031) -> (erlang:get({Target_N70031, '$class'})):getInstance(Target_N70031, erlang:get({This, 'SQL_FILE'})) end)('FileFactory':getInstance()),
            (erlang:get({File, '$class'})):createNewFile(File),
            IdOutData = (fun(Target_N70116) -> (erlang:get({Target_N70116, '$class'})):getInstanceForAbFile(Target_N70116, File) end)('DataOutputStreamFactory':getInstance()),
            (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, (fun(Target_N70187) -> (erlang:get({Target_N70187, '$class'})):toString(Target_N70187) end)(erlang:get({This, sqlCommandLog}))),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70244) -> (erlang:get({Target_N70244, '$class'})):put(Target_N70244, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'METHOD_ADD_DATABASES'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addTables(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (fun(Target_N70434) -> (erlang:get({Target_N70434, '$class'})):putF(Target_N70434, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'METHOD_ADD_TABLES'})) end)(erlang:get({This, logUtil})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70510) -> (erlang:get({Target_N70510, '$class'})):createTable(Target_N70510) end)('UserEntityFactory':getInstance())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70557) -> (erlang:get({Target_N70557, '$class'})):createTable(Target_N70557) end)((fun(Target_N70564) -> (erlang:get({Target_N70564, '$class'})):getStoreFrontsEntityInstance(Target_N70564) end)('StoreFrontsEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70612) -> (erlang:get({Target_N70612, '$class'})):createTable(Target_N70612) end)((fun(Target_N70619) -> (erlang:get({Target_N70619, '$class'})):getInstance(Target_N70619, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) end)('BillingAddressesEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70689) -> (erlang:get({Target_N70689, '$class'})):createTable(Target_N70689) end)((fun(Target_N70696) -> (erlang:get({Target_N70696, '$class'})):getInstance(Target_N70696, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) end)('ShippingAddressesEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70766) -> (erlang:get({Target_N70766, '$class'})):createTable(Target_N70766) end)((fun(Target_N70773) -> (erlang:get({Target_N70773, '$class'})):getPaymentEntityInstance(Target_N70773) end)('PaymentEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70821) -> (erlang:get({Target_N70821, '$class'})):createTable(Target_N70821) end)((fun(Target_N70828) -> (erlang:get({Target_N70828, '$class'})):getQuoteRequestEntityInstance(Target_N70828) end)('QuoteRequestEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70876) -> (erlang:get({Target_N70876, '$class'})):createTable(Target_N70876) end)('OrderHistoryEntityFactory':getInstance())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70923) -> (erlang:get({Target_N70923, '$class'})):createTable(Target_N70923) end)('OrderItemsEntityFactory':getInstance())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70970) -> (erlang:get({Target_N70970, '$class'})):createTable(Target_N70970) end)((fun(Target_N70977) -> (erlang:get({Target_N70977, '$class'})):getTransactionEntityInstance(Target_N70977) end)('TransactionEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71025) -> (erlang:get({Target_N71025, '$class'})):createTable(Target_N71025) end)((fun(Target_N71032) -> (erlang:get({Target_N71032, '$class'})):getTransactionResultEntityInstance(Target_N71032) end)('TransactionResultEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71080) -> (erlang:get({Target_N71080, '$class'})):createTable(Target_N71080) end)('PaymentGatewayEntityFactory':getInstance())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71127) -> (erlang:get({Target_N71127, '$class'})):createTable(Target_N71127) end)((fun(Target_N71134) -> (erlang:get({Target_N71134, '$class'})):getInventoryEntityInstance(Target_N71134) end)('InventoryEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71186) -> (erlang:get({Target_N71186, '$class'})):createTable(Target_N71186) end)('InitInfoEntity':new())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71233) -> (erlang:get({Target_N71233, '$class'})):createTable(Target_N71233) end)((fun(Target_N71240) -> (erlang:get({Target_N71240, '$class'})):getLogTableEntityInstance(Target_N71240) end)('LogTableEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71288) -> (erlang:get({Target_N71288, '$class'})):createTable(Target_N71288) end)((fun(Target_N71295) -> (erlang:get({Target_N71295, '$class'})):getStaticPagesEntityInstance(Target_N71295) end)('StaticPagesEntityFactory':getInstance()))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71343) -> (erlang:get({Target_N71343, '$class'})):createTable(Target_N71343) end)('TransformInfoEntityBuilder':getInstance())),
            (fun(Target_N71373) -> (erlang:get({Target_N71373, '$class'})):putF(Target_N71373, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('AbDatabaseManagement', 'ADD_TABLES_RESULTS_LABEL')), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get({This, 'METHOD_ADD_TABLES'})) end)(erlang:get({This, logUtil})),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71478) -> (erlang:get({Target_N71478, '$class'})):put(Target_N71478, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'METHOD_ADD_TABLES'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

