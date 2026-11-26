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
    'BasicTable':'$init'(This),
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
            Success = (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):drop(Target_N66878) end)('ShippingAddressesEntity':new(erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}))),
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
            Success = (fun(Target_N67329) -> (erlang:get({Target_N67329, '$class'})):createTable(Target_N67329) end)('ShippingAddressesEntity':new(erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}))),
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
            Result = (fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):restoreTable(Target_N67795, 'ShippingAddressesEntity':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):contains(Target_N67888, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67947) -> (erlang:get({Target_N67947, '$class'})):putF(Target_N67947, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N68046) -> (erlang:get({Target_N68046, '$class'})):contains(Target_N68046, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68105) -> (erlang:get({Target_N68105, '$class'})):put(Target_N68105, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Backup Successful",
            Result = (fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):backupTable(Target_N68293, 'ShippingAddressesEntity':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):contains(Target_N68378, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68437) -> (erlang:get({Target_N68437, '$class'})):putF(Target_N68437, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N68536) -> (erlang:get({Target_N68536, '$class'})):contains(Target_N68536, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68595) -> (erlang:get({Target_N68595, '$class'})):put(Target_N68595, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Successfully Added Shipping Address",
            (fun(Target_N68761) -> (erlang:get({Target_N68761, '$class'})):add(Target_N68761, erlang:get({This, streetAddress})) end)((fun(Target_N68768) -> (erlang:get({Target_N68768, '$class'})):getInstance(Target_N68768, (fun(Target_N68793) -> (erlang:get({Target_N68793, '$class'})):getUserName(Target_N68793) end)(erlang:get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):contains(Target_N68833, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68892) -> (erlang:get({Target_N68892, '$class'})):putF(Target_N68892, Success, This, "insert") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Shipping streetAddress",
            case (fun(Target_N68991) -> (erlang:get({Target_N68991, '$class'})):contains(Target_N68991, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69050) -> (erlang:get({Target_N69050, '$class'})):put(Target_N69050, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Successfully Updated Shipping Address",
            (fun(Target_N69216) -> (erlang:get({Target_N69216, '$class'})):update(Target_N69216, erlang:get({This, streetAddress})) end)((fun(Target_N69223) -> (erlang:get({Target_N69223, '$class'})):getInstance(Target_N69223, (fun(Target_N69248) -> (erlang:get({Target_N69248, '$class'})):getUserName(Target_N69248) end)(erlang:get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):contains(Target_N69288, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69347) -> (erlang:get({Target_N69347, '$class'})):putF(Target_N69347, "Successfull update of a Users Shipping Address table", This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed update of a Users Shipping Address Table",
            case (fun(Target_N69442) -> (erlang:get({Target_N69442, '$class'})):contains(Target_N69442, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69501) -> (erlang:get({Target_N69501, '$class'})):put(Target_N69501, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setToBillingAddress(This) ->
        try
        try
            StreetAddress = (fun(Target_N69644) -> (erlang:get({Target_N69644, '$class'})):getDefault(Target_N69644) end)((fun(Target_N69651) -> (erlang:get({Target_N69651, '$class'})):getInstance(Target_N69651, (fun(Target_N69676) -> (erlang:get({Target_N69676, '$class'})):getUserName(Target_N69676) end)(erlang:get({This, weblisketSession}))) end)('BillingAddressesEntityFactory':getInstance())),
            case (StreetAddress =/= undefined) of
                true ->
                (fun(Target_N69756) -> (erlang:get({Target_N69756, '$class'})):add(Target_N69756, StreetAddress) end)((fun(Target_N69763) -> (erlang:get({Target_N69763, '$class'})):getInstance(Target_N69763, (fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):getUserName(Target_N69788) end)(erlang:get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance()));
                false ->
                throw({'$return', "No Billing Address"})
            end,
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed Setting Shipping address to Billing Address",
            case (fun(Target_N69899) -> (erlang:get({Target_N69899, '$class'})):contains(Target_N69899, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69958) -> (erlang:get({Target_N69958, '$class'})):put(Target_N69958, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setToBillingAddress()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully Removed Shipping Address",
            (fun(Target_N70124) -> (erlang:get({Target_N70124, '$class'})):remove(Target_N70124, (fun(Target_N70192) -> (erlang:get({Target_N70192, '$class'})):getId(Target_N70192) end)(erlang:get({This, streetAddress}))) end)((fun(Target_N70131) -> (erlang:get({Target_N70131, '$class'})):getInstance(Target_N70131, (fun(Target_N70156) -> (erlang:get({Target_N70156, '$class'})):getUserName(Target_N70156) end)(erlang:get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70219) -> (erlang:get({Target_N70219, '$class'})):contains(Target_N70219, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70278) -> (erlang:get({Target_N70278, '$class'})):putF(Target_N70278, Success, This, "remove()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove Shipping Address",
            case (fun(Target_N70377) -> (erlang:get({Target_N70377, '$class'})):contains(Target_N70377, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70436) -> (erlang:get({Target_N70436, '$class'})):put(Target_N70436, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "remove()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
        try
            Success = "Successfully Set Shipping Address",
            (fun(Target_N70602) -> (erlang:get({Target_N70602, '$class'})):setDefault(Target_N70602, (fun(Target_N70657) -> (erlang:get({Target_N70657, '$class'})):getId(Target_N70657) end)(erlang:get({This, streetAddress}))) end)((fun(Target_N70609) -> (erlang:get({Target_N70609, '$class'})):getInstance(Target_N70609, (fun(Target_N70634) -> (erlang:get({Target_N70634, '$class'})):getUserName(Target_N70634) end)(erlang:get({This, weblisketSession}))) end)('ShippingAddressesEntityFactory':getInstance())),
            case (fun(Target_N70682) -> (erlang:get({Target_N70682, '$class'})):contains(Target_N70682, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70741) -> (erlang:get({Target_N70741, '$class'})):putF(Target_N70741, Success, This, "set()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to set Shipping Address",
            case (fun(Target_N70840) -> (erlang:get({Target_N70840, '$class'})):contains(Target_N70840, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70899) -> (erlang:get({Target_N70899, '$class'})):put(Target_N70899, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "set()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

