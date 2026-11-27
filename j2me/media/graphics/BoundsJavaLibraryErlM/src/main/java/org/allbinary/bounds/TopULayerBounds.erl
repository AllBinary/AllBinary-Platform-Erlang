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
% import org.allbinary.graphics.GameRectangle

-module('TopULayerBounds').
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
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getX(BoundsVisitorInterface) > (fun(Target_N65705) -> (erlang:get({Target_N65705, '$class'})):getMaxX(Target_N65705) end)(erlang:get({This, rectangle}))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):maxX(BoundsVisitorInterface);
            false -> ok
        end,
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getX(BoundsVisitorInterface) < (fun(Target_N65776) -> (erlang:get({Target_N65776, '$class'})):getX(Target_N65776) end)((fun(Target_N65783) -> (erlang:get({Target_N65783, '$class'})):getPoint(Target_N65783) end)(erlang:get({This, rectangle})))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):minX(BoundsVisitorInterface);
            false -> ok
        end,
        case ((erlang:get({BoundsVisitorInterface, '$class'})):getY(BoundsVisitorInterface) < (fun(Target_N65855) -> (erlang:get({Target_N65855, '$class'})):getY(Target_N65855) end)((fun(Target_N65862) -> (erlang:get({Target_N65862, '$class'})):getPoint(Target_N65862) end)(erlang:get({This, rectangle})))) of
            true ->
            (erlang:get({BoundsVisitorInterface, '$class'})):minY(BoundsVisitorInterface);
            false -> ok
        end.

