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
% package views.admin.inventory
% import java.util.HashMap
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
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
-allbinary_package('views.admin.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['InventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InventoryItemView', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, id, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'InventoryItemView':'$init'(This, TransformInfoInterface, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This).

% throws Exception
getFormData(This) ->
        HashMap = (fun(Target_N66281) -> (erlang:get({Target_N66281, '$class'})):toHashMap(Target_N66281) end)('RequestParams':new(erlang:get({This, request}))),
        case (HashMap =:= undefined) of
            true ->
            erlang:error({'Exception', "No Request Params Found"});
            false -> ok
        end,
        erlang:put({This, id}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}))).

% throws Exception
isValid(This) ->
        try
        case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):isNumber(Target_N66504, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({This, itemInterface}, (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):getItem(Target_N66590, erlang:get({This, id})) end)((fun(Target_N66597) -> (erlang:get({Target_N66597, '$class'})):getInventoryEntityInstance(Target_N66597) end)('InventoryEntityFactory':getInstance()))),
        case (erlang:get({This, itemInterface}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Downloadable = list_to_integer((fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):getDownloads(Target_N66716) end)(erlang:get({This, itemInterface}))),
        case (Downloadable =/= 0) of
            true ->
            DownloadItemsEntity = (fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):getDownloadItemsEntityInstance(Target_N66785) end)('DownloadItemsEntityFactory':getInstance()),
            erlang:put({This, downloadableItemVector}, (erlang:get({DownloadItemsEntity, '$class'})):getForItem(DownloadItemsEntity, (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):getId(Target_N66860) end)(erlang:get({This, itemInterface}))));
            false -> ok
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
        case ((erlang:get({This, id}) =:= undefined) orelse (not (fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):isNumber(Target_N67114, erlang:get({This, id})) end)('StringValidationUtil':getInstance()))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is not valid.<br />");
            false -> ok
        end,
        case ((fun(Target_N67196) -> (erlang:get({Target_N67196, '$class'})):getItem(Target_N67196, erlang:get({This, id})) end)((fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):getInventoryEntityInstance(Target_N67203) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Item does not exist.<br />");
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
getTransformInfoInterface(This) ->
        'InventoryItemView':getTransformInfoInterface(This).

