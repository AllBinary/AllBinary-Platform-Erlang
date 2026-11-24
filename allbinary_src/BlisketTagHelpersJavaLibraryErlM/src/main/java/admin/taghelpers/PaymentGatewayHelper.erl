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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, httpServletRequest, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'BasicTable':'$init'(This),
    init_fields(This),
        try
            put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
            put({This, httpServletRequest}, (get({PageContext, '$class'})):getRequest(PageContext)),
            put({This, portion}, 'Portion':new(HashMap))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66445) -> (get({Target_N66445, '$class'})):contains(Target_N66445, get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}), E);
                false -> ok
            end,
            erlang:error(E)
        end.

insert(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N66702) -> (get({Target_N66702, '$class'})):getInstance(Target_N66702, get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (get({get({This, weblisketSession}), '$class'})):getStoreName(get({This, weblisketSession}))),
            (fun(Target_N66797) -> (get({Target_N66797, '$class'})):add(Target_N66797, PaymentGatewayInterface) end)('PaymentGatewayEntityFactory':getInstance()),
            Success = "Successfully Added New Payment Gateway",
            case (fun(Target_N66867) -> (get({Target_N66867, '$class'})):contains(Target_N66867, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add",
            case (fun(Target_N67034) -> (get({Target_N67034, '$class'})):contains(Target_N67034, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N67276) -> (get({Target_N67276, '$class'})):getInstance(Target_N67276, get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (get({get({This, weblisketSession}), '$class'})):getStoreName(get({This, weblisketSession}))),
            case (fun(Target_N67371) -> (get({Target_N67371, '$class'})):contains(Target_N67371, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Gateway Name: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface)),
                (get({StringBuffer, '$class'})):append(StringBuffer, " HashMap="),
                (get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67579) -> (get({Target_N67579, '$class'})):toString(Target_N67579) end)((get({PaymentGatewayInterface, '$class'})):toHashMap(PaymentGatewayInterface, true))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "update()");
                false -> ok
            end,
            (fun(Target_N67668) -> (get({Target_N67668, '$class'})):update(Target_N67668, PaymentGatewayInterface) end)('PaymentGatewayEntityFactory':getInstance()),
            Success = "Successfully Updated Payment Gateway information",
            case (fun(Target_N67738) -> (get({Target_N67738, '$class'})):contains(Target_N67738, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update payment gateway information",
            case (fun(Target_N67905) -> (get({Target_N67905, '$class'})):contains(Target_N67905, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br/>"]), "Exception: "]), E]), "<br/>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            PaymentGatewayInterface = (fun(Target_N68147) -> (get({Target_N68147, '$class'})):getInstance(Target_N68147, get({This, httpServletRequest})) end)('PaymentGatewayInterfaceFactory':new()),
            (get({PaymentGatewayInterface, '$class'})):setStoreName(PaymentGatewayInterface, (get({get({This, weblisketSession}), '$class'})):getStoreName(get({This, weblisketSession}))),
            StoreName = (get({PaymentGatewayInterface, '$class'})):getStoreName(PaymentGatewayInterface),
            GatewayName = (get({PaymentGatewayInterface, '$class'})):getName(PaymentGatewayInterface),
            (fun(Target_N68328) -> (get({Target_N68328, '$class'})):remove(Target_N68328, StoreName, (fun(Target_N68361) -> (get({Target_N68361, '$class'})):get(Target_N68361, GatewayName) end)('BasicPaymentTypeUtil':getInstance())) end)('PaymentGatewayEntityFactory':getInstance()),
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Successfully Removed payment gateway where store name="),
            (get({StringBuffer, '$class'})):append(StringBuffer, StoreName),
            (get({StringBuffer, '$class'})):append(StringBuffer, " and gateway name="),
            (get({StringBuffer, '$class'})):append(StringBuffer, GatewayName),
            Success = (get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N68600) -> (get({Target_N68600, '$class'})):contains(Target_N68600, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([Success, "<br/>"])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove payment gateway from table",
            case (fun(Target_N68767) -> (get({Target_N68767, '$class'})):contains(Target_N68767, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "remove()", E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br/>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N69009) -> (get({Target_N69009, '$class'})):dropTable(Target_N69009) end)('PaymentGatewayEntityFactory':getInstance()),
            case (fun(Target_N69052) -> (get({Target_N69052, '$class'})):contains(Target_N69052, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, commonStrings}), 'DROP'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop payment transaction result table",
            case (fun(Target_N69225) -> (get({Target_N69225, '$class'})):contains(Target_N69225, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'DROP'}), E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N69442) -> (get({Target_N69442, '$class'})):createTable(Target_N69442) end)('PaymentGatewayEntityFactory':getInstance()),
            case (fun(Target_N69485) -> (get({Target_N69485, '$class'})):contains(Target_N69485, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "create()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create payment transaction result table",
            case (fun(Target_N69643) -> (get({Target_N69643, '$class'})):contains(Target_N69643, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N69890) -> (get({Target_N69890, '$class'})):restoreTable(Target_N69890, 'PaymentGatewayEntityFactory':getInstance(), get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69963) -> (get({Target_N69963, '$class'})):contains(Target_N69963, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N70121) -> (get({Target_N70121, '$class'})):contains(Target_N70121, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N70368) -> (get({Target_N70368, '$class'})):backupTable(Target_N70368, 'PaymentGatewayEntityFactory':getInstance()) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N70430) -> (get({Target_N70430, '$class'})):contains(Target_N70430, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70588) -> (get({Target_N70588, '$class'})):contains(Target_N70588, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

