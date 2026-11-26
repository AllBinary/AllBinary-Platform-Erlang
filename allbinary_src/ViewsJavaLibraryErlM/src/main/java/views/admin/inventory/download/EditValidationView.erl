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
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.business.user.commerce.money.MoneyException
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

-module('EditValidationView').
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
        HashMap = (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):toHashMap(Target_N66432) end)('RequestParams':new(erlang:get({This, request}))),
        case (HashMap =:= undefined) of
            true ->
            erlang:error({'Exception', "No Request Params Found"});
            false -> ok
        end,
        erlang:put({This, id}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}))),
        erlang:put({This, downloadItemId}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')))).

% throws Exception
isValid(This) ->
        try
        case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):isNumber(Target_N66726, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({This, itemInterface}, (fun(Target_N66812) -> (erlang:get({Target_N66812, '$class'})):getItem(Target_N66812, erlang:get({This, id})) end)((fun(Target_N66819) -> (erlang:get({Target_N66819, '$class'})):getInventoryEntityInstance(Target_N66819) end)('InventoryEntityFactory':getInstance()))),
        case (erlang:get({This, itemInterface}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Downloadable = list_to_integer((fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):getDownloads(Target_N66938) end)(erlang:get({This, itemInterface}))),
        case (Downloadable =/= 0) of
            true ->
            DownloadItemsEntity = (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):getDownloadItemsEntityInstance(Target_N67034) end)('DownloadItemsEntityFactory':getInstance()),
            Vector = (erlang:get({DownloadItemsEntity, '$class'})):getForItem(DownloadItemsEntity, erlang:get({This, id}), erlang:get({This, downloadItemId})),
            case ((erlang:get({Vector, '$class'})):size(Vector) =/= 1) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            erlang:put({This, downloadableItem}, (erlang:get({Vector, '$class'})):get(Vector, 0));
            false ->
            throw({'$return', false})
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws MoneyException
validationInfo(This) ->
        StringBuffer = 'StringMaker':new(),
        case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N67484) -> (erlang:get({Target_N67484, '$class'})):isNumber(Target_N67484, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is not valid.<br />");
            false -> ok
        end,
        case ((fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):getItem(Target_N67566, erlang:get({This, id})) end)((fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):getInventoryEntityInstance(Target_N67573) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Item does not exist.<br />");
            false -> ok
        end,
        Downloadable = list_to_integer((fun(Target_N67679) -> (erlang:get({Target_N67679, '$class'})):getDownloads(Target_N67679) end)(erlang:get({This, itemInterface}))),
        case (Downloadable =/= 0) of
            true ->
            case (erlang:get({This, downloadableItem}) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "DownloadableItem does not exist for item.<br />");
                false -> ok
            end;
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Item should not have DownloadableItem.<br />")
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
getTransformInfoInterface(This) ->
        'DownloadableInventoryItemView':getTransformInfoInterface(This).

