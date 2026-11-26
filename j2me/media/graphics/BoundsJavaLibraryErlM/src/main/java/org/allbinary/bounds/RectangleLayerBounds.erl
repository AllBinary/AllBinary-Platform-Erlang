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
% package org.allbinary.bounds
% import org.allbinary.graphics.Rectangle

-module('RectangleLayerBounds').
-allbinary_package('org.allbinary.bounds').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerBounds']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerBounds', Function, Arguments).

init_fields(This) ->
    ok.


new(Rectangle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Rectangle),
    This.

'$init'(This, Rectangle) ->
        'LayerBounds':'$init'(This, Rectangle),
        init_fields(This).

visit(This, BoundsVisitorInterface) ->
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getX(BoundsVisitorInterface) > (fun(Target_N65703) -> (erlang:get({Target_N65703, '$class'})):getMaxX(Target_N65703) end)(erlang:get({This, rectangle}))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):maxX(BoundsVisitorInterface);
            false -> ok
        end,
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getY(BoundsVisitorInterface) > (fun(Target_N65774) -> (erlang:get({Target_N65774, '$class'})):getMaxY(Target_N65774) end)(erlang:get({This, rectangle}))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):maxY(BoundsVisitorInterface);
            false -> ok
        end,
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getX(BoundsVisitorInterface) < (fun(Target_N65845) -> (erlang:get({Target_N65845, '$class'})):getX(Target_N65845) end)((fun(Target_N65852) -> (erlang:get({Target_N65852, '$class'})):getPoint(Target_N65852) end)(erlang:get({This, rectangle})))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):minX(BoundsVisitorInterface);
            false -> ok
        end,
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getY(BoundsVisitorInterface) < (fun(Target_N65924) -> (erlang:get({Target_N65924, '$class'})):getY(Target_N65924) end)((fun(Target_N65931) -> (erlang:get({Target_N65931, '$class'})):getPoint(Target_N65931) end)(erlang:get({This, rectangle})))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):minY(BoundsVisitorInterface);
            false -> ok
        end.

