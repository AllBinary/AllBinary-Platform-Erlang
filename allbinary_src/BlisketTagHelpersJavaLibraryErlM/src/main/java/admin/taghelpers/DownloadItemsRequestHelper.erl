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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        InventoryTag = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('AbTagData', 'PARENT'))),
        InventoryItemViewParentTagHelper = 'InventoryItemViewParentTagHelper':getInstance(),
        DownloadableInventoryItemView = (erlang:get({InventoryItemViewParentTagHelper, '$class'})):getDownloadableInventoryItemView(InventoryItemViewParentTagHelper, InventoryTag),
        erlang:put({This, downloadableItem}, (erlang:get({DownloadableInventoryItemView, '$class'})):getDownloadableItem(DownloadableInventoryItemView)).

insert(This) ->
        try
        try
            Vector = (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):toVector(Target_N66387) end)(erlang:get({This, downloadableItem})),
            (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):insert(Target_N66425, Vector) end)((fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):getDownloadItemsEntityInstance(Target_N66432) end)('DownloadItemsEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat(["Successfully inserted ", (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):getId(Target_N66492) end)(erlang:get({This, downloadableItem}))]), " into downloaditems table"]),
            case (fun(Target_N66536) -> (erlang:get({Target_N66536, '$class'})):contains(Target_N66536, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):putF(Target_N66595, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat([allbinary_java:string_concat(["Failed to insert ", (fun(Target_N66683) -> (erlang:get({Target_N66683, '$class'})):getId(Target_N66683) end)(erlang:get({This, downloadableItem}))]), " into downloaditems table"]),
            case (fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):contains(Target_N66727, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):put(Target_N66786, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "inserts()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):delete(Target_N66921, (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):getId(Target_N66954) end)(erlang:get({This, downloadableItem}))) end)((fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):getDownloadItemsEntityInstance(Target_N66928) end)('DownloadItemsEntityFactory':getInstance())),
            Success = "Successfully deleted",
            case (fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):contains(Target_N67010, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67069) -> (erlang:get({Target_N67069, '$class'})):putF(Target_N67069, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N67168) -> (erlang:get({Target_N67168, '$class'})):contains(Target_N67168, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):put(Target_N67227, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Update Successful",
            Values = (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):toHashMap(Target_N67401) end)(erlang:get({This, downloadableItem})),
            (fun(Target_N67439) -> (erlang:get({Target_N67439, '$class'})):update(Target_N67439, Values) end)((fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):getDownloadItemsEntityInstance(Target_N67446) end)('DownloadItemsEntityFactory':getInstance())),
            case (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):contains(Target_N67486, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):putF(Target_N67545, allbinary_java:string_concat([((fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):getId(Target_N67573) end)(erlang:get({This, downloadableItem})) + erlang:get({'CommonSeps':getInstance(), 'SPACE'})), Success]), This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = allbinary_java:string_concat(["Failed to update: ", (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):getId(Target_N67682) end)(erlang:get({This, downloadableItem}))]),
            case (fun(Target_N67721) -> (erlang:get({Target_N67721, '$class'})):contains(Target_N67721, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):put(Target_N67780, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

