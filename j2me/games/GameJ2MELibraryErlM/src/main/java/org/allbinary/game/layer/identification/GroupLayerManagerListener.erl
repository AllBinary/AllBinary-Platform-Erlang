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
% package org.allbinary.game.layer.identification
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupInterfaceCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.event.LayerManagerEvent
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.layer.event.LayerManagerEventListener
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GroupLayerManagerListener').
-allbinary_package('org.allbinary.game.layer.identification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManagerEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerManagerEventListener', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GroupLayerManagerListener':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GroupLayerManagerListener', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'LayerManagerEventListener':'$init'(This),
    init_fields(This),
        (fun(Target_N66256) -> (erlang:get({Target_N66256, '$class'})):addListener(Target_N66256, This) end)('LayerManagerEventHandler':getInstance()).

clear(This) ->
        erlang:put({local, ?MODULE, 'N66301', groupList}, undefined),
        Size = (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):size(Target_N66347) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66301', groupList}, array:get(Index, erlang:get({erlang:get({This, list}), objectArray}))),
            (fun(Target_N66449) -> (erlang:get({Target_N66449, '$class'})):clear(Target_N66449) end)(erlang:get({local, ?MODULE, 'N66301', groupList}))
        end, lists:seq((Size - 1), 0, -1)).

getGroupSizeFromInterface(This, GroupInterfaceCompositeInterface) ->
        GroupInterfaceArray = (erlang:get({GroupInterfaceCompositeInterface, '$class'})):getGroupInterface(GroupInterfaceCompositeInterface),
        (erlang:get({This, '$class'})):getGroupSize(This, array:get(0, GroupInterfaceArray)).

getGroupSize(This, GroupInterface) ->
        Id = trunc((erlang:get({GroupInterface, '$class'})):getGroupId(GroupInterface)),
        (erlang:get({This, '$class'})):getGroupSizeById(This, Id).

getList(This, GroupInterface) ->
        Id = trunc((erlang:get({GroupInterface, '$class'})):getGroupId(GroupInterface)),
        (erlang:get({This, '$class'})):getListById(This, Id).

getListById(This, GroupId) when is_integer(GroupId) ->
        GroupList = array:get(GroupId, erlang:get({erlang:get({This, list}), objectArray})),
        GroupList;
getListById(This, Argument1) ->
    'LayerManagerEventListener':getListById(This, Argument1).

getGroupSizeById(This, GroupId) when is_integer(GroupId) ->
        GroupList = array:get(GroupId, erlang:get({erlang:get({This, list}), objectArray})),
        Size = (erlang:get({GroupList, '$class'})):size(GroupList),
        Size;
getGroupSizeById(This, Argument1) ->
    'LayerManagerEventListener':getGroupSizeById(This, Argument1).

areAllOtherGroupsEmpty(This, GroupInterface) ->
        try
        Id = trunc((erlang:get({GroupInterface, '$class'})):getGroupId(GroupInterface)),
        Size = (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):size(Target_N67383) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            case (Id =/= Index) of
                true ->
                GroupSize = (erlang:get({This, '$class'})):getGroupSizeById(This, Index),
                case (GroupSize =/= 0) of
                    true ->
                    (fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):putF(Target_N67524, (fun(Target_N67544) -> (erlang:get({Target_N67544, '$class'})):toString(Target_N67544) end)((fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):appendint(Target_N67551, GroupSize) end)((fun(Target_N67558) -> (erlang:get({Target_N67558, '$class'})):append(Target_N67558, "Group Size: ") end)('StringMaker':new()))), This, "areAllOtherGroupsEmpty") end)(erlang:get({This, logUtil})),
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq((Size - 1), 0, -1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isIdInList(This, Id, ExcludeGroupList) when is_integer(Id) ->
        try
        Size = (erlang:get({ExcludeGroupList, '$class'})):size(ExcludeGroupList),
        erlang:put({local, ?MODULE, 'N67751', groupInterfaceArray}, undefined),
        erlang:put({local, ?MODULE, 'N67751', groupInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67751', groupId}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67751', groupInterfaceArray}, array:get(Index, erlang:get({ExcludeGroupList, objectArray}))),
            Size2 = array:size(erlang:get({local, ?MODULE, 'N67751', groupInterfaceArray})),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N67751', groupInterface}, array:get(Index2, erlang:get({local, ?MODULE, 'N67751', groupInterfaceArray}))),
                erlang:put({local, ?MODULE, 'N67751', groupId}, trunc((fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):getGroupId(Target_N68069) end)(erlang:get({local, ?MODULE, 'N67751', groupInterface})))),
                case (erlang:get({local, ?MODULE, 'N67751', groupId}) =:= Id) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(0, Size2 - 1))
        end, lists:seq((Size - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isIdInList(This, Argument1, Argument2) ->
    'LayerManagerEventListener':isIdInList(This, Argument1, Argument2).

areAllOtherGroupsLessThan(This, ExcludeGroupList, MaxSize) when is_integer(MaxSize) ->
        try
        Size = (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):size(Target_N68372) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            case (not (erlang:get({This, '$class'})):isIdInList(This, Index, ExcludeGroupList)) of
                true ->
                GroupSize = (erlang:get({This, '$class'})):getGroupSizeById(This, Index),
                case (GroupSize >= MaxSize) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq((Size - 1), 0, -1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
areAllOtherGroupsLessThan(This, Argument1, Argument2) ->
    'LayerManagerEventListener':areAllOtherGroupsLessThan(This, Argument1, Argument2).

init(This, Total) when is_integer(Total) ->
        (fun Loop() -> case ((fun(Target_N68762) -> (erlang:get({Target_N68762, '$class'})):size(Target_N68762) end)(erlang:get({This, list})) =< (Total + 1)) of true ->
            (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):add(Target_N68721, 'BasicArrayListD':new()) end)(erlang:get({This, list})),
            Loop();
        false -> ok end end)();
init(This, Argument1) ->
    'LayerManagerEventListener':init(This, Argument1).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onCreateLayerManagerEvent(This, LayerManagerEvent) ->
        LayerInterface = (erlang:get({LayerManagerEvent, '$class'})):getLayerInterface(LayerManagerEvent),
        GroupInterfaceArray = (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface),
        Size = array:size(GroupInterfaceArray),
        erlang:put({local, ?MODULE, 'N68946', id}, 0),
        erlang:put({local, ?MODULE, 'N68946', groupList}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68946', id}, trunc((fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):getGroupId(Target_N69186) end)(array:get(Index, GroupInterfaceArray)))),
            erlang:put({local, ?MODULE, 'N68946', groupList}, array:get(erlang:get({local, ?MODULE, 'N68946', id}), erlang:get({erlang:get({This, list}), objectArray}))),
            case (erlang:get({local, ?MODULE, 'N68946', groupList}) =:= undefined) of
                true ->
                (fun(Target_N69308) -> (erlang:get({Target_N69308, '$class'})):putF(Target_N69308, (fun(Target_N69328) -> (erlang:get({Target_N69328, '$class'})):toString(Target_N69328) end)((fun(Target_N69335) -> (erlang:get({Target_N69335, '$class'})):appendint(Target_N69335, erlang:get({local, ?MODULE, 'N68946', id})) end)((fun(Target_N69342) -> (erlang:get({Target_N69342, '$class'})):append(Target_N69342, "id: ") end)('StringMaker':new()))), This, "onCreateLayerManagerEvent") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N69402) -> (erlang:get({Target_N69402, '$class'})):contains(Target_N69402, LayerInterface) end)(erlang:get({local, ?MODULE, 'N68946', groupList}))) of
                true ->
                (fun(Target_N69441) -> (erlang:get({Target_N69441, '$class'})):add(Target_N69441, LayerInterface) end)(erlang:get({local, ?MODULE, 'N68946', groupList}));
                false ->
                ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
onDeleteLayerManagerEvent(This, LayerManagerEvent) ->
        LayerInterface = (erlang:get({LayerManagerEvent, '$class'})):getLayerInterface(LayerManagerEvent),
        GroupInterfaceArray = (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface),
        Size = array:size(GroupInterfaceArray),
        erlang:put({local, ?MODULE, 'N69612', id}, 0),
        erlang:put({local, ?MODULE, 'N69612', groupList}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69612', id}, trunc((fun(Target_N69852) -> (erlang:get({Target_N69852, '$class'})):getGroupId(Target_N69852) end)(array:get(Index, GroupInterfaceArray)))),
            erlang:put({local, ?MODULE, 'N69612', groupList}, array:get(erlang:get({local, ?MODULE, 'N69612', id}), erlang:get({erlang:get({This, list}), objectArray}))),
            (fun(Target_N69950) -> (erlang:get({Target_N69950, '$class'})):remove(Target_N69950, LayerInterface) end)(erlang:get({local, ?MODULE, 'N69612', groupList}))
        end, lists:seq(0, Size - 1)).

log(This) ->
        StringBuffer = 'StringMaker':new(),
        GROUP = "Group: ",
        SPACE = erlang:get({'CommonSeps':getInstance(), 'SPACE'}),
        TOTAL_LABEL = erlang:get({'CommonLabels':getInstance(), 'TOTAL_LABEL'}),
        Size = (fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):size(Target_N70333) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            GroupList = array:get(Index, erlang:get({erlang:get({This, list}), objectArray})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, GROUP),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SPACE),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TOTAL_LABEL),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({GroupList, '$class'})):size(GroupList)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SPACE)
        end, lists:seq((Size - 1), 0, -1)),
        (fun(Target_N70725) -> (erlang:get({Target_N70725, '$class'})):putF(Target_N70725, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "log") end)(erlang:get({This, logUtil})).

