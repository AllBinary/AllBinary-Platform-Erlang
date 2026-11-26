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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.layer.Layer

-module('PaintableLayerComposite').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, paintableArray, undefined),
    ok.


new(PaintableArray) when (is_tuple(PaintableArray) orelse PaintableArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PaintableArray),
    This.

'$init'(This, PaintableArray) when (is_tuple(PaintableArray) orelse PaintableArray =:= undefined) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, paintableArray}, PaintableArray).

paint(This, Graphics) ->
        erlang:put({local, ?MODULE, 'N65825', index}, array:size(erlang:get({This, paintableArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65825', index}, erlang:get({local, ?MODULE, 'N65825', index}) - 1), erlang:get({local, ?MODULE, 'N65825', index}) end >= 0) of true ->
            (fun(Target_N65844) -> (erlang:get({Target_N65844, '$class'})):paint(Target_N65844, Graphics) end)(array:get(erlang:get({local, ?MODULE, 'N65825', index}), erlang:get({This, paintableArray}))),
            Loop();
        false -> ok end end)().

paintThreed(This, Graphics) ->
        erlang:put({local, ?MODULE, 'N66008', paintableInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66008', index}, array:size(erlang:get({This, paintableArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66008', index}, erlang:get({local, ?MODULE, 'N66008', index}) - 1), erlang:get({local, ?MODULE, 'N66008', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66008', paintableInterface}, array:get(erlang:get({local, ?MODULE, 'N66008', index}), erlang:get({This, paintableArray}))),
            (fun(Target_N66106) -> (erlang:get({Target_N66106, '$class'})):paintThreed(Target_N66106, Graphics) end)(erlang:get({local, ?MODULE, 'N66008', paintableInterface})),
            Loop();
        false -> ok end end)().

