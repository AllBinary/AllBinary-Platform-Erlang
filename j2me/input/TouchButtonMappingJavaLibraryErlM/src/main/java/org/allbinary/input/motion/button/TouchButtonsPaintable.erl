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
% package org.allbinary.input.motion.button
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.util.BasicArrayList

-module('TouchButtonsPaintable').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    allbinary_java:init_field(This, foregroundColor, 0),
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, touchButtonFactory}, 'TouchButtonFactory':getInstance()),
    ok.


new(BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor),
    This.

'$init'(This, BasicColor) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, foregroundBasicColor}, BasicColor),
        erlang:put({This, foregroundColor}, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)).

paint(This, Graphics) ->
        List = (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):getList(Target_N66039) end)(erlang:get({This, touchButtonFactory})),
        (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):setBasicColorP3(Target_N66077, Graphics, erlang:get({This, foregroundBasicColor}), erlang:get({This, foregroundColor})) end)(erlang:get({This, basicSetColorUtil})),
        erlang:put({local, ?MODULE, 'N66013', touchButton}, undefined),
        erlang:put({local, ?MODULE, 'N66013', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66013', index}, erlang:get({local, ?MODULE, 'N66013', index}) - 1), erlang:get({local, ?MODULE, 'N66013', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66013', touchButton}, array:get(erlang:get({local, ?MODULE, 'N66013', index}), erlang:get({List, objectArray}))),
            (fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):paint(Target_N66229, Graphics) end)(erlang:get({local, ?MODULE, 'N66013', touchButton})),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66013', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66013', index}, erlang:get({local, ?MODULE, 'N66013', index}) - 1), erlang:get({local, ?MODULE, 'N66013', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66013', touchButton}, array:get(erlang:get({local, ?MODULE, 'N66013', index}), erlang:get({List, objectArray}))),
            (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):paintHint(Target_N66388, Graphics) end)(erlang:get({local, ?MODULE, 'N66013', touchButton})),
            Loop();
        false -> ok end end)().

