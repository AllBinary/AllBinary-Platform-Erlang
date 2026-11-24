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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.PageContext
% import admin.tags.AbTagData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import tags.HelperTag
% import views.admin.inventory.InventoryItemView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventoryRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, itemInterface, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        InventoryTag = (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get(allbinary_java:static_key('AbTagData', 'PARENT'))),
        ItemView = (fun(Target_N66299) -> (get({Target_N66299, '$class'})):getInventoryItemView(Target_N66299, InventoryTag) end)('InventoryItemViewParentTagHelper':getInstance()),
        put({This, itemInterface}, (get({ItemView, '$class'})):getItemInterface(ItemView)).

% throws Exception
insert(This) ->
        try
        try
            DataMappingInterface = (get({This, '$class'})):getItemInterface(This),
            Values = (get({DataMappingInterface, '$class'})):toVector(DataMappingInterface),
            (fun(Target_N66560) -> (get({Target_N66560, '$class'})):insert(Target_N66560, Values) end)((fun(Target_N66567) -> (get({Target_N66567, '$class'})):getInventoryEntityInstance(Target_N66567) end)('InventoryEntityFactory':getInstance())),
            Success = "Successfully Added Product",
            case (fun(Target_N66638) -> (get({Target_N66638, '$class'})):contains(Target_N66638, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add item to Inventory",
            case (fun(Target_N66796) -> (get({Target_N66796, '$class'})):contains(Target_N66796, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            DataMappingInterface = (get({This, '$class'})):getItemInterface(This),
            Id = (get({DataMappingInterface, '$class'})):getKey(DataMappingInterface),
            (fun(Target_N67106) -> (get({Target_N67106, '$class'})):deleteWhere(Target_N67106, get({get({This, basicItemData}), 'ID'}), Id) end)((fun(Target_N67113) -> (get({Target_N67113, '$class'})):getInventoryEntityInstance(Target_N67113) end)('InventoryEntityFactory':getInstance())),
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Successfully Removed the item with "),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'ID'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, "="),
            (get({StringBuffer, '$class'})):append(StringBuffer, Id),
            (get({StringBuffer, '$class'})):append(StringBuffer, " from to the Inventory table"),
            Success = (get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N67402) -> (get({Target_N67402, '$class'})):contains(Target_N67402, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, get({get({This, tagStrings}), 'DO_START_TAG'}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to remove item with from Inventory",
            case (fun(Target_N67572) -> (get({Target_N67572, '$class'})):contains(Target_N67572, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, tagStrings}), 'DO_START_TAG'}), E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            (get({This, '$class'})):delete(This),
            (get({This, '$class'})):insert(This),
            Success = "Item Successfully Updated",
            case (fun(Target_N67847) -> (get({Target_N67847, '$class'})):contains(Target_N67847, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed To Update Item",
            case (fun(Target_N68005) -> (get({Target_N68005, '$class'})):contains(Target_N68005, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getItemInterface(This) ->
        get({This, itemInterface}).

