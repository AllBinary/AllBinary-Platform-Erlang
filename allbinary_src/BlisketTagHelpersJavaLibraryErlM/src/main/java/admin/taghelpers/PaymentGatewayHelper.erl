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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.installer.Portion
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil
% import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, httpServletRequest, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'BasicTable':'$init'(This),
    init_fields(This),
        try
            erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
            erlang:put({This, httpServletRequest}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
            erlang:put({This, portion}, 'Portion':new(HashMap))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):contains(Target_N66445, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):put(Target_N66504, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

insert(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):getInstance(Target_N66702, erlang:get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (erlang:get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (fun(Target_N66772) -> (erlang:get({Target_N66772, '$class'})):getStoreName(Target_N66772) end)(erlang:get({This, weblisketSession}))),
            (fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):add(Target_N66797, PaymentGatewayInterface) end)('PaymentGatewayEntityFactory':getInstance()),
            Success = "Successfully Added New Payment Gateway",
            case (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):contains(Target_N66867, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):putF(Target_N66926, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add",
            case (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):contains(Target_N67034, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):put(Target_N67093, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):getInstance(Target_N67276, erlang:get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (erlang:get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (fun(Target_N67346) -> (erlang:get({Target_N67346, '$class'})):getStoreName(Target_N67346) end)(erlang:get({This, weblisketSession}))),
            case (fun(Target_N67371) -> (erlang:get({Target_N67371, '$class'})):contains(Target_N67371, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Gateway Name: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " HashMap="),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):toString(Target_N67579) end)((erlang:get({PaymentGatewayInterface, '$class'})):toHashMap(PaymentGatewayInterface, true))),
                (fun(Target_N67616) -> (erlang:get({Target_N67616, '$class'})):putF(Target_N67616, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N67668) -> (erlang:get({Target_N67668, '$class'})):update(Target_N67668, PaymentGatewayInterface) end)('PaymentGatewayEntityFactory':getInstance()),
            Success = "Successfully Updated Payment Gateway information",
            case (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):contains(Target_N67738, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):putF(Target_N67797, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update payment gateway information",
            case (fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):contains(Target_N67905, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):put(Target_N67964, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br/>"]), "Exception: "]), E]), "<br/>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):getInstance(Target_N68147, erlang:get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (erlang:get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):getStoreName(Target_N68217) end)(erlang:get({This, weblisketSession}))),
            StoreName = (erlang:get({PaymentGatewayInterface, '$class'})):getStoreName(PaymentGatewayInterface),
            GatewayName = (erlang:get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface),
            (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):remove(Target_N68328, StoreName, (fun(Target_N68361) -> (erlang:get({Target_N68361, '$class'})):get(Target_N68361, GatewayName) end)('BasicPaymentTypeUtil':getInstance())) end)('PaymentGatewayEntityFactory':getInstance()),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Successfully Removed payment gateway where store name="),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, StoreName),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and gateway name="),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, GatewayName),
            Success = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N68600) -> (erlang:get({Target_N68600, '$class'})):contains(Target_N68600, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68659) -> (erlang:get({Target_N68659, '$class'})):putF(Target_N68659, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove payment gateway from table",
            case (fun(Target_N68767) -> (erlang:get({Target_N68767, '$class'})):contains(Target_N68767, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68826) -> (erlang:get({Target_N68826, '$class'})):put(Target_N68826, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "remove()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br/>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N69009) -> (erlang:get({Target_N69009, '$class'})):dropTable(Target_N69009) end)('PaymentGatewayEntityFactory':getInstance()),
            case (fun(Target_N69052) -> (erlang:get({Target_N69052, '$class'})):contains(Target_N69052, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):putF(Target_N69111, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop payment transaction result table",
            case (fun(Target_N69225) -> (erlang:get({Target_N69225, '$class'})):contains(Target_N69225, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69284) -> (erlang:get({Target_N69284, '$class'})):put(Target_N69284, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N69442) -> (erlang:get({Target_N69442, '$class'})):createTable(Target_N69442) end)('PaymentGatewayEntityFactory':getInstance()),
            case (fun(Target_N69485) -> (erlang:get({Target_N69485, '$class'})):contains(Target_N69485, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69544) -> (erlang:get({Target_N69544, '$class'})):putF(Target_N69544, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create payment transaction result table",
            case (fun(Target_N69643) -> (erlang:get({Target_N69643, '$class'})):contains(Target_N69643, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):put(Target_N69702, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N69890) -> (erlang:get({Target_N69890, '$class'})):restoreTable(Target_N69890, 'PaymentGatewayEntityFactory':getInstance(), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69963) -> (erlang:get({Target_N69963, '$class'})):contains(Target_N69963, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70022) -> (erlang:get({Target_N70022, '$class'})):putF(Target_N70022, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N70121) -> (erlang:get({Target_N70121, '$class'})):contains(Target_N70121, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70180) -> (erlang:get({Target_N70180, '$class'})):put(Target_N70180, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N70368) -> (erlang:get({Target_N70368, '$class'})):backupTable(Target_N70368, 'PaymentGatewayEntityFactory':getInstance()) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N70430) -> (erlang:get({Target_N70430, '$class'})):contains(Target_N70430, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70489) -> (erlang:get({Target_N70489, '$class'})):putF(Target_N70489, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):contains(Target_N70588, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70647) -> (erlang:get({Target_N70647, '$class'})):put(Target_N70647, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

