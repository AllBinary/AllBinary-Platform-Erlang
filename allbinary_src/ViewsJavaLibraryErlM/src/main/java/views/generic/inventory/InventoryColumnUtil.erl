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
% package views.generic.inventory
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil

-module('InventoryColumnUtil').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InventoryColumnUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('InventoryColumnUtil', instance)).

getColumnWhereLike(This, InventoryEntity, Category, Column) when (is_list(Category) orelse Category =:= undefined), (is_list(Column) orelse Column =:= undefined) ->
        (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):putF(Target_N66023, allbinary_java:string_concat(["Start Category: ", Category]), This, "getKeywords") end)(erlang:get({This, logUtil})),
        Keywords = 'BasicArrayListD':new(),
        VectorOfHashMaps = (erlang:get({InventoryEntity, '$class'})):getAllRows(InventoryEntity),
        Size = (erlang:get({VectorOfHashMaps, '$class'})):size(VectorOfHashMaps),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({VectorOfHashMaps, '$class'})):get(VectorOfHashMaps, Index),
            CategoryName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, basicItemData}), 'CATEGORY'})),
            case ((not (fun(Target_N66354) -> (erlang:get({Target_N66354, '$class'})):isEmpty(Target_N66354, CategoryName) end)('StringValidationUtil':getInstance())) andalso lists:prefix(Category, CategoryName)) of
                true ->
                (erlang:get({Keywords, '$class'})):add(Keywords, (erlang:get({HashMap, '$class'})):get(HashMap, Column));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Keywords.

