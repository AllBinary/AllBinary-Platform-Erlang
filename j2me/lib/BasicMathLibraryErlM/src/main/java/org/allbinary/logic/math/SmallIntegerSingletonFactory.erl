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
% package org.allbinary.logic.math
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker

-module('SmallIntegerSingletonFactory').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SmallIntegerSingletonFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NEGATIVE_MAX'}, 500),
    erlang:put({This, 'POSITIVE_MAX'}, 16#2D1),
    erlang:put({This, 'INTEGER_ARRAY'}, array:new((erlang:get({This, 'NEGATIVE_MAX'}) + erlang:get({This, 'POSITIVE_MAX'})), {default, undefined})),
    erlang:put({This, 'STRING_ARRAY'}, array:new((erlang:get({This, 'NEGATIVE_MAX'}) + erlang:get({This, 'POSITIVE_MAX'})), {default, undefined})),
    erlang:put({This, 'MIN'}, 0),
    erlang:put({This, lastMin}, 0),
    erlang:put({This, lastNegativeMin}, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SmallIntegerSingletonFactory', instance)).

getMin(This) ->
        MinAllowed = (erlang:get({This, '$class'})):getMinAllowed(This),
        case (erlang:get({This, 'MIN'}) =< MinAllowed) of
            true ->
            case 'J2MEUtil':isJ2ME() of
                true ->
                ok;
                false ->
                case 'AndroidUtil':isAndroid() of
                true ->
                erlang:put({local, ?MODULE, 'N66128', logUtil}, 'LogUtil':getInstance()),
                (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):putF(Target_N66475, (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):toString(Target_N66492) end)((fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):appendint(Target_N66499, erlang:get({This, 'MIN'})) end)((fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):append(Target_N66506, "Android InputFactory was initialized before GameMidlet: ") end)('StringMaker':new()))), This, "getMin") end)(erlang:get({local, ?MODULE, 'N66128', logUtil})),
                (erlang:get({This, '$class'})):initWithRange(This, 16#291, 6);
                false ->
                erlang:put({local, ?MODULE, 'N66128', logUtil}, 'LogUtil':getInstance()),
                (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):putF(Target_N66305, (fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):toString(Target_N66322) end)((fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):appendint(Target_N66329, erlang:get({This, 'MIN'})) end)((fun(Target_N66336) -> (erlang:get({Target_N66336, '$class'})):append(Target_N66336, "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ") end)('StringMaker':new()))), This, "getMin") end)(erlang:get({local, ?MODULE, 'N66128', logUtil})),
                (erlang:get({This, '$class'})):initWithRange(This, 16#2D0, 6)
            end
            end;
            false -> ok
        end,
        case (erlang:get({This, 'MIN'}) =< MinAllowed) of
            true ->
            erlang:put({local, ?MODULE, 'N66128', logUtil}, 'LogUtil':getInstance()),
            (fun(Target_N66684) -> (erlang:get({Target_N66684, '$class'})):put(Target_N66684, "This means you loaded the InputFactory before determining the platform input size requirements.", This, "getMin", {'Exception'}) end)(erlang:get({local, ?MODULE, 'N66128', logUtil}));
            false -> ok
        end,
        erlang:get({This, 'MIN'}).

getMinAllowed(This) ->
        try
        case 'J2MEUtil':isJ2ME() of
            true ->
            throw({'$return', 0});
            false ->
            case 'AndroidUtil':isAndroid() of
                true ->
                throw({'$return', 16#101});
                false ->
                throw({'$return', 23})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

initWithRange(This, Value, NegativeValue) when is_integer(Value), is_integer(NegativeValue) ->
        lists:foreach(fun(Index) ->
            erlang:put({This, 'INTEGER_ARRAY'}, array:set((Index + erlang:get({This, 'NEGATIVE_MAX'})), Index, erlang:get({This, 'INTEGER_ARRAY'})))
        end, lists:seq((Value - 1), erlang:get({This, lastMin}), -1)),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'INTEGER_ARRAY'}, array:set(Index, (-Index), erlang:get({This, 'INTEGER_ARRAY'})))
        end, lists:seq((NegativeValue - 1), erlang:get({This, lastNegativeMin}), -1)),
        case (erlang:get({This, lastMin}) < Value) of
            true ->
            erlang:put({This, lastMin}, Value),
            erlang:put({This, 'MIN'}, Value);
            false -> ok
        end,
        case (erlang:get({This, lastNegativeMin}) < NegativeValue) of
            true ->
            erlang:put({This, lastNegativeMin}, NegativeValue);
            false -> ok
        end.

init(This) ->
        case ((erlang:get({This, lastMin}) < erlang:get({This, 'POSITIVE_MAX'})) orelse (erlang:get({This, lastNegativeMin}) < erlang:get({This, 'NEGATIVE_MAX'}))) of
            true ->
            lists:foreach(fun(Index) ->
                erlang:put({This, 'INTEGER_ARRAY'}, array:set((Index + erlang:get({This, 'NEGATIVE_MAX'})), Index, erlang:get({This, 'INTEGER_ARRAY'})))
            end, lists:seq((erlang:get({This, 'POSITIVE_MAX'}) - 1), erlang:get({This, lastMin}), -1)),
            lists:foreach(fun(Index) ->
                erlang:put({This, 'INTEGER_ARRAY'}, array:set(Index, (-Index), erlang:get({This, 'INTEGER_ARRAY'})))
            end, lists:seq((erlang:get({This, 'NEGATIVE_MAX'}) - 1), erlang:get({This, lastNegativeMin}), -1)),
            erlang:put({This, lastMin}, erlang:get({This, 'POSITIVE_MAX'})),
            erlang:put({This, 'MIN'}, erlang:get({This, lastMin})),
            erlang:put({This, lastNegativeMin}, erlang:get({This, 'NEGATIVE_MAX'}));
            false -> ok
        end.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):initWithRange(This, 23, 0).

getAt(This, Index) when is_integer(Index) ->
        array:get((Index + erlang:get({This, 'NEGATIVE_MAX'})), erlang:get({This, 'INTEGER_ARRAY'})).

getAtNoThrow(This, Index) when is_integer(Index) ->
        try
        case ((Index + erlang:get({This, 'NEGATIVE_MAX'})) > (array:size(erlang:get({This, 'INTEGER_ARRAY'})) - 1)) of
            true ->
            throw({'$return', array:get(((-1) + erlang:get({This, 'NEGATIVE_MAX'})), erlang:get({This, 'INTEGER_ARRAY'}))});
            false -> ok
        end,
        array:get((Index + erlang:get({This, 'NEGATIVE_MAX'})), erlang:get({This, 'INTEGER_ARRAY'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createInstance(This, Index) when is_integer(Index) ->
        erlang:put({local, ?MODULE, 'N68255', integer}, (erlang:get({This, '$class'})):getAt(This, Index)),
        case (erlang:get({local, ?MODULE, 'N68255', integer}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N68255', integer}, Index);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68255', integer}).

getString(This, Index) when is_integer(Index) ->
        I = (Index + erlang:get({This, 'NEGATIVE_MAX'})),
        case (array:get(I, erlang:get({This, 'STRING_ARRAY'})) =:= undefined) of
            true ->
            erlang:put({This, 'STRING_ARRAY'}, array:set(I, (fun(Target_N68564) -> (erlang:get({Target_N68564, '$class'})):toString(Target_N68564) end)(array:get(I, erlang:get({This, 'INTEGER_ARRAY'}))), erlang:get({This, 'STRING_ARRAY'})));
            false -> ok
        end,
        array:get(I, erlang:get({This, 'STRING_ARRAY'})).

