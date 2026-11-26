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
% package org.allbinary.graphics
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('RelativeRelationship').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_RELATIVE_RELATIONSHIP'}, 'RelativeRelationship':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), (fun(Target_N65692) -> (erlang:get({Target_N65692, '$class'})):getImmutableInstance(Target_N65692) end)('BasicArrayListUtil':getInstance()))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, typesAllowedList, undefined),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, z, 0),
    ok.


new(Point, TypesAllowedList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Point, TypesAllowedList),
    This.

'$init'(This, Point, TypesAllowedList) ->
    init_fields(This),
        erlang:put({This, x}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, y}, (erlang:get({Point, '$class'})):getY(Point)),
        erlang:put({This, z}, (erlang:get({Point, '$class'})):getZ(Point)),
        erlang:put({This, typesAllowedList}, TypesAllowedList).

getX(This) ->
        erlang:get({This, x}).

getY(This) ->
        erlang:get({This, y}).

getZ(This) ->
        erlang:get({This, z}).

getTypesAllowedList(This) ->
        erlang:get({This, typesAllowedList}).

setTypesAllowedList(This, TypesAllowedList) ->
        erlang:put({This, typesAllowedList}, TypesAllowedList).

