% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.view
% import org.allbinary.layer.AllBinaryLayer

-module('ViewPosition').
-allbinary_package('org.allbinary.view').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ViewPositionBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ViewPositionBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, allbinaryLayer}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    ok.


getInstanceD() ->
        'ViewPosition':new(0, 0, 0).

new(X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, X, Y, Z),
    This.

'$init'(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'ViewPositionBase':'$init'(This, X, Y, Z),
        init_fields(This).

getX(This) ->
        (fun(Target_N65840) -> (erlang:get({Target_N65840, '$class'})):getXP(Target_N65840) end)(erlang:get({This, allbinaryLayer})).

getY(This) ->
        (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):getYP(Target_N65900) end)(erlang:get({This, allbinaryLayer})).

getZ(This) ->
        (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):getZP(Target_N65960) end)(erlang:get({This, allbinaryLayer})).

getX2(This) ->
        ((erlang:get({This, '$class'})):getX(This) + (fun(Target_N66035) -> (erlang:get({Target_N66035, '$class'})):getWidth(Target_N66035) end)(erlang:get({This, allbinaryLayer}))).

getY2(This) ->
        ((erlang:get({This, '$class'})):getY(This) + (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):getHeight(Target_N66111) end)(erlang:get({This, allbinaryLayer}))).

getZ2(This) ->
        trunc((((erlang:get({This, '$class'})):getZ(This) + (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):getDepth(Target_N66193) end)(erlang:get({This, allbinaryLayer}))))).

setAllbinaryLayer(This, AllbinaryLayer) ->
        erlang:put({This, allbinaryLayer}, AllbinaryLayer).

