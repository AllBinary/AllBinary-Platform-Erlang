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
% package org.allbinary.business.user.commerce.money
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonPhoneStrings

-module('Money').
-allbinary_package('org.allbinary.business.user.commerce.money').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, units, undefined),
    erlang:put({This, 'DEFAULT_CURRENCY'}, "USD"),
    ok.


new(UsDollarStr) when (is_list(UsDollarStr) orelse UsDollarStr =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UsDollarStr),
    This;
new(Units) when is_integer(Units) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Units),
    This;
new(Money) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Money),
    This.

'$init'(This, UsDollarStr) when (is_list(UsDollarStr) orelse UsDollarStr =:= undefined) ->
    init_fields(This),
        case ((UsDollarStr =/= undefined) andalso (fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):isNumber(Target_N66000, UsDollarStr) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({This, units}, (erlang:get({This, '$class'})):convertUsdToUnits(This, UsDollarStr));
            false -> ok
        end;
'$init'(This, Units) when is_integer(Units) ->
    init_fields(This),
        erlang:put({This, units}, Units);
'$init'(This, Money) ->
    init_fields(This),
        erlang:put({This, units}, (erlang:get({Money, '$class'})):getUnits(Money)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, units}, 0).



isValid(This) ->
        try
        case (((erlang:get({This, units}) =/= undefined) andalso ((fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):longValue(Target_N66264) end)(erlang:get({This, units})) > 0)) andalso ((fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):longValue(Target_N66293) end)(erlang:get({This, units})) < 'Long':'MAX_VALUE'())) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

add(This, UsDollarStr) when (is_list(UsDollarStr) orelse UsDollarStr =:= undefined) ->
        erlang:put({This, units}, ((fun(Target_N66505) -> (erlang:get({Target_N66505, '$class'})):longValue(Target_N66505) end)(erlang:get({This, units})) + (erlang:get({This, '$class'})):convertUsdToUnits(This, UsDollarStr)));
add(This, MoreMoney) ->
        (erlang:get({This, '$class'})):add(This, (erlang:get({MoreMoney, '$class'})):toString(MoreMoney)).


subtract(This, UsDollarStr) when (is_list(UsDollarStr) orelse UsDollarStr =:= undefined) ->
        erlang:put({This, units}, ((fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):longValue(Target_N66628) end)(erlang:get({This, units})) - (erlang:get({This, '$class'})):convertUsdToUnits(This, UsDollarStr))).

multiply(This, Multiplier) when is_integer(Multiplier) ->
        erlang:put({This, units}, ((fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):longValue(Target_N66894) end)(erlang:get({This, units})) * Multiplier));
multiply(This, Multiplier) ->
        erlang:put({This, units}, (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):longValue(Target_N66747) end)(((fun(Target_N66771) -> (erlang:get({Target_N66771, '$class'})):longValue(Target_N66771) end)(erlang:get({This, units})) * (erlang:get({Multiplier, '$class'})):floatValue(Multiplier)))).


convertUnitsTo(This, Currency) when (is_list(Currency) orelse Currency =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        case ((erlang:get({Currency, '$class'})):compareTo(Currency, erlang:get({This, 'DEFAULT_CURRENCY'})) =:= 0) of
            true ->
            Dollar = allbinary_java:divide((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):longValue(Target_N67075) end)(erlang:get({This, units})), 100),
            Cents = ((fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):longValue(Target_N67126) end)(erlang:get({This, units})) - ((Dollar * 100))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Dollar, '$class'})):toString(Dollar)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
            case (Cents < 10) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'}));
                false -> ok
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Cents, '$class'})):toString(Cents));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

convertUsdToUnits(This, UsDollarStr) when (is_list(UsDollarStr) orelse UsDollarStr =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67482', localUnit}, 0),
        Index = allbinary_java:index_of(UsDollarStr, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67482', dollarStr}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        erlang:put({local, ?MODULE, 'N67482', centsStr}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        case (Index < 1) of
            true ->
            erlang:put({local, ?MODULE, 'N67482', dollarStr}, allbinary_java:to_string(UsDollarStr)),
            erlang:put({local, ?MODULE, 'N67482', centsStr}, "00");
            false ->
            erlang:put({local, ?MODULE, 'N67482', dollarStr}, allbinary_java:to_string(string:slice(UsDollarStr, 0, (Index) - (0)))),
            erlang:put({local, ?MODULE, 'N67482', centsStr}, allbinary_java:to_string(string:slice(UsDollarStr, (Index + 1))))
        end,
        erlang:put({local, ?MODULE, 'N67482', localUnit}, (fun(Target_N67961) -> (erlang:get({Target_N67961, '$class'})):longValue(Target_N67961) end)(((fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):longValue(Target_N67985) end)(erlang:get({local, ?MODULE, 'N67482', dollarStr})) * 100))),
        erlang:put({local, ?MODULE, 'N67482', localUnit}, (erlang:get({local, ?MODULE, 'N67482', localUnit}) + (fun(Target_N68041) -> (erlang:get({Target_N68041, '$class'})):longValue(Target_N68041) end)(erlang:get({local, ?MODULE, 'N67482', centsStr})))),
        erlang:get({local, ?MODULE, 'N67482', localUnit}).

getUnits(This) ->
        (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):longValue(Target_N68135) end)(erlang:get({This, units})).

getUnitsLong(This) ->
        erlang:get({This, units}).

toString(This) ->
        allbinary_java:to_string((erlang:get({This, '$class'})):convertUnitsTo(This, erlang:get({This, 'DEFAULT_CURRENCY'}))).

