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
% package org.allbinary.logic.math
% import org.allbinary.logic.string.StringMaker

-module('Orientation').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, 'Orientation':new(0, 0, 0)),
    erlang:put({?MODULE, 'SINGLETON'}, 'Orientation':new(0, 0, 0)),
    ok.

init_fields(This) ->
    erlang:put({This, yaw}, 'BasicDecimal':new(0)),
    erlang:put({This, pitch}, 'BasicDecimal':new(0)),
    erlang:put({This, roll}, 'BasicDecimal':new(0)),
    ok.


getInstance(Yaw, Pitch, Roll) when is_integer(Yaw), is_integer(Pitch), is_integer(Roll) ->
        (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):setint(Target_N65893, Yaw) end)(erlang:get({erlang:get(allbinary_java:static_key('Orientation', 'SINGLETON')), yaw})),
        (fun(Target_N65940) -> (erlang:get({Target_N65940, '$class'})):setint(Target_N65940, Pitch) end)(erlang:get({erlang:get(allbinary_java:static_key('Orientation', 'SINGLETON')), pitch})),
        (fun(Target_N65987) -> (erlang:get({Target_N65987, '$class'})):setint(Target_N65987, Roll) end)(erlang:get({erlang:get(allbinary_java:static_key('Orientation', 'SINGLETON')), roll})),
        erlang:get(allbinary_java:static_key('Orientation', 'SINGLETON')).

new(Yaw, Pitch, Roll) when is_integer(Yaw), is_integer(Pitch), is_integer(Roll) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Yaw, Pitch, Roll),
    This.

'$init'(This, Yaw, Pitch, Roll) when is_integer(Yaw), is_integer(Pitch), is_integer(Roll) ->
    init_fields(This),
        (fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):setint(Target_N66134, Yaw) end)(erlang:get({This, yaw})),
        (fun(Target_N66168) -> (erlang:get({Target_N66168, '$class'})):setint(Target_N66168, Pitch) end)(erlang:get({This, pitch})),
        (fun(Target_N66202) -> (erlang:get({Target_N66202, '$class'})):setint(Target_N66202, Roll) end)(erlang:get({This, roll})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Y: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):toString(Target_N66383) end)(erlang:get({This, yaw}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " P: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):toString(Target_N66452) end)(erlang:get({This, pitch}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " R: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66521) -> (erlang:get({Target_N66521, '$class'})):toString(Target_N66521) end)(erlang:get({This, roll}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

