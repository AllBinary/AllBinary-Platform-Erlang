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
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonSeps
% import tags.HelperTag
% import views.admin.inventory.download.DownloadableInventoryItemView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadItemsRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        InventoryTag = (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('AbTagData', 'PARENT'))),
        InventoryItemViewParentTagHelper = 'InventoryItemViewParentTagHelper':getInstance(),
        DownloadableInventoryItemView = (get({InventoryItemViewParentTagHelper, '$class'})):getDownloadableInventoryItemView(InventoryItemViewParentTagHelper, InventoryTag),
        put({This, downloadableItem}, (get({DownloadableInventoryItemView, '$class'})):getDownloadableItem(DownloadableInventoryItemView)).

insert(This) ->
        try
        try
            Vector = (get({get({This, downloadableItem}), '$class'})):toVector(get({This, downloadableItem})),
            (fun(Target_N66425) -> (get({Target_N66425, '$class'})):insert(Target_N66425, Vector) end)((fun(Target_N66432) -> (get({Target_N66432, '$class'})):getDownloadItemsEntityInstance(Target_N66432) end)('DownloadItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))]), " into downloaditems table"]),
            case (fun(Target_N66536) -> (get({Target_N66536, '$class'})):contains(Target_N66536, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))]), " into downloaditems table"]),
            case (fun(Target_N66727) -> (get({Target_N66727, '$class'})):contains(Target_N66727, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N66921) -> (get({Target_N66921, '$class'})):delete(Target_N66921, (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) end)((fun(Target_N66928) -> (get({Target_N66928, '$class'})):getDownloadItemsEntityInstance(Target_N66928) end)('DownloadItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N67010) -> (get({Target_N67010, '$class'})):contains(Target_N67010, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N67168) -> (get({Target_N67168, '$class'})):contains(Target_N67168, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Update Successful",
            Values = (get({get({This, downloadableItem}), '$class'})):toHashMap(get({This, downloadableItem})),
            (fun(Target_N67439) -> (get({Target_N67439, '$class'})):update(Target_N67439, Values) end)((fun(Target_N67446) -> (get({Target_N67446, '$class'})):getDownloadItemsEntityInstance(Target_N67446) end)('DownloadItemsEntityFactory':getInstance())),
            case (fun(Target_N67486) -> (get({Target_N67486, '$class'})):contains(Target_N67486, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem})) + get({'CommonSeps':getInstance(), 'SPACE'})), Success]), This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))]),
            case (fun(Target_N67721) -> (get({Target_N67721, '$class'})):contains(Target_N67721, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

