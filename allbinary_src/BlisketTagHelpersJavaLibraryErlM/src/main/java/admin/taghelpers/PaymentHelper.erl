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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, value, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'Table':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        erlang:put({This, portion}, 'Portion':new(HashMap)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, value}, (fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):getParameter(Target_N66535, "VALUE") end)(erlang:get({This, request}))).

insert(This) ->
        try
        try
            Success = "Successfully Added Payment",
            PaymentEntity = (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):getPaymentEntityInstance(Target_N66638) end)('PaymentEntityFactory':getInstance()),
            PaymentInterface = 'PaymentFactory':getInstance(erlang:get({This, request})),
            (erlang:get({PaymentEntity, '$class'})):add(PaymentEntity, (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):getUserName(Target_N66755) end)(erlang:get({This, weblisketSession})), PaymentInterface),
            (erlang:get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (fun(Target_N66805) -> (erlang:get({Target_N66805, '$class'})):getUserName(Target_N66805) end)(erlang:get({This, weblisketSession})), (erlang:get({PaymentEntity, '$class'})):getLastId(PaymentEntity, (fun(Target_N66854) -> (erlang:get({Target_N66854, '$class'})):getUserName(Target_N66854) end)(erlang:get({This, weblisketSession})))),
            case (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):contains(Target_N66883, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):putF(Target_N66942, Success, This, "addPayment()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Payment",
            case (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):contains(Target_N67041, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):put(Target_N67100, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addPayment()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

select(This) ->
        try
        try
            Success = "Successfully Selected Payment",
            PaymentEntity = (fun(Target_N67274) -> (erlang:get({Target_N67274, '$class'})):getPaymentEntityInstance(Target_N67274) end)('PaymentEntityFactory':getInstance()),
            (erlang:get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):getUserName(Target_N67334) end)(erlang:get({This, weblisketSession})), erlang:get({This, value})),
            case (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):contains(Target_N67385, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):putF(Target_N67444, Success, This, "selectPayment()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to select Payment",
            case (fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):contains(Target_N67543, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):put(Target_N67602, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "selectPayment()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Payment",
            PaymentEntity = (fun(Target_N67776) -> (erlang:get({Target_N67776, '$class'})):getPaymentEntityInstance(Target_N67776) end)('PaymentEntityFactory':getInstance()),
            (erlang:get({PaymentEntity, '$class'})):remove(PaymentEntity, (fun(Target_N67836) -> (erlang:get({Target_N67836, '$class'})):getUserName(Target_N67836) end)(erlang:get({This, weblisketSession})), erlang:get({This, value})),
            PaymentInterface = (erlang:get({PaymentEntity, '$class'})):getDefault(PaymentEntity, (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):getUserName(Target_N67912) end)(erlang:get({This, weblisketSession}))),
            case (PaymentInterface =:= undefined) of
                true ->
                (erlang:get({PaymentEntity, '$class'})):setDefault(PaymentEntity, (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):getUserName(Target_N67993) end)(erlang:get({This, weblisketSession})), (erlang:get({PaymentEntity, '$class'})):getLastId(PaymentEntity, (fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):getUserName(Target_N68042) end)(erlang:get({This, weblisketSession}))));
                false -> ok
            end,
            case (fun(Target_N68074) -> (erlang:get({Target_N68074, '$class'})):contains(Target_N68074, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68133) -> (erlang:get({Target_N68133, '$class'})):putF(Target_N68133, Success, This, "removePayment()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Payment",
            case (fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):contains(Target_N68232, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68291) -> (erlang:get({Target_N68291, '$class'})):put(Target_N68291, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removePayment()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            PaymentEntity = (fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):getPaymentEntityInstance(Target_N68434) end)('PaymentEntityFactory':getInstance()),
            Success = (erlang:get({PaymentEntity, '$class'})):dropTable(PaymentEntity),
            case (fun(Target_N68520) -> (erlang:get({Target_N68520, '$class'})):contains(Target_N68520, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68579) -> (erlang:get({Target_N68579, '$class'})):putF(Target_N68579, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop Admin table",
            case (fun(Target_N68693) -> (erlang:get({Target_N68693, '$class'})):contains(Target_N68693, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68752) -> (erlang:get({Target_N68752, '$class'})):put(Target_N68752, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            PaymentEntity = (fun(Target_N68910) -> (erlang:get({Target_N68910, '$class'})):getPaymentEntityInstance(Target_N68910) end)('PaymentEntityFactory':getInstance()),
            Success = (erlang:get({PaymentEntity, '$class'})):createTable(PaymentEntity),
            case (fun(Target_N68996) -> (erlang:get({Target_N68996, '$class'})):contains(Target_N68996, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69055) -> (erlang:get({Target_N69055, '$class'})):putF(Target_N69055, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N69154) -> (erlang:get({Target_N69154, '$class'})):contains(Target_N69154, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69213) -> (erlang:get({Target_N69213, '$class'})):put(Target_N69213, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N69401) -> (erlang:get({Target_N69401, '$class'})):restoreTable(Target_N69401, (fun(Target_N69426) -> (erlang:get({Target_N69426, '$class'})):getPaymentEntityInstance(Target_N69426) end)('PaymentEntityFactory':getInstance()), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69479) -> (erlang:get({Target_N69479, '$class'})):contains(Target_N69479, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69538) -> (erlang:get({Target_N69538, '$class'})):putF(Target_N69538, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N69637) -> (erlang:get({Target_N69637, '$class'})):contains(Target_N69637, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69696) -> (erlang:get({Target_N69696, '$class'})):put(Target_N69696, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Backup Successful",
            Result = (fun(Target_N69884) -> (erlang:get({Target_N69884, '$class'})):backupTable(Target_N69884, (fun(Target_N69909) -> (erlang:get({Target_N69909, '$class'})):getPaymentEntityInstance(Target_N69909) end)('PaymentEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N69954) -> (erlang:get({Target_N69954, '$class'})):contains(Target_N69954, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70013) -> (erlang:get({Target_N70013, '$class'})):putF(Target_N70013, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N70112) -> (erlang:get({Target_N70112, '$class'})):contains(Target_N70112, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70171) -> (erlang:get({Target_N70171, '$class'})):put(Target_N70171, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
update(This) ->
        erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}).

