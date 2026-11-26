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
% package org.allbinary.graphics.j2me.workarea.canvas
% import org.allbinary.graphics.GPoint

-module('Grid').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, grid, undefined),
    erlang:put({This, isGridOn}, true),
    erlang:put({This, isGridPossible}, false),
    erlang:put({This, zoom}, 3),
    erlang:put({This, isChanged}, true),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Grid) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Grid),
    This.

'$init'(This, Grid) ->
    init_fields(This),
        erlang:put({This, grid}, erlang:get({Grid, grid})),
        (erlang:get({This, '$class'})):showGrid(This, erlang:get({Grid, isGridOn})),
        erlang:put({This, isGridPossible}, erlang:get({Grid, isGridPossible})),
        (erlang:get({This, '$class'})):setZoom(This, (erlang:get({Grid, '$class'})):getZoom(Grid)).

isGridOn(This) ->
        erlang:get({This, isGridOn}).

isGridPossible(This) ->
        erlang:get({This, isGridPossible}).

getGrid(This) ->
        erlang:get({This, grid}).

getZoom(This) ->
        erlang:get({This, zoom}).

showGrid(This, Value) when is_boolean(Value) ->
        erlang:put({This, isGridOn}, Value).

setZoom(This, Zoom) when is_integer(Zoom) ->
        erlang:put({local, ?MODULE, 'N66209', zoom}, Zoom),
        erlang:put({This, zoom}, erlang:get({local, ?MODULE, 'N66209', zoom})),
        case (erlang:get({This, zoom}) < 1) of
            true ->
            erlang:put({local, ?MODULE, 'N66209', zoom}, 1);
            false -> ok
        end,
        erlang:put({This, isChanged}, true).

