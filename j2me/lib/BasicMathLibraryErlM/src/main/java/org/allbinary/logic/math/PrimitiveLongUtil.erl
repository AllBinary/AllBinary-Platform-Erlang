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
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('PrimitiveLongUtil').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, powerOfTen, 0),
    allbinary_java:init_field(This, maxValue, 0),
    allbinary_java:init_field(This, maxDigits, 0),
    allbinary_java:init_field(This, charArray, undefined),
    allbinary_java:init_field(This, currentTotalDigits, 0),
    erlang:put({This, primitiveLongSingleton}, 'PrimitiveLongSingleton':getInstance()),
    ok.


createPowerOfTen(PowerOfTen) when is_integer(PowerOfTen) ->
        PrimitiveLongUtil = 'PrimitiveLongUtil':new(PowerOfTen, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
        case ((PowerOfTen rem 10) =/= 0) of
            true ->
            LogUtil = 'LogUtil':getInstance(),
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), PrimitiveLongUtil, erlang:get({CommonStrings, 'CONSTRUCTOR'}), {'Exception', "Max must be power of 10"});
            false -> ok
        end,
        PrimitiveLongUtil.

new(PowerOfTen, Unused) when is_integer(PowerOfTen) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PowerOfTen, Unused),
    This.

'$init'(This, PowerOfTen, Unused) when is_integer(PowerOfTen) ->
    init_fields(This),
        erlang:put({This, maxDigits}, (fun(Target_N66299) -> (erlang:get({Target_N66299, '$class'})):getTotalDigits(Target_N66299, PowerOfTen) end)('MathUtil':getInstance())),
        erlang:put({This, powerOfTen}, PowerOfTen),
        erlang:put({This, maxValue}, (((PowerOfTen * 10)) - 1)),
        erlang:put({This, charArray}, array:new(erlang:get({This, maxDigits}), {default, 0})).

getCharArray(This, Value) when is_integer(Value) ->
        try
        case (Value < 10) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTotalDigits(This, 1),
            throw({'$return', array:get(Value, erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAYS'}))});
            false -> ok
        end,
        case (Value > erlang:get({This, maxValue})) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTotalDigits(This, 3),
            throw({'$return', erlang:get({erlang:get({This, primitiveLongSingleton}), 'UNK'})});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66507', index}, 0),
        erlang:put({local, ?MODULE, 'N66507', 'div'}, erlang:get({This, powerOfTen})),
        erlang:put({local, ?MODULE, 'N66507', lastValue}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66507', 'div'}) >= 1) of true ->
            Digit = (((Value - erlang:get({local, ?MODULE, 'N66507', lastValue}))) div erlang:get({local, ?MODULE, 'N66507', 'div'})),
            case ((Digit >= 0) andalso (Digit < 10)) of
                true ->
                case ((Digit =:= 0) andalso (erlang:get({local, ?MODULE, 'N66507', index}) =:= 0)) of
                    true ->
                    ok;
                    false ->
                    erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66507', index}), erlang:put({local, ?MODULE, 'N66507', index}, erlang:get({local, ?MODULE, 'N66507', index}) + 1)), array:get(Digit, erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), erlang:get({This, charArray})))
                end,
                erlang:put({local, ?MODULE, 'N66507', lastValue}, (erlang:get({local, ?MODULE, 'N66507', lastValue}) + (Digit * erlang:get({local, ?MODULE, 'N66507', 'div'}))));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66507', 'div'}, (erlang:get({local, ?MODULE, 'N66507', 'div'}) div 10)),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):setCurrentTotalDigits(This, erlang:get({local, ?MODULE, 'N66507', index})),
        erlang:get({This, charArray})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setCurrentTotalDigits(This, CurrentTotalDigits) when is_integer(CurrentTotalDigits) ->
        erlang:put({This, currentTotalDigits}, CurrentTotalDigits).

getCurrentTotalDigits(This) ->
        erlang:get({This, currentTotalDigits}).

getMaxDigits(This) ->
        erlang:get({This, maxDigits}).

