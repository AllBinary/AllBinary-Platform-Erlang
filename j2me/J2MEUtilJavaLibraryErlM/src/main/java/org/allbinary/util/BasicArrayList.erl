% Generated Code Do Not Modify
% package org.allbinary.util
% import jsinterop.annotations.JsType
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('BasicArrayList').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SIZE'}, ", Size: "),
    ok.

init_fields(This) ->
    erlang:put({This, arrayUtil}, 'ArrayUtil':getInstance()),
    allbinary_java:init_field(This, objectArray, undefined),
    erlang:put({This, currentIndex}, 0),
    ok.


new(ObjectArray) when (is_tuple(ObjectArray) orelse ObjectArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ObjectArray),
    This.

'$init'(This, ObjectArray) when (is_tuple(ObjectArray) orelse ObjectArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, objectArray}, ObjectArray).

addAt(This, Index, Element) when is_integer(Index) ->
        case ((Index > erlang:get({This, currentIndex})) orelse (Index < 0)) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'INDEX_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicArrayList', 'SIZE'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentIndex})),
            erlang:error({'IndexOutOfBoundsException', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end,
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentIndex}) + 1)),
        erlang:put({This, objectArray}, allbinary_java:array_copy(erlang:get({This, objectArray}), Index, erlang:get({This, objectArray}), (Index + 1), (erlang:get({This, currentIndex}) - Index))),
        erlang:put({This, objectArray}, array:set(Index, Element, erlang:get({This, objectArray}))),
        erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) + 1).

add(This, AnyType) ->
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentIndex}) + 1)),
        erlang:put({This, objectArray}, array:set(allbinary_java:first(erlang:get({This, currentIndex}), erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) + 1)), AnyType, erlang:get({This, objectArray}))),
        true.

removeAt(This, Index) when is_integer(Index) ->
        case (Index >= erlang:get({This, currentIndex})) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'INDEX_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicArrayList', 'SIZE'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentIndex})),
            erlang:error({'IndexOutOfBoundsException', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end,
        OldValue = array:get(Index, erlang:get({This, objectArray})),
        NumMoved = ((erlang:get({This, currentIndex}) - Index) - 1),
        case (NumMoved > 0) of
            true ->
            erlang:put({This, objectArray}, allbinary_java:array_copy(erlang:get({This, objectArray}), (Index + 1), erlang:get({This, objectArray}), Index, NumMoved));
            false -> ok
        end,
        erlang:put({This, objectArray}, array:set(begin erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) - 1), erlang:get({This, currentIndex}) end, undefined, erlang:get({This, objectArray}))),
        OldValue.

remove(This, AnyType) ->
        try
        case (AnyType =:= undefined) of
            true ->
            lists:foreach(fun(Index) ->
                case (array:get(Index, erlang:get({This, objectArray})) =:= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67334', numMoved}, ((erlang:get({This, currentIndex}) - Index) - 1)),
                    case (erlang:get({local, ?MODULE, 'N67334', numMoved}) > 0) of
                        true ->
                        erlang:put({This, objectArray}, allbinary_java:array_copy(erlang:get({This, objectArray}), (Index + 1), erlang:get({This, objectArray}), Index, erlang:get({local, ?MODULE, 'N67334', numMoved})));
                        false -> ok
                    end,
                    erlang:put({This, objectArray}, array:set(begin erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) - 1), erlang:get({This, currentIndex}) end, undefined, erlang:get({This, objectArray}))),
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(0, erlang:get({This, currentIndex}) - 1));
            false ->
            lists:foreach(fun(Index) ->
                case ((AnyType =:= array:get(Index, erlang:get({This, objectArray}))) orelse (erlang:get({AnyType, '$class'})):equals(AnyType, array:get(Index, erlang:get({This, objectArray})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67334', numMoved}, ((erlang:get({This, currentIndex}) - Index) - 1)),
                    case (erlang:get({local, ?MODULE, 'N67334', numMoved}) > 0) of
                        true ->
                        erlang:put({This, objectArray}, allbinary_java:array_copy(erlang:get({This, objectArray}), (Index + 1), erlang:get({This, objectArray}), Index, erlang:get({local, ?MODULE, 'N67334', numMoved})));
                        false -> ok
                    end,
                    erlang:put({This, objectArray}, array:set(begin erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) - 1), erlang:get({This, currentIndex}) end, undefined, erlang:get({This, objectArray}))),
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(0, erlang:get({This, currentIndex}) - 1))
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

removeAll2(This, List) ->
        erlang:put({local, ?MODULE, 'N68174', result}, true),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            case (erlang:get({This, '$class'})):remove(This, (erlang:get({List, '$class'})):get(List, Index)) of
                true ->
                ok;
                false ->
                erlang:put({local, ?MODULE, 'N68174', result}, false)
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N68174', result}).

addAll2(This, List) ->
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentIndex}) + erlang:get({List, currentIndex}))),
        ListSize = erlang:get({List, currentIndex}),
        lists:foreach(fun(Index) ->
            erlang:put({This, objectArray}, array:set(allbinary_java:first(erlang:get({This, currentIndex}), erlang:put({This, currentIndex}, erlang:get({This, currentIndex}) + 1)), array:get(Index, erlang:get({List, objectArray})), erlang:get({This, objectArray})))
        end, lists:seq(0, ListSize - 1)),
        true.

addAllList(This, List) ->
        NewObjectArray = (erlang:get({List, '$class'})):toArray(List),
        (erlang:get({This, '$class'})):addAll(This, NewObjectArray).

addAll(This, NewObjectArray) when (is_tuple(NewObjectArray) orelse NewObjectArray =:= undefined) ->
        NumSize = array:size(NewObjectArray),
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentIndex}) + NumSize)),
        erlang:put({This, objectArray}, allbinary_java:array_copy(NewObjectArray, 0, erlang:get({This, objectArray}), erlang:get({This, currentIndex}), NumSize)),
        erlang:put({This, currentIndex}, (erlang:get({This, currentIndex}) + NumSize)),
        (NumSize =/= 0).

ensureCapacity(This, MinSize) when is_integer(MinSize) ->
        OldCapacity = array:size(erlang:get({This, objectArray})),
        case (MinSize > OldCapacity) of
            true ->
            erlang:put({local, ?MODULE, 'N69192', newCapacity}, (((((OldCapacity * 3)) bsr 1)) + 1)),
            case (erlang:get({local, ?MODULE, 'N69192', newCapacity}) < MinSize) of
                true ->
                erlang:put({local, ?MODULE, 'N69192', newCapacity}, MinSize);
                false -> ok
            end,
            erlang:put({This, objectArray}, (fun(Target_N69419) -> (erlang:get({Target_N69419, '$class'})):copyOf(Target_N69419, erlang:get({This, objectArray}), erlang:get({local, ?MODULE, 'N69192', newCapacity})) end)(erlang:get({This, arrayUtil})));
            false -> ok
        end.

trimToSize(This) ->
        OldCapacity = array:size(erlang:get({This, objectArray})),
        case (erlang:get({This, currentIndex}) < OldCapacity) of
            true ->
            erlang:put({This, objectArray}, (fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):copyOf(Target_N69623, erlang:get({This, objectArray}), erlang:get({This, currentIndex})) end)(erlang:get({This, arrayUtil})));
            false -> ok
        end.

indexOf(This, AnyType) ->
        try
        case (AnyType =:= undefined) of
            true ->
            lists:foreach(fun(I) ->
                case (array:get(I, erlang:get({This, objectArray})) =:= undefined) of
                    true ->
                    throw({'$return', I});
                    false -> ok
                end
            end, lists:seq(0, erlang:get({This, currentIndex}) - 1));
            false ->
            lists:foreach(fun(I) ->
                case (erlang:get({AnyType, '$class'})):equals(AnyType, array:get(I, erlang:get({This, objectArray}))) of
                    true ->
                    throw({'$return', I});
                    false -> ok
                end
            end, lists:seq(0, erlang:get({This, currentIndex}) - 1))
        end,
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

lastIndexOf(This, AnyType) ->
        try
        case (AnyType =:= undefined) of
            true ->
            lists:foreach(fun(I) ->
                case (array:get(I, erlang:get({This, objectArray})) =:= undefined) of
                    true ->
                    throw({'$return', I});
                    false -> ok
                end
            end, lists:seq((erlang:get({This, currentIndex}) - 1), 0, -1));
            false ->
            lists:foreach(fun(I) ->
                case (erlang:get({AnyType, '$class'})):equals(AnyType, array:get(I, erlang:get({This, objectArray}))) of
                    true ->
                    throw({'$return', I});
                    false -> ok
                end
            end, lists:seq((erlang:get({This, currentIndex}) - 1), 0, -1))
        end,
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This, Index) when is_integer(Index) ->
        case (Index >= erlang:get({This, currentIndex})) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'INDEX_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicArrayList', 'SIZE'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentIndex})),
            erlang:error({'IndexOutOfBoundsException', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end,
        array:get(Index, erlang:get({This, objectArray})).

set(This, Index, Element) when is_integer(Index) ->
        case (Index >= erlang:get({This, currentIndex})) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'INDEX_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicArrayList', 'SIZE'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentIndex})),
            erlang:error({'IndexOutOfBoundsException', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end,
        OldValue = array:get(Index, erlang:get({This, objectArray})),
        erlang:put({This, objectArray}, array:set(Index, Element, erlang:get({This, objectArray}))),
        OldValue.

clear(This) ->
        lists:foreach(fun(I) ->
            erlang:put({This, objectArray}, array:set(I, undefined, erlang:get({This, objectArray})))
        end, lists:seq(0, erlang:get({This, currentIndex}) - 1)),
        erlang:put({This, currentIndex}, 0).

size(This) ->
        erlang:get({This, currentIndex}).

isEmpty(This) ->
        (erlang:get({This, currentIndex}) =:= 0).

contains(This, AnyType) ->
        ((erlang:get({This, '$class'})):indexOf(This, AnyType) >= 0).

toArray(This) ->
        (fun(Target_N71703) -> (erlang:get({Target_N71703, '$class'})):copyOf(Target_N71703, erlang:get({This, objectArray}), erlang:get({This, currentIndex})) end)(erlang:get({This, arrayUtil})).

toArrayType(This, ObjectArray) when (is_tuple(ObjectArray) orelse ObjectArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N71786', objectArray}, ObjectArray),
        try
        case (array:size(erlang:get({local, ?MODULE, 'N71786', objectArray})) < erlang:get({This, currentIndex})) of
            true ->
            throw({'$return', (fun(Target_N71837) -> (erlang:get({Target_N71837, '$class'})):copyOfType(Target_N71837, erlang:get({This, objectArray}), erlang:get({This, currentIndex}), erlang:get({erlang:get({local, ?MODULE, 'N71786', objectArray}), '$class'})) end)(erlang:get({This, arrayUtil}))});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N71786', objectArray}, allbinary_java:array_copy(erlang:get({This, objectArray}), 0, erlang:get({local, ?MODULE, 'N71786', objectArray}), 0, erlang:get({This, currentIndex}))),
        case (array:size(erlang:get({local, ?MODULE, 'N71786', objectArray})) > erlang:get({This, currentIndex})) of
            true ->
            erlang:put({local, ?MODULE, 'N71786', objectArray}, array:set(erlang:get({This, currentIndex}), undefined, erlang:get({local, ?MODULE, 'N71786', objectArray})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N71786', objectArray})
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            allbinary_java:publish_array_update(ObjectArray, erlang:get({local, ?MODULE, 'N71786', objectArray})),
            ok end.

clone(This) ->
        Size = (erlang:get({This, '$class'})):size(This),
        List = 'BasicArrayListS':new(Size),
        erlang:put({local, ?MODULE, 'N72122', anyType}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N72122', anyType}, array:get(Index, erlang:get({This, objectArray}))),
            (erlang:get({List, '$class'})):add(List, erlang:get({local, ?MODULE, 'N72122', anyType}))
        end, lists:seq(0, Size - 1)),
        List.

toString(This) ->
        COMMA_SEP = erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'}),
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72585) -> (erlang:get({Target_N72585, '$class'})):toString(Target_N72585) end)(array:get(Index, erlang:get({This, objectArray})))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, COMMA_SEP)
        end, lists:seq(0, erlang:get({This, currentIndex}) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

