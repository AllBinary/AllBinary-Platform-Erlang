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
% package org.allbinary.game.layer.special
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.input.GameInputProcessor

-module('AnalogInputBuilder').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnalogInputBuilder':new()),
    ok.

init_fields(This) ->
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
        erlang:get(allbinary_java:static_key('AnalogInputBuilder', instance)).

disable(This, InputProcessorArray, CollidableDestroyableDamageableLayer) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, InputProcessorArray),
        try
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), 'SpecialUpGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), 'SpecialDownGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), 'SpecialRightGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), 'SpecialLeftGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), 'Special1GameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65752', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM5')), 'Special3GameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65752', inputProcessorArray})))
        after
            allbinary_java:publish_array_update(InputProcessorArray, erlang:get({local, ?MODULE, 'N65752', inputProcessorArray})),
            ok end.

enable(This, InputProcessorArray, CollidableDestroyableDamageableLayer) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, InputProcessorArray),
        try
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), 'SpecialAnalogUpGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), 'SpecialAnalogDownGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), 'SpecialAnalogRightGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), 'SpecialAnalogLeftGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), 'SpecialAnalogLeftTriggerGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66207', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM5')), 'SpecialAnalogRightTriggerGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66207', inputProcessorArray})))
        after
            allbinary_java:publish_array_update(InputProcessorArray, erlang:get({local, ?MODULE, 'N66207', inputProcessorArray})),
            ok end.

