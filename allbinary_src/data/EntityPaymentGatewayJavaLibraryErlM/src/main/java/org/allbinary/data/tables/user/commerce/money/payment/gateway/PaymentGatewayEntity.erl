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
% package org.allbinary.data.tables.user.commerce.money.payment.gateway
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil
% import org.allbinary.data.generator.PaymentGatewayIdGenerator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaymentGatewayEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['PaymentGatewayEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "paymentgateways"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})),
        case (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):contains(Target_N66628, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):putF(Target_N66687, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

add(This, PaymentGatewayInterface) ->
        try
            case (fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):contains(Target_N66791, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):putF(Target_N66850, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "add") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Vector = 'BasicArrayListD':new(),
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):getNext(Target_N66961) end)('PaymentGatewayIdGenerator':new())),
            (erlang:get({Vector, '$class'})):addAllList(Vector, (fun(Target_N67004) -> (erlang:get({Target_N67004, '$class'})):toVector(Target_N67004) end)('PaymentGatewayEncryptedMapping':new(PaymentGatewayInterface))),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):toString(Target_N67109) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (erlang:get({Vector, '$class'})):add(Vector, Time),
            (erlang:get({Vector, '$class'})):add(Vector, Time),
            'AbSqlBean':insert(This, Vector),
            case (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):contains(Target_N67257, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):putF(Target_N67316, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, "add") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):contains(Target_N67383, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67442) -> (erlang:get({Target_N67442, '$class'})):put(Target_N67442, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "add", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

update(This, PaymentGatewayInterface) ->
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):toString(Target_N67644) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (erlang:get({PaymentGatewayInterface, '$class'})):setLastModified(PaymentGatewayInterface, Time),
            WhereKeyValuePairs = (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):createHashMap(Target_N67743) end)('StdUtil':getInstance()),
            (erlang:get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, (fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):toString(Target_N67803) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})), (erlang:get({PaymentGatewayInterface, '$class'})):getStoreName(PaymentGatewayInterface)),
            (erlang:get({WhereKeyValuePairs, '$class'})):put(WhereKeyValuePairs, (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):toString(Target_N67874) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (erlang:get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface)),
            case ((erlang:get({WhereKeyValuePairs, '$class'})):get(WhereKeyValuePairs, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) =/= undefined) of
                true ->
                erlang:error({'Exception', "Don't update TimeCreated for update"});
                false -> ok
            end,
            UpdateHashMap = (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):toHashMap(Target_N68013) end)('PaymentGatewayEncryptedMapping':new(PaymentGatewayInterface)),
            'AbSqlBean':updateWhere(This, WhereKeyValuePairs, UpdateHashMap),
            case (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):contains(Target_N68097, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):putF(Target_N68156, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68223) -> (erlang:get({Target_N68223, '$class'})):contains(Target_N68223, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):put(Target_N68282, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "update", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getPaymentGatewayInterface(This, StoreName, PaymentType) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N68401', paymentGatewayHashMap}, (fun(Target_N68428) -> (erlang:get({Target_N68428, '$class'})):createHashMap(Target_N68428) end)('StdUtil':getInstance())),
            WhereKeyAndValue = (fun(Target_N68479) -> (erlang:get({Target_N68479, '$class'})):createHashMap(Target_N68479) end)('StdUtil':getInstance()),
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, (fun(Target_N68539) -> (erlang:get({Target_N68539, '$class'})):toString(Target_N68539) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})), StoreName),
            (erlang:get({WhereKeyAndValue, '$class'})):put(WhereKeyAndValue, (fun(Target_N68602) -> (erlang:get({Target_N68602, '$class'})):toString(Target_N68602) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (erlang:get({PaymentType, '$class'})):getName(PaymentType)),
            erlang:put({local, ?MODULE, 'N68401', paymentGatewayHashMap}, 'AbSqlBean':getRow(This, WhereKeyAndValue)),
            case (erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap}) =/= undefined) of
                true ->
                UserName = (fun(Target_N68764) -> (erlang:get({Target_N68764, '$class'})):get(Target_N68764, (fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):toString(Target_N68781) end)(erlang:get(allbinary_java:static_key('UserData', 'USERNAME')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Password = (fun(Target_N68846) -> (erlang:get({Target_N68846, '$class'})):get(Target_N68846, (fun(Target_N68863) -> (erlang:get({Target_N68863, '$class'})):toString(Target_N68863) end)(erlang:get(allbinary_java:static_key('UserData', 'PASSWORD')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special1 = (fun(Target_N68928) -> (erlang:get({Target_N68928, '$class'})):get(Target_N68928, (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):toString(Target_N68945) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special2 = (fun(Target_N69010) -> (erlang:get({Target_N69010, '$class'})):get(Target_N69010, (fun(Target_N69027) -> (erlang:get({Target_N69027, '$class'})):toString(Target_N69027) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special3 = (fun(Target_N69092) -> (erlang:get({Target_N69092, '$class'})):get(Target_N69092, (fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):toString(Target_N69109) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special4 = (fun(Target_N69174) -> (erlang:get({Target_N69174, '$class'})):get(Target_N69174, (fun(Target_N69191) -> (erlang:get({Target_N69191, '$class'})):toString(Target_N69191) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special5 = (fun(Target_N69256) -> (erlang:get({Target_N69256, '$class'})):get(Target_N69256, (fun(Target_N69273) -> (erlang:get({Target_N69273, '$class'})):toString(Target_N69273) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special6 = (fun(Target_N69338) -> (erlang:get({Target_N69338, '$class'})):get(Target_N69338, (fun(Target_N69355) -> (erlang:get({Target_N69355, '$class'})):toString(Target_N69355) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special7 = (fun(Target_N69420) -> (erlang:get({Target_N69420, '$class'})):get(Target_N69420, (fun(Target_N69437) -> (erlang:get({Target_N69437, '$class'})):toString(Target_N69437) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special8 = (fun(Target_N69502) -> (erlang:get({Target_N69502, '$class'})):get(Target_N69502, (fun(Target_N69519) -> (erlang:get({Target_N69519, '$class'})):toString(Target_N69519) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                Special9 = (fun(Target_N69584) -> (erlang:get({Target_N69584, '$class'})):get(Target_N69584, (fun(Target_N69601) -> (erlang:get({Target_N69601, '$class'})):toString(Target_N69601) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL9')))) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                SuperCrypt = 'SuperCrypt':new(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'CRYPTNUM'))),
                (fun(Target_N69713) -> (erlang:get({Target_N69713, '$class'})):put(Target_N69713, (fun(Target_N69730) -> (erlang:get({Target_N69730, '$class'})):toString(Target_N69730) end)(erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, UserName)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N69787) -> (erlang:get({Target_N69787, '$class'})):put(Target_N69787, (fun(Target_N69804) -> (erlang:get({Target_N69804, '$class'})):toString(Target_N69804) end)(erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Password)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N69861) -> (erlang:get({Target_N69861, '$class'})):put(Target_N69861, (fun(Target_N69878) -> (erlang:get({Target_N69878, '$class'})):toString(Target_N69878) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special1)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N69935) -> (erlang:get({Target_N69935, '$class'})):put(Target_N69935, (fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):toString(Target_N69952) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special2)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70009) -> (erlang:get({Target_N70009, '$class'})):put(Target_N70009, (fun(Target_N70026) -> (erlang:get({Target_N70026, '$class'})):toString(Target_N70026) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special3)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70083) -> (erlang:get({Target_N70083, '$class'})):put(Target_N70083, (fun(Target_N70100) -> (erlang:get({Target_N70100, '$class'})):toString(Target_N70100) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special4)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70157) -> (erlang:get({Target_N70157, '$class'})):put(Target_N70157, (fun(Target_N70174) -> (erlang:get({Target_N70174, '$class'})):toString(Target_N70174) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special5)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70231) -> (erlang:get({Target_N70231, '$class'})):put(Target_N70231, (fun(Target_N70248) -> (erlang:get({Target_N70248, '$class'})):toString(Target_N70248) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special6)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70305) -> (erlang:get({Target_N70305, '$class'})):put(Target_N70305, (fun(Target_N70322) -> (erlang:get({Target_N70322, '$class'})):toString(Target_N70322) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special7)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70379) -> (erlang:get({Target_N70379, '$class'})):put(Target_N70379, (fun(Target_N70396) -> (erlang:get({Target_N70396, '$class'})):toString(Target_N70396) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special8)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                (fun(Target_N70453) -> (erlang:get({Target_N70453, '$class'})):put(Target_N70453, (fun(Target_N70470) -> (erlang:get({Target_N70470, '$class'})):toString(Target_N70470) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL9'))), (erlang:get({SuperCrypt, '$class'})):decrypt(SuperCrypt, Special9)) end)(erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})),
                PaymentGatewayInterface = (fun(Target_N70535) -> (erlang:get({Target_N70535, '$class'})):getInstance(Target_N70535, erlang:get({local, ?MODULE, 'N68401', paymentGatewayHashMap})) end)('PaymentGatewayInterfaceFactory':new()),
                case (fun(Target_N70585) -> (erlang:get({Target_N70585, '$class'})):contains(Target_N70585, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70644) -> (erlang:get({Target_N70644, '$class'})):putF(Target_N70644, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "getPaymentGatewayInterface()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', PaymentGatewayInterface});
                false ->
                throw({'$return', (fun(Target_N68711) -> (erlang:get({Target_N68711, '$class'})):getInstance(Target_N68711, PaymentType) end)('PaymentGatewayInterfaceFactory':new())})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70726) -> (erlang:get({Target_N70726, '$class'})):contains(Target_N70726, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):put(Target_N70785, allbinary_java:string_concat(["Command Failed for paymentType: ", (erlang:get({PaymentType, '$class'})):getName(PaymentType)]), This, "getPaymentGatewayInterface", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getPaymentGatewayInterface(This, Argument1, Argument2) ->
    'AbSqlBean':getPaymentGatewayInterface(This, Argument1, Argument2).

findPaymentTypeVectorByStore(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N70939', paymentGatewayNameVector}, 'BasicArrayListD':new()),
            erlang:put({local, ?MODULE, 'N70939', paymentGatewayNameVector}, 'AbSqlBean':getColumnWhere(This, (fun(Target_N71021) -> (erlang:get({Target_N71021, '$class'})):toString(Target_N71021) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (fun(Target_N71045) -> (erlang:get({Target_N71045, '$class'})):toString(Target_N71045) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})), StoreName)),
            case (erlang:get({local, ?MODULE, 'N70939', paymentGatewayNameVector}) =/= undefined) of
                true ->
                PaymentGatewayVector = 'BasicArrayListD':new(),
                Size = (fun(Target_N71190) -> (erlang:get({Target_N71190, '$class'})):size(Target_N71190) end)(erlang:get({local, ?MODULE, 'N70939', paymentGatewayNameVector})),
                lists:foreach(fun(I) ->
                    PaymentTypeString = (fun(Target_N71240) -> (erlang:get({Target_N71240, '$class'})):get(Target_N71240, I) end)(erlang:get({local, ?MODULE, 'N70939', paymentGatewayNameVector})),
                    PaymentType = (fun(Target_N71303) -> (erlang:get({Target_N71303, '$class'})):get(Target_N71303, PaymentTypeString) end)('BasicPaymentTypeUtil':getInstance()),
                    (erlang:get({PaymentGatewayVector, '$class'})):add(PaymentGatewayVector, PaymentType)
                end, lists:seq(0, Size - 1)),
                case (fun(Target_N71454) -> (erlang:get({Target_N71454, '$class'})):contains(Target_N71454, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71513) -> (erlang:get({Target_N71513, '$class'})):putF(Target_N71513, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "findPaymentTypeVectorByStore()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', PaymentGatewayVector});
                false ->
                throw({'$return', 'BasicArrayListD':new()})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71595) -> (erlang:get({Target_N71595, '$class'})):contains(Target_N71595, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71654) -> (erlang:get({Target_N71654, '$class'})):put(Target_N71654, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "findPaymentTypeVectorByStore", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
findPaymentTypeVectorByStore(This, Argument1) ->
    'AbSqlBean':findPaymentTypeVectorByStore(This, Argument1).

remove(This, StoreName, PaymentType) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N71812) -> (erlang:get({Target_N71812, '$class'})):createHashMap(Target_N71812) end)('StdUtil':getInstance()),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, (fun(Target_N71872) -> (erlang:get({Target_N71872, '$class'})):toString(Target_N71872) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})), StoreName),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, (fun(Target_N71935) -> (erlang:get({Target_N71935, '$class'})):toString(Target_N71935) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (erlang:get({PaymentType, '$class'})):getName(PaymentType)),
            'AbSqlBean':deleteWhere(This, WhereHashMap),
            case (fun(Target_N72007) -> (erlang:get({Target_N72007, '$class'})):contains(Target_N72007, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72066) -> (erlang:get({Target_N72066, '$class'})):putF(Target_N72066, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "remove") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72133) -> (erlang:get({Target_N72133, '$class'})):contains(Target_N72133, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72192) -> (erlang:get({Target_N72192, '$class'})):put(Target_N72192, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "remove", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
remove(This, Argument1, Argument2) ->
    'AbSqlBean':remove(This, Argument1, Argument2).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72513) -> (erlang:get({Target_N72513, '$class'})):toString(Target_N72513) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'ID')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'ENABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72780) -> (erlang:get({Target_N72780, '$class'})):toString(Target_N72780) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72950) -> (erlang:get({Target_N72950, '$class'})):toString(Target_N72950) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'MODE')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73039) -> (erlang:get({Target_N73039, '$class'})):toString(Target_N73039) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPROTOCOL')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73132) -> (erlang:get({Target_N73132, '$class'})):toString(Target_N73132) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTSERVER')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73221) -> (erlang:get({Target_N73221, '$class'})):toString(Target_N73221) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPORT')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73310) -> (erlang:get({Target_N73310, '$class'})):toString(Target_N73310) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPATH')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73399) -> (erlang:get({Target_N73399, '$class'})):toString(Target_N73399) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPROTOCOL')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73488) -> (erlang:get({Target_N73488, '$class'})):toString(Target_N73488) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVER')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73577) -> (erlang:get({Target_N73577, '$class'})):toString(Target_N73577) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPORT')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73666) -> (erlang:get({Target_N73666, '$class'})):toString(Target_N73666) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPATH')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73917) -> (erlang:get({Target_N73917, '$class'})):toString(Target_N73917) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TIMEOUT')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74006) -> (erlang:get({Target_N74006, '$class'})):toString(Target_N74006) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPROTOCOL')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74095) -> (erlang:get({Target_N74095, '$class'})):toString(Target_N74095) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYSERVER')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74184) -> (erlang:get({Target_N74184, '$class'})):toString(Target_N74184) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPORT')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74273) -> (erlang:get({Target_N74273, '$class'})):toString(Target_N74273) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPATH')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74362) -> (erlang:get({Target_N74362, '$class'})):toString(Target_N74362) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYUSERNAME')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74451) -> (erlang:get({Target_N74451, '$class'})):toString(Target_N74451) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPASSWORD')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74540) -> (erlang:get({Target_N74540, '$class'})):toString(Target_N74540) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYTIMEOUT')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74629) -> (erlang:get({Target_N74629, '$class'})):toString(Target_N74629) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74718) -> (erlang:get({Target_N74718, '$class'})):toString(Target_N74718) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74807) -> (erlang:get({Target_N74807, '$class'})):toString(Target_N74807) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74896) -> (erlang:get({Target_N74896, '$class'})):toString(Target_N74896) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74985) -> (erlang:get({Target_N74985, '$class'})):toString(Target_N74985) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N75074) -> (erlang:get({Target_N75074, '$class'})):toString(Target_N75074) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N75163) -> (erlang:get({Target_N75163, '$class'})):toString(Target_N75163) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N75252) -> (erlang:get({Target_N75252, '$class'})):toString(Target_N75252) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N75341) -> (erlang:get({Target_N75341, '$class'})):toString(Target_N75341) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL9')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N75650) -> (erlang:get({Target_N75650, '$class'})):toString(Target_N75650) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'ID')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'END'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

