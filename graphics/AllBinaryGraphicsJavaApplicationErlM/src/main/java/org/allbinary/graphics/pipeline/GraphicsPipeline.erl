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
% package org.allbinary.graphics.pipeline
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GraphicsPipeline').
-allbinary_package('org.allbinary.graphics.pipeline').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicGraphicsPipeline']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGraphicsPipeline', Function, Arguments).

init_fields(This) ->
    ok.


new(Points) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Points),
    This.

'$init'(This, Points) ->
        'BasicGraphicsPipeline':'$init'(This, Points),
        init_fields(This).

% throws Exception
rotateTheta(This, ATheta) when is_number(ATheta) ->
        NewVector = 'BasicArrayListD':new(),
        Size = (fun(Target_N65814) -> (erlang:get({Target_N65814, '$class'})):size(Target_N65814) end)(erlang:get({This, pointBasicArrayList})),
        lists:foreach(fun(Index) ->
            SecondPoint = (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):get(Target_N65867, Index) end)(erlang:get({This, pointBasicArrayList})),
            SecondX = ((((erlang:get({SecondPoint, '$class'})):getX(SecondPoint) * math:cos(ATheta))) - (((erlang:get({SecondPoint, '$class'})):getY(SecondPoint) * math:sin(ATheta)))),
            SecondY = ((((erlang:get({SecondPoint, '$class'})):getX(SecondPoint) * math:sin(ATheta))) + (((erlang:get({SecondPoint, '$class'})):getY(SecondPoint) * math:cos(ATheta)))),
            Point = (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):createXY(Target_N66194, (trunc(SecondX)), (trunc(SecondY))) end)('PointFactory':getInstance()),
            (erlang:get({NewVector, '$class'})):add(NewVector, Point)
        end, lists:seq(0, Size - 1)),
        erlang:put({This, pointBasicArrayList}, NewVector);
rotateTheta(This, Argument1) ->
    'BasicGraphicsPipeline':rotateTheta(This, Argument1).

