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
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ShippingAddressHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTable', Function, Arguments).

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
    'BasicTable':'$init'(This),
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
            Success = (fun(Target_N66878) -> (get({Target_N66878, '$class'})):drop(Target_N66878) end)('ShippingAddressesEntity':new(get({get({This, stringUtil}), 'EMPTY_STRING'}))),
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
            Success = (fun(Target_N67329) -> (get({Target_N67329, '$class'})):createTable(Target_N67329) end)('ShippingAddressesEntity':new(get({get({This, stringUtil}), 'EMPTY_STRING'}))),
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
            Result = (fun(Target_N67795) -> (get({Target_N67795, '$class'})):restoreTable(Target_N67795, 'ShippingAddressesEntity':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'})), get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67888) -> (get({Target_N67888, '$class'})):contains(Target_N67888, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "restore()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N68046) -> (get({Target_N68046, '$class'})):contains(Target_N68046, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Result = (fun(Target_N68293) -> (get({Target_N68293, '$class'})):backupTable(Target_N68293, 'ShippingAddressesEntity':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N68378) -> (get({Target_N68378, '$class'})):contains(Target_N68378, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "backup()");
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N68536) -> (get({Target_N68536, '$class'})):contains(Target_N68536, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            Success = "Successfully Added Shipping Address",
            (fun(Target_N68761) -> (get({Target_N68761, '$class'})):add(Target_N68761, get({This, streetAddress})) end)((fun(Target_N68768) -> (get({Target_N68768, '$class'})):getInstance(Target_N68768, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N68833) -> (get({Target_N68833, '$class'})):contains(Target_N68833, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Shipping streetAddress",
            case (fun(Target_N68991) -> (get({Target_N68991, '$class'})):contains(Target_N68991, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "insert", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Successfully Updated Shipping Address",
            (fun(Target_N69216) -> (get({Target_N69216, '$class'})):update(Target_N69216, get({This, streetAddress})) end)((fun(Target_N69223) -> (get({Target_N69223, '$class'})):getInstance(Target_N69223, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N69288) -> (get({Target_N69288, '$class'})):contains(Target_N69288, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Successfull update of a Users Shipping Address table", This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed update of a Users Shipping Address Table",
            case (fun(Target_N69442) -> (get({Target_N69442, '$class'})):contains(Target_N69442, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setToBillingAddress(This) ->
        try
        try
            StreetAddress = (fun(Target_N69644) -> (get({Target_N69644, '$class'})):getDefault(Target_N69644) end)((fun(Target_N69651) -> (get({Target_N69651, '$class'})):getInstance(Target_N69651, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (StreetAddress =/= undefined) of
                true ->
                (fun(Target_N69756) -> (get({Target_N69756, '$class'})):add(Target_N69756, StreetAddress) end)((fun(Target_N69763) -> (get({Target_N69763, '$class'})):getInstance(Target_N69763, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance()));
                false ->
                throw({'$return', "No Billing Address"})
            end,
            throw({'$return', get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed Setting Shipping address to Billing Address",
            case (fun(Target_N69899) -> (get({Target_N69899, '$class'})):contains(Target_N69899, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setToBillingAddress()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Shipping Address",
            (fun(Target_N70124) -> (get({Target_N70124, '$class'})):remove(Target_N70124, (get({get({This, streetAddress}), '$class'})):getId(get({This, streetAddress}))) end)((fun(Target_N70131) -> (get({Target_N70131, '$class'})):getInstance(Target_N70131, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70219) -> (get({Target_N70219, '$class'})):contains(Target_N70219, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "remove()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Shipping Address",
            case (fun(Target_N70377) -> (get({Target_N70377, '$class'})):contains(Target_N70377, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "remove()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
        try
            Success = "Successfully Set Shipping Address",
            (fun(Target_N70602) -> (get({Target_N70602, '$class'})):setDefault(Target_N70602, (get({get({This, streetAddress}), '$class'})):getId(get({This, streetAddress}))) end)((fun(Target_N70609) -> (get({Target_N70609, '$class'})):getInstance(Target_N70609, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70682) -> (get({Target_N70682, '$class'})):contains(Target_N70682, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "set()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set Shipping Address",
            case (fun(Target_N70840) -> (get({Target_N70840, '$class'})):contains(Target_N70840, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "set()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

