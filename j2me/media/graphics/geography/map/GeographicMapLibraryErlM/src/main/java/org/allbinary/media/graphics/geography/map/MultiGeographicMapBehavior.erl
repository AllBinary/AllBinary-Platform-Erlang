% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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

-module('MultiGeographicMapBehavior').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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


% throws Exception
getCellTypeAt(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65599', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        try
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N65599', cellType}, erlang:get(allbinary_java:static_key('GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'))),
        erlang:put({local, ?MODULE, 'N65599', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65599', index}, erlang:get({local, ?MODULE, 'N65599', index}) - 1), erlang:get({local, ?MODULE, 'N65599', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65599', cellType}, (fun(Target_N65719) -> (erlang:get({Target_N65719, '$class'})):getCellTypeAt(Target_N65719, GeographicMapCellPosition) end)(array:get(erlang:get({local, ?MODULE, 'N65599', index}), GeographicMapInterfaceArray))),
            erlang:put({local, ?MODULE, 'N65599', geographicMapCellTypeArray}, array:set(erlang:get({local, ?MODULE, 'N65599', index}), erlang:get({local, ?MODULE, 'N65599', cellType}), erlang:get({local, ?MODULE, 'N65599', geographicMapCellTypeArray}))), erlang:put({'$out_array', 'getCellTypeAt', 3, 2}, erlang:get({local, ?MODULE, 'N65599', geographicMapCellTypeArray})),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65599', geographicMapCellTypeArray})
        after
            case erlang:get({'$out_array_taking', 'getCellTypeAt', 3, 2}) of true -> ok; _ -> allbinary_java:publish_array_update(GeographicMapCellTypeArray, erlang:get({local, ?MODULE, 'N65599', geographicMapCellTypeArray})) end,
            ok end.

