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
% package org.allbinary.game.part
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('MakeCountedPartsSingletonArrayFactory').
-allbinary_package('org.allbinary.game.part').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MakeCountedPartsSingletonArrayFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'list_pMakeCountedPartsSingletonArrayFactory'}, (fun(Target_N65987) -> (erlang:get({Target_N65987, '$class'})):getImmutableInstance(Target_N65987) end)('BasicArrayListUtil':getInstance())),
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
        erlang:get(allbinary_java:static_key('MakeCountedPartsSingletonArrayFactory', instance)).

% throws Exception
getUpdated(This, PartInterfaceArray) when (is_tuple(PartInterfaceArray) orelse PartInterfaceArray =:= undefined) ->
        erlang:put({This, 'list_pMakeCountedPartsSingletonArrayFactory'}, 'BasicArrayListD':new()),
        lists:foreach(fun(Index) ->
            (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):add(Target_N66077, array:get(Index, PartInterfaceArray)) end)(erlang:get({This, 'list_pMakeCountedPartsSingletonArrayFactory'}))
        end, allbinary_java:seq(0, array:size(PartInterfaceArray) - 1)),
        CountedBasicArrayList = (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):getList(Target_N66212) end)('CountedPickedUpLayerInterfaceFactoryPool':getInstance()),
        erlang:put({local, ?MODULE, 'N66026', layerInterfaceFactoryInterface}, undefined),
        Size = (erlang:get({CountedBasicArrayList, '$class'})):size(CountedBasicArrayList),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66026', layerInterfaceFactoryInterface}, array:get(Index, erlang:get({CountedBasicArrayList, objectArray}))),
            (fun(Target_N66386) -> (erlang:get({Target_N66386, '$class'})):add(Target_N66386, 'CountedLayerInterfaceFactoryPart':new(0, erlang:get({local, ?MODULE, 'N66026', layerInterfaceFactoryInterface}))) end)(erlang:get({This, 'list_pMakeCountedPartsSingletonArrayFactory'}))
        end, allbinary_java:seq(0, Size - 1)),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Total Parts: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):size(Target_N66595) end)(erlang:get({This, 'list_pMakeCountedPartsSingletonArrayFactory'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Counted: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({CountedBasicArrayList, '$class'})):size(CountedBasicArrayList)),
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):putF(Target_N66736, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N66026', newPartInterfaceArray}, array:new((fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):size(Target_N66828) end)(erlang:get({This, 'list_pMakeCountedPartsSingletonArrayFactory'})), {default, undefined})),
        NewSize = array:size(erlang:get({local, ?MODULE, 'N66026', newPartInterfaceArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66026', newPartInterfaceArray}, array:set(Index, (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):get(Target_N66959, Index) end)(erlang:get({This, 'list_pMakeCountedPartsSingletonArrayFactory'})), erlang:get({local, ?MODULE, 'N66026', newPartInterfaceArray})))
        end, allbinary_java:seq(0, NewSize - 1)),
        erlang:get({local, ?MODULE, 'N66026', newPartInterfaceArray}).

