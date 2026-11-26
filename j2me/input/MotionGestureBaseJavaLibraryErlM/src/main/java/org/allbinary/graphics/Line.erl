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

-module('Line').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, p1, undefined),
    allbinary_java:init_field(This, p2, undefined),
    allbinary_java:init_field(This, deltaX, 0.0),
    allbinary_java:init_field(This, deltaY, 0.0),
    ok.


new(P1, P2) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, P1, P2),
    This.

'$init'(This, P1, P2) ->
    init_fields(This),
        erlang:put({This, p1}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
        erlang:put({This, p2}, erlang:get({This, p1})),
        (erlang:get({This, '$class'})):setP1(This, P1),
        (erlang:get({This, '$class'})):setP2(This, P2).

getGradient(This) ->
        ((erlang:get({This, '$class'})):getDeltaY(This) / (erlang:get({This, '$class'})):getDeltaX(This)).

update(This) ->
        erlang:put({This, deltaX}, (float((fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):getX(Target_N65976) end)((erlang:get({This, '$class'})):getP1(This))) - (fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):getX(Target_N66000) end)((erlang:get({This, '$class'})):getP2(This)))),
        erlang:put({This, deltaY}, (float((fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):getY(Target_N66047) end)((erlang:get({This, '$class'})):getP1(This))) - (fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):getY(Target_N66071) end)((erlang:get({This, '$class'})):getP2(This)))).

getDeltaX(This) ->
        erlang:get({This, deltaX}).

getDeltaY(This) ->
        erlang:get({This, deltaY}).

getP1(This) ->
        erlang:get({This, p1}).

getP2(This) ->
        erlang:get({This, p2}).

setP1(This, P1) ->
        erlang:put({This, p1}, P1),
        (erlang:get({This, '$class'})):update(This).

setP2(This, P2) ->
        erlang:put({This, p2}, P2),
        (erlang:get({This, '$class'})):update(This).

