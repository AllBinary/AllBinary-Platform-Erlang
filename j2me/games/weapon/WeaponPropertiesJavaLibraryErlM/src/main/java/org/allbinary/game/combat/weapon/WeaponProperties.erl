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
% package org.allbinary.game.combat.weapon
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('WeaponProperties').
-allbinary_package('org.allbinary.game.combat.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SimpleWeaponProperties']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SimpleWeaponProperties', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_WEAPON_PROPERTIES'}, 'WeaponProperties':new(0, 0, 0, 0, 0)),
    erlang:put({?MODULE, messageSent}, false),
    erlang:put({?MODULE, 'DAMAGE'}, "Damage: "),
    erlang:put({?MODULE, 'RANGE'}, "Range: "),
    erlang:put({?MODULE, 'RELOAD'}, "Reload: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, reloadTime, 0),
    allbinary_java:init_field(This, targetingTime, 0),
    erlang:put({This, speed}, erlang:get(allbinary_java:static_key('BasicDecimal', 'ZERO_BIGDECIMAL'))),
    erlang:put({This, 'MAX'}, 10240),
    erlang:put({This, 'ZERO'}, 0),
    ok.


new(ReloadTime, TargetingTime, Speed, Damage, Dissipation) when is_integer(ReloadTime), is_integer(TargetingTime), is_integer(Speed), is_integer(Damage), is_integer(Dissipation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ReloadTime, TargetingTime, Speed, Damage, Dissipation),
    This.

'$init'(This, ReloadTime, TargetingTime, Speed, Damage, Dissipation) when is_integer(ReloadTime), is_integer(TargetingTime), is_integer(Speed), is_integer(Damage), is_integer(Dissipation) ->
    'SimpleWeaponProperties':'$init'(This),
    init_fields(This),
        case (((Speed < erlang:get({This, 'MAX'})) andalso (Speed =/= 0)) andalso (not erlang:get(allbinary_java:static_key('WeaponProperties', messageSent)))) of
            true ->
            MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ",
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':put((fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):toString(Target_N66229) end)((fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):appendlong(Target_N66236, Speed) end)((fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):append(Target_N66243, MESSAGE) end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})),
            erlang:put(allbinary_java:static_key('WeaponProperties', messageSent), true);
            false -> ok
        end,
        (erlang:get({This, '$class'})):setReloadTime(This, ReloadTime),
        (erlang:get({This, '$class'})):setTargetingTime(This, TargetingTime),
        (erlang:get({This, '$class'})):setDamage(This, Damage),
        (erlang:get({This, '$class'})):setDissipation(This, Dissipation),
        (erlang:get({This, '$class'})):setSpeed(This, 'BasicDecimal':new(Speed)),
        case (Dissipation =/= erlang:get({This, 'ZERO'})) of
            true ->
            UnscaledDamage = ((fun(Target_N66544) -> (erlang:get({Target_N66544, '$class'})):getUnscaled(Target_N66544) end)(erlang:get({This, speed})) * Damage),
            ScaledDissipation = (Dissipation * (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):getScaledFactorValue(Target_N66614) end)(erlang:get({This, speed}))),
            Value = ((UnscaledDamage div ScaledDissipation)),
            (erlang:get({This, '$class'})):setRange(This, (((Value * 9)) div 10));
            false -> ok
        end.

setReloadTime(This, ReloadTime) when is_integer(ReloadTime) ->
        erlang:put({This, reloadTime}, ReloadTime);
setReloadTime(This, Argument1) ->
    'SimpleWeaponProperties':setReloadTime(This, Argument1).

getReloadTime(This) ->
        erlang:get({This, reloadTime}).

setTargetingTime(This, TargetingTime) when is_integer(TargetingTime) ->
        erlang:put({This, targetingTime}, TargetingTime);
setTargetingTime(This, Argument1) ->
    'SimpleWeaponProperties':setTargetingTime(This, Argument1).

getTargetingTime(This) ->
        erlang:get({This, targetingTime}).

getSpeed(This) ->
        erlang:get({This, speed}).

setSpeed(This, Speed) ->
        erlang:put({This, speed}, Speed).

getDamageI(This, Range) when is_integer(Range) ->
        ((erlang:get({This, '$class'})):getDamage(This) - (allbinary_java:divide((((erlang:get({This, '$class'})):getDissipation(This) * Range)), (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):getScaled(Target_N67249) end)(erlang:get({This, speed})))));
getDamageI(This, Argument1) ->
    'SimpleWeaponProperties':getDamageI(This, Argument1).

toStringArray(This) ->
        erlang:put({local, ?MODULE, 'N67432', index}, 0),
        erlang:put({local, ?MODULE, 'N67432', stringArray}, array:new(3, {default, undefined})),
        StringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N67432', stringArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N67432', index}), erlang:put({local, ?MODULE, 'N67432', index}, erlang:get({local, ?MODULE, 'N67432', index}) + 1)), (fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):toString(Target_N67607) end)((fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):appendint(Target_N67614, trunc((erlang:get({This, '$class'})):getDamage(This))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'DAMAGE'))))), erlang:get({local, ?MODULE, 'N67432', stringArray}))),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        erlang:put({local, ?MODULE, 'N67432', stringArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N67432', index}), erlang:put({local, ?MODULE, 'N67432', index}, erlang:get({local, ?MODULE, 'N67432', index}) + 1)), (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):toString(Target_N67749) end)((fun(Target_N67756) -> (erlang:get({Target_N67756, '$class'})):appendint(Target_N67756, trunc((erlang:get({This, '$class'})):getRange(This))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'RANGE'))))), erlang:get({local, ?MODULE, 'N67432', stringArray}))),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        erlang:put({local, ?MODULE, 'N67432', stringArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N67432', index}), erlang:put({local, ?MODULE, 'N67432', index}, erlang:get({local, ?MODULE, 'N67432', index}) + 1)), (fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):toString(Target_N67895) end)((fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):appendlong(Target_N67902, (erlang:get({This, '$class'})):getReloadTime(This)) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'RELOAD'))))), erlang:get({local, ?MODULE, 'N67432', stringArray}))),
        erlang:get({local, ?MODULE, 'N67432', stringArray}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N68058) -> (erlang:get({Target_N68058, '$class'})):appendint(Target_N68058, trunc((erlang:get({This, '$class'})):getDamage(This))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'DAMAGE')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (fun(Target_N68166) -> (erlang:get({Target_N68166, '$class'})):appendint(Target_N68166, trunc((erlang:get({This, '$class'})):getRange(This))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'RANGE')))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (fun(Target_N68274) -> (erlang:get({Target_N68274, '$class'})):appendlong(Target_N68274, (erlang:get({This, '$class'})):getReloadTime(This)) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('WeaponProperties', 'RELOAD')))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

