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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, streetAddress, undefined),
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
        (erlang:get({This, '$class'})):getAddressForm(This).

getAddressForm(This) ->
        erlang:put({This, userName}, (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):getParameter(Target_N66660, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, request}))),
        case (erlang:get({This, userName}) =:= undefined) of
            true ->
            erlang:put({This, userName}, (fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):getParameter(Target_N66745, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))) end)(erlang:get({This, request})));
            false -> ok
        end,
        erlang:put({This, streetAddress}, 'StreetAddress':new(erlang:get({This, request}))).

drop(This) ->
        try
        try
            Success = (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):drop(Target_N66878) end)('BillingAddressesEntity':new(erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}))),
            case (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):contains(Target_N66939, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66998) -> (erlang:get({Target_N66998, '$class'})):putF(Target_N66998, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop Admin table",
            case (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):contains(Target_N67112, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):put(Target_N67171, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N67329) -> (erlang:get({Target_N67329, '$class'})):createTable(Target_N67329) end)('BillingAddressesEntity':new(erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}))),
            case (fun(Target_N67390) -> (erlang:get({Target_N67390, '$class'})):contains(Target_N67390, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):putF(Target_N67449, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create user table",
            case (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):contains(Target_N67548, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):put(Target_N67607, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            BillingAddressesEntity = 'BillingAddressesEntity':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Result = (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):restoreTable(Target_N67868, BillingAddressesEntity, erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67933) -> (erlang:get({Target_N67933, '$class'})):contains(Target_N67933, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):putF(Target_N67992, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N68091) -> (erlang:get({Target_N68091, '$class'})):contains(Target_N68091, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):put(Target_N68150, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Backup Successful",
            Result = (fun(Target_N68338) -> (erlang:get({Target_N68338, '$class'})):backupTable(Target_N68338, 'BillingAddressesEntity':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N68423) -> (erlang:get({Target_N68423, '$class'})):contains(Target_N68423, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68482) -> (erlang:get({Target_N68482, '$class'})):putF(Target_N68482, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N68581) -> (erlang:get({Target_N68581, '$class'})):contains(Target_N68581, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68640) -> (erlang:get({Target_N68640, '$class'})):put(Target_N68640, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Successfully Added Billing Address",
            (fun(Target_N68806) -> (erlang:get({Target_N68806, '$class'})):add(Target_N68806, erlang:get({This, streetAddress})) end)((fun(Target_N68813) -> (erlang:get({Target_N68813, '$class'})):getInstance(Target_N68813, (fun(Target_N68838) -> (erlang:get({Target_N68838, '$class'})):getUserName(Target_N68838) end)(erlang:get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):contains(Target_N68878, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68937) -> (erlang:get({Target_N68937, '$class'})):putF(Target_N68937, Success, This, "add()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Billing Address",
            case (fun(Target_N69036) -> (erlang:get({Target_N69036, '$class'})):contains(Target_N69036, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):put(Target_N69095, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Successfully Updated Billing Address",
            (fun(Target_N69261) -> (erlang:get({Target_N69261, '$class'})):update(Target_N69261, erlang:get({This, streetAddress})) end)((fun(Target_N69268) -> (erlang:get({Target_N69268, '$class'})):getInstance(Target_N69268, (fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):getUserName(Target_N69293) end)(erlang:get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N69333) -> (erlang:get({Target_N69333, '$class'})):contains(Target_N69333, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69392) -> (erlang:get({Target_N69392, '$class'})):putF(Target_N69392, "Successfull update of a user Billing Address table", This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed update of a User Billing Address Table",
            case (fun(Target_N69487) -> (erlang:get({Target_N69487, '$class'})):contains(Target_N69487, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69546) -> (erlang:get({Target_N69546, '$class'})):put(Target_N69546, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setToShippingAddress(This) ->
        try
        try
            ShippingAddressesEntityFactory = 'ShippingAddressesEntityFactory':getInstance(),
            StreetAddress = (fun(Target_N69732) -> (erlang:get({Target_N69732, '$class'})):getDefault(Target_N69732) end)((erlang:get({ShippingAddressesEntityFactory, '$class'})):getInstance(ShippingAddressesEntityFactory, (fun(Target_N69756) -> (erlang:get({Target_N69756, '$class'})):getUserName(Target_N69756) end)(erlang:get({This, weblisketSession})))),
            case (StreetAddress =/= undefined) of
                true ->
                (fun(Target_N69836) -> (erlang:get({Target_N69836, '$class'})):add(Target_N69836, StreetAddress) end)((erlang:get({ShippingAddressesEntityFactory, '$class'})):getInstance(ShippingAddressesEntityFactory, (fun(Target_N69860) -> (erlang:get({Target_N69860, '$class'})):getUserName(Target_N69860) end)(erlang:get({This, weblisketSession}))));
                false ->
                throw({'$return', "No Shipping Address"})
            end,
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Set Billing address to Shipping Address",
            case (fun(Target_N69971) -> (erlang:get({Target_N69971, '$class'})):contains(Target_N69971, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):put(Target_N70030, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setToShippingAddress()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Billing Address",
            (fun(Target_N70196) -> (erlang:get({Target_N70196, '$class'})):remove(Target_N70196, (fun(Target_N70264) -> (erlang:get({Target_N70264, '$class'})):getId(Target_N70264) end)(erlang:get({This, streetAddress}))) end)((fun(Target_N70203) -> (erlang:get({Target_N70203, '$class'})):getInstance(Target_N70203, (fun(Target_N70228) -> (erlang:get({Target_N70228, '$class'})):getUserName(Target_N70228) end)(erlang:get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70291) -> (erlang:get({Target_N70291, '$class'})):contains(Target_N70291, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):putF(Target_N70350, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Billing Address",
            case (fun(Target_N70449) -> (erlang:get({Target_N70449, '$class'})):contains(Target_N70449, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70508) -> (erlang:get({Target_N70508, '$class'})):put(Target_N70508, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
        try
            Success = "Successfully Set Billing Address",
            (fun(Target_N70674) -> (erlang:get({Target_N70674, '$class'})):setDefault(Target_N70674, (fun(Target_N70729) -> (erlang:get({Target_N70729, '$class'})):getId(Target_N70729) end)(erlang:get({This, streetAddress}))) end)((fun(Target_N70681) -> (erlang:get({Target_N70681, '$class'})):getInstance(Target_N70681, (fun(Target_N70706) -> (erlang:get({Target_N70706, '$class'})):getUserName(Target_N70706) end)(erlang:get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70754) -> (erlang:get({Target_N70754, '$class'})):contains(Target_N70754, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70813) -> (erlang:get({Target_N70813, '$class'})):putF(Target_N70813, Success, This, "set()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set billing Address",
            case (fun(Target_N70912) -> (erlang:get({Target_N70912, '$class'})):contains(Target_N70912, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70971) -> (erlang:get({Target_N70971, '$class'})):put(Target_N70971, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "set()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

