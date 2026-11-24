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
% import org.allbinary.business.user.commerce.money.payment.PaymentFactory
% import org.allbinary.business.user.commerce.money.payment.PaymentInterface
% import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity
% import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Table']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Table', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, value, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'Table':'$init'(This),
    init_fields(This),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        put({This, portion}, 'Portion':new(HashMap)),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, value}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), "VALUE")).

insert(This) ->
        try
        try
            Success = "Successfully Added Payment",
            PaymentEntity = (fun(Target_N66638) -> (get({Target_N66638, '$class'})):getPaymentEntityInstance(Target_N66638) end)('PaymentEntityFactory':getInstance()),
            PaymentInterface = 'PaymentFactory':getInstance(get({This, request})),
            (get({PaymentEntity, '$class'})):add(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), PaymentInterface),
            (get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), (get({PaymentEntity, '$class'})):getLastId(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})))),
            case (fun(Target_N66883) -> (get({Target_N66883, '$class'})):contains(Target_N66883, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "addPayment()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Payment",
            case (fun(Target_N67041) -> (get({Target_N67041, '$class'})):contains(Target_N67041, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "addPayment()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

select(This) ->
        try
        try
            Success = "Successfully Selected Payment",
            PaymentEntity = (fun(Target_N67274) -> (get({Target_N67274, '$class'})):getPaymentEntityInstance(Target_N67274) end)('PaymentEntityFactory':getInstance()),
            (get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), get({This, value})),
            case (fun(Target_N67385) -> (get({Target_N67385, '$class'})):contains(Target_N67385, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "selectPayment()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to select Payment",
            case (fun(Target_N67543) -> (get({Target_N67543, '$class'})):contains(Target_N67543, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "selectPayment()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Payment",
            PaymentEntity = (fun(Target_N67776) -> (get({Target_N67776, '$class'})):getPaymentEntityInstance(Target_N67776) end)('PaymentEntityFactory':getInstance()),
            (get({PaymentEntity, '$class'})):remove(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), get({This, value})),
            PaymentInterface = (get({PaymentEntity, '$class'})):getDefault(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))),
            case (PaymentInterface =:= undefined) of
                true ->
                (get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), (get({PaymentEntity, '$class'})):getLastId(PaymentEntity, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))));
                false -> ok
            end,
            case (fun(Target_N68074) -> (get({Target_N68074, '$class'})):contains(Target_N68074, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "removePayment()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Payment",
            case (fun(Target_N68232) -> (get({Target_N68232, '$class'})):contains(Target_N68232, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "removePayment()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            PaymentEntity = (fun(Target_N68434) -> (get({Target_N68434, '$class'})):getPaymentEntityInstance(Target_N68434) end)('PaymentEntityFactory':getInstance()),
            Success = (get({PaymentEntity, '$class'})):dropTable(PaymentEntity),
            case (fun(Target_N68520) -> (get({Target_N68520, '$class'})):contains(Target_N68520, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, commonStrings}), 'DROP'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop Admin table",
            case (fun(Target_N68693) -> (get({Target_N68693, '$class'})):contains(Target_N68693, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            PaymentEntity = (fun(Target_N68910) -> (get({Target_N68910, '$class'})):getPaymentEntityInstance(Target_N68910) end)('PaymentEntityFactory':getInstance()),
            Success = (get({PaymentEntity, '$class'})):createTable(PaymentEntity),
            case (fun(Target_N68996) -> (get({Target_N68996, '$class'})):contains(Target_N68996, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "create()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N69154) -> (get({Target_N69154, '$class'})):contains(Target_N69154, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Result = (fun(Target_N69401) -> (get({Target_N69401, '$class'})):restoreTable(Target_N69401, (fun(Target_N69426) -> (get({Target_N69426, '$class'})):getPaymentEntityInstance(Target_N69426) end)('PaymentEntityFactory':getInstance()), get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69479) -> (get({Target_N69479, '$class'})):contains(Target_N69479, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N69637) -> (get({Target_N69637, '$class'})):contains(Target_N69637, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Success = "Backup Successful",
            Result = (fun(Target_N69884) -> (get({Target_N69884, '$class'})):backupTable(Target_N69884, (fun(Target_N69909) -> (get({Target_N69909, '$class'})):getPaymentEntityInstance(Target_N69909) end)('PaymentEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69954) -> (get({Target_N69954, '$class'})):contains(Target_N69954, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70112) -> (get({Target_N70112, '$class'})):contains(Target_N70112, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
update(This) ->
        get({get({This, commonStrings}), 'NOT_IMPLEMENTED'}).

