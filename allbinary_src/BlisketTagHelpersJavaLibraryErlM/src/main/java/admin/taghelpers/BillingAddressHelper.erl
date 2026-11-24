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
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BillingAddressHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Table']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Table', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, stringUtil}, 'StringUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, streetAddress, undefined),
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
        (get({This, '$class'})):getAddressForm(This).

getAddressForm(This) ->
        put({This, userName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('UserData', 'USERNAME')))),
        case (get({This, userName}) =:= undefined) of
            true ->
            put({This, userName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))));
            false -> ok
        end,
        put({This, streetAddress}, 'StreetAddress':new(get({This, request}))).

drop(This) ->
        try
        try
            Success = (fun(Target_N66878) -> (get({Target_N66878, '$class'})):drop(Target_N66878) end)('BillingAddressesEntity':new(get({get({This, stringUtil}), 'EMPTY_STRING'}))),
            case (fun(Target_N66939) -> (get({Target_N66939, '$class'})):contains(Target_N66939, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, commonStrings}), 'DROP'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop Admin table",
            case (fun(Target_N67112) -> (get({Target_N67112, '$class'})):contains(Target_N67112, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Success = (fun(Target_N67329) -> (get({Target_N67329, '$class'})):createTable(Target_N67329) end)('BillingAddressesEntity':new(get({get({This, stringUtil}), 'EMPTY_STRING'}))),
            case (fun(Target_N67390) -> (get({Target_N67390, '$class'})):contains(Target_N67390, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "create()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N67548) -> (get({Target_N67548, '$class'})):contains(Target_N67548, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            BillingAddressesEntity = 'BillingAddressesEntity':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Result = (fun(Target_N67868) -> (get({Target_N67868, '$class'})):restoreTable(Target_N67868, BillingAddressesEntity, get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67933) -> (get({Target_N67933, '$class'})):contains(Target_N67933, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N68091) -> (get({Target_N68091, '$class'})):contains(Target_N68091, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Result = (fun(Target_N68338) -> (get({Target_N68338, '$class'})):backupTable(Target_N68338, 'BillingAddressesEntity':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N68423) -> (get({Target_N68423, '$class'})):contains(Target_N68423, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N68581) -> (get({Target_N68581, '$class'})):contains(Target_N68581, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Successfully Added Billing Address",
            (fun(Target_N68806) -> (get({Target_N68806, '$class'})):add(Target_N68806, get({This, streetAddress})) end)((fun(Target_N68813) -> (get({Target_N68813, '$class'})):getInstance(Target_N68813, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N68878) -> (get({Target_N68878, '$class'})):contains(Target_N68878, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "add()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Billing Address",
            case (fun(Target_N69036) -> (get({Target_N69036, '$class'})):contains(Target_N69036, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Successfully Updated Billing Address",
            (fun(Target_N69261) -> (get({Target_N69261, '$class'})):update(Target_N69261, get({This, streetAddress})) end)((fun(Target_N69268) -> (get({Target_N69268, '$class'})):getInstance(Target_N69268, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N69333) -> (get({Target_N69333, '$class'})):contains(Target_N69333, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Successfull update of a user Billing Address table", This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed update of a User Billing Address Table",
            case (fun(Target_N69487) -> (get({Target_N69487, '$class'})):contains(Target_N69487, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setToShippingAddress(This) ->
        try
        try
            ShippingAddressesEntityFactory = 'ShippingAddressesEntityFactory':getInstance(),
            StreetAddress = (fun(Target_N69732) -> (get({Target_N69732, '$class'})):getDefault(Target_N69732) end)((get({ShippingAddressesEntityFactory, '$class'})):getInstance(ShippingAddressesEntityFactory, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})))),
            case (StreetAddress =/= undefined) of
                true ->
                (fun(Target_N69836) -> (get({Target_N69836, '$class'})):add(Target_N69836, StreetAddress) end)((get({ShippingAddressesEntityFactory, '$class'})):getInstance(ShippingAddressesEntityFactory, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))));
                false ->
                throw({'$return', "No Shipping Address"})
            end,
            throw({'$return', get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Set Billing address to Shipping Address",
            case (fun(Target_N69971) -> (get({Target_N69971, '$class'})):contains(Target_N69971, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setToShippingAddress()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Billing Address",
            (fun(Target_N70196) -> (get({Target_N70196, '$class'})):remove(Target_N70196, (get({get({This, streetAddress}), '$class'})):getId(get({This, streetAddress}))) end)((fun(Target_N70203) -> (get({Target_N70203, '$class'})):getInstance(Target_N70203, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70291) -> (get({Target_N70291, '$class'})):contains(Target_N70291, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Billing Address",
            case (fun(Target_N70449) -> (get({Target_N70449, '$class'})):contains(Target_N70449, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
        try
            Success = "Successfully Set Billing Address",
            (fun(Target_N70674) -> (get({Target_N70674, '$class'})):setDefault(Target_N70674, (get({get({This, streetAddress}), '$class'})):getId(get({This, streetAddress}))) end)((fun(Target_N70681) -> (get({Target_N70681, '$class'})):getInstance(Target_N70681, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70754) -> (get({Target_N70754, '$class'})):contains(Target_N70754, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "set()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set billing Address",
            case (fun(Target_N70912) -> (get({Target_N70912, '$class'})):contains(Target_N70912, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "set()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

