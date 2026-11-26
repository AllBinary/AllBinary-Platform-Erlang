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
% import javax.microedition.lcdui.Canvas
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
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, InputProcessorArray),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'UP')), 'SpecialUpGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), 'SpecialDownGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), 'SpecialRightGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), 'SpecialLeftGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), 'Special1GameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N65751', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM5')), 'Special3GameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N65751', inputProcessorArray}))).

enable(This, InputProcessorArray, CollidableDestroyableDamageableLayer) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, InputProcessorArray),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'UP')), 'SpecialAnalogUpGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), 'SpecialAnalogDownGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), 'SpecialAnalogRightGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), 'SpecialAnalogLeftGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), 'SpecialAnalogLeftTriggerGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))),
        erlang:put({local, ?MODULE, 'N66200', inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM5')), 'SpecialAnalogRightTriggerGameInputProcessor':new(CollidableDestroyableDamageableLayer), erlang:get({local, ?MODULE, 'N66200', inputProcessorArray}))).

