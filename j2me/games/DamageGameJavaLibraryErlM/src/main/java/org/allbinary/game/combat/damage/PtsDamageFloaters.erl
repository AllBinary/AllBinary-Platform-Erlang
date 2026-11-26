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
% package org.allbinary.game.combat.damage
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorArrayIndexer
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.java.character.CharArrayFactory
% import org.allbinary.logic.math.PrimitiveLongUtil
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase

-module('PtsDamageFloaters').
-allbinary_package('org.allbinary.game.combat.damage').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DamageFloaters']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DamageFloaters', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, basicColorArrayIndexer}, 'BasicColorArrayIndexer':new(array:from_list([erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}), erlang:get({'BasicColorFactory':getInstance(), 'RED'}), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'}), erlang:get({'BasicColorFactory':getInstance(), 'BLUE'})]))),
    ok.

init_fields(This) ->
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    allbinary_java:init_field(This, layerInterface, undefined),
    erlang:put({This, lastDamage}, array:new(5, {default, 0})),
    erlang:put({This, lastDamageString}, array:new(5, {default, array:new(0, {default, 0})})),
    erlang:put({This, lastDamageStringSizeArray}, array:new(5, {default, 0})),
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(5)),
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    erlang:put({This, myRandomFactory}, 'MyRandomFactory':getInstance()),
    ok.


new(LayerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface),
    This.

'$init'(This, LayerInterface) ->
    'DamageFloaters':'$init'(This),
    init_fields(This),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(100000)),
        erlang:put({This, layerInterface}, LayerInterface),
        CHAR_ARRAY = (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):getZeroCharArray(Target_N66537) end)('CharArrayFactory':getInstance()),
        lists:foreach(fun(Index) ->
            erlang:put({This, lastDamageString}, array:set(Index, CHAR_ARRAY, erlang:get({This, lastDamageString})))
        end, lists:seq((array:size(erlang:get({This, lastDamageString})) - 1), 0, -1)).

add(This, Damage) when is_integer(Damage) ->
        Index = (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):getIndex(Target_N66769) end)(erlang:get({This, circularIndexUtil})),
        erlang:put({This, lastDamage}, array:set(Index, Damage, erlang:get({This, lastDamage}))),
        erlang:put({This, lastDamageString}, array:set(Index, (fun(Target_N66870) -> (erlang:get({Target_N66870, '$class'})):getCharArray(Target_N66870, array:get(Index, erlang:get({This, lastDamage}))) end)(erlang:get({This, primitiveLongUtil})), erlang:get({This, lastDamageString}))),
        erlang:put({This, lastDamageStringSizeArray}, array:set(Index, (fun(Target_N66947) -> (erlang:get({Target_N66947, '$class'})):getCurrentTotalDigits(Target_N66947) end)(erlang:get({This, primitiveLongUtil})), erlang:get({This, lastDamageStringSizeArray}))),
        (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):next(Target_N66971) end)(erlang:get({This, circularIndexUtil}));
add(This, Argument1) ->
    'DamageFloaters':add(This, Argument1).

paint(This, Graphics) ->
        ViewPosition = (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):getViewPosition(Target_N67111) end)(erlang:get({This, layerInterface})),
        X = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        Y = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, lastDamage})) =/= 0) of
                true ->
                Delta = (10 * ((Index + 2))),
                (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):setBasicColorP(Target_N67342, Graphics, (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):get(Target_N67370) end)(erlang:get(allbinary_java:static_key('PtsDamageFloaters', basicColorArrayIndexer)))) end)(erlang:get({This, basicSetColorUtil})),
                (erlang:get({Graphics, '$class'})):drawChars(Graphics, array:get(Index, erlang:get({This, lastDamageString})), 0, array:get(Index, erlang:get({This, lastDamageStringSizeArray})), (X - (fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):getNextInt(Target_N67479, Delta) end)(erlang:get({This, myRandomFactory}))), (Y - Delta), 0),
                (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):next(Target_N67545) end)(erlang:get(allbinary_java:static_key('PtsDamageFloaters', basicColorArrayIndexer)));
                false -> ok
            end,
            erlang:put({This, lastDamage}, array:set(Index, 0, erlang:get({This, lastDamage})))
        end, lists:seq((array:size(erlang:get({This, lastDamage})) - 1), 0, -1)).

