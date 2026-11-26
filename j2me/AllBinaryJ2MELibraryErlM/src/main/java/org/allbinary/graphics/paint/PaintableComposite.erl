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
% package org.allbinary.graphics.paint
% import javax.microedition.lcdui.Graphics

-module('PaintableComposite').
-allbinary_package('org.allbinary.graphics.paint').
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
        lists:foreach(fun(Index) ->
            (fun(Target_N65759) -> (erlang:get({Target_N65759, '$class'})):paint(Target_N65759, Graphics) end)(array:get(Index, erlang:get({This, paintableArray})))
        end, lists:seq((array:size(erlang:get({This, paintableArray})) - 1), 0, -1)).

paintThreed(This, Graphics) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):paintThreed(Target_N65962, Graphics) end)(array:get(Index, erlang:get({This, paintableArray})))
        end, lists:seq((array:size(erlang:get({This, paintableArray})) - 1), 0, -1)).

