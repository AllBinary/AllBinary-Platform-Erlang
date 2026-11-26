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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.graphics.CellPosition
% import org.allbinary.util.ABHashtable

-module('CachingGeographicMapCellPositionFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicGeographicMapCellPositionFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGeographicMapCellPositionFactory', Function, Arguments).

init_fields(This) ->
    ok.


new(GeographicMapInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface),
    This.

'$init'(This, GeographicMapInterface) ->
        'BasicGeographicMapCellPositionFactory':'$init'(This, GeographicMapInterface),
        init_fields(This).

% throws Exception
createInstance(This, I_column, I_row, Width, Height) when is_integer(I_column), is_integer(I_row), is_integer(Width), is_integer(Height) ->
        Hashtable = 'GeographicMapCellPositionFactory':getHashtable(),
        CellPositionKey = 'CellPosition':toStringColRow(I_column, I_row),
        erlang:put({local, ?MODULE, 'N65730', cellPositionCanBeNull}, (erlang:get({Hashtable, '$class'})):get(Hashtable, CellPositionKey)),
        case (erlang:get({local, ?MODULE, 'N65730', cellPositionCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65730', cellPositionCanBeNull}, (fun(Target_N65969) -> (erlang:get({Target_N65969, '$class'})):getInstance(Target_N65969, erlang:get({This, geographicMapInterface}), I_column, I_row, (erlang:get({This, '$class'})):getColumns(This), (erlang:get({This, '$class'})):getRows(This), Width, Height) end)(erlang:get({This, geographicMapCellPositionFactoryInterface}))),
            erlang:put({This, geographicMapCellPositionArray}, array:set(I_row, array:set(I_column, erlang:get({local, ?MODULE, 'N65730', cellPositionCanBeNull}), array:get(I_row, erlang:get({This, geographicMapCellPositionArray}))), erlang:get({This, geographicMapCellPositionArray}))),
            (erlang:get({Hashtable, '$class'})):put(Hashtable, CellPositionKey, erlang:get({local, ?MODULE, 'N65730', cellPositionCanBeNull}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65730', cellPositionCanBeNull});
createInstance(This, Argument1, Argument2, Argument3, Argument4) ->
    'BasicGeographicMapCellPositionFactory':createInstance(This, Argument1, Argument2, Argument3, Argument4).

