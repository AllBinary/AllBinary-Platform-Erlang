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
% package views.admin.inventory.download
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('DeleteFileValidationView').
-allbinary_package('views.admin.inventory.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['DownloadableInventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DownloadableInventoryItemView', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, downloadItemId, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'DownloadableInventoryItemView':'$init'(This, TransformInfoInterface, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This).

% throws Exception
getFormData(This) ->
        HashMap = (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):toHashMap(Target_N66392) end)('RequestParams':new(erlang:get({This, request}))),
        case (HashMap =:= undefined) of
            true ->
            erlang:error({'Exception', "No Request Params Found"});
            false -> ok
        end,
        erlang:put({This, id}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}))),
        erlang:put({This, downloadItemId}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')))).

isValid(This) ->
        try
        try
            case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):isNumber(Target_N66694, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            InventoryEntity = (fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):getInventoryEntityInstance(Target_N66773) end)('InventoryEntityFactory':getInstance()),
            erlang:put({This, itemInterface}, (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, erlang:get({This, id}))),
            case (erlang:get({This, itemInterface}) =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            DownloadItemsEntity = (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):getDownloadItemsEntityInstance(Target_N66924) end)('DownloadItemsEntityFactory':getInstance()),
            Vector = (erlang:get({DownloadItemsEntity, '$class'})):getForItem(DownloadItemsEntity, erlang:get({This, id}), erlang:get({This, downloadItemId})),
            case ((erlang:get({Vector, '$class'})):size(Vector) =/= 1) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):isNumber(Target_N67363, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is not valid.<br />");
                false -> ok
            end,
            case ((fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):getItem(Target_N67445, erlang:get({This, id})) end)((fun(Target_N67452) -> (erlang:get({Target_N67452, '$class'})):getInventoryEntityInstance(Target_N67452) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Item does not exist.<br />");
                false -> ok
            end,
            DownloadItemsEntity = (fun(Target_N67541) -> (erlang:get({Target_N67541, '$class'})):getDownloadItemsEntityInstance(Target_N67541) end)('DownloadItemsEntityFactory':getInstance()),
            Vector = (erlang:get({DownloadItemsEntity, '$class'})):getForItem(DownloadItemsEntity, erlang:get({This, id}), erlang:get({This, downloadItemId})),
            case ((erlang:get({Vector, '$class'})):size(Vector) =:= 0) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "DownloadItem does not exist.<br />");
                false -> ok
            end,
            case ((erlang:get({Vector, '$class'})):size(Vector) > 1) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "To Many DownloadItems exist.<br />");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "Unkown Validation Error.<br />"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'DownloadableInventoryItemView':getTransformInfoInterface(This).

