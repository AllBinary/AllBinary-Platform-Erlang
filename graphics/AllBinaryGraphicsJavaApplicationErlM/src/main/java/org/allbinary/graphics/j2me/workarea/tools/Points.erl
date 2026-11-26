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
% package org.allbinary.graphics.j2me.workarea.tools
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('Points').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PointsInterface
-allbinary_implements(['PointsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, pointVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, pointVector}, 'BasicArrayListD':new()).

init(This) ->
        (fun(Target_N65757) -> (erlang:get({Target_N65757, '$class'})):clear(Target_N65757) end)(erlang:get({This, pointVector})).

getPoints(This) ->
        erlang:get({This, pointVector}).

addPoints(This, Vector) ->
        (fun(Target_N65850) -> (erlang:get({Target_N65850, '$class'})):addAll2(Target_N65850, Vector) end)(erlang:get({This, pointVector})).

isValid(This) ->
        try
        case ((fun(Target_N65933) -> (erlang:get({Target_N65933, '$class'})):size(Target_N65933) end)(erlang:get({This, pointVector})) > 1) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSize(This) ->
        (fun(Target_N66017) -> (erlang:get({Target_N66017, '$class'})):size(Target_N66017) end)(erlang:get({This, pointVector})).

