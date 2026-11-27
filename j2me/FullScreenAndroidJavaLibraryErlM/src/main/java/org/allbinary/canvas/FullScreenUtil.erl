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
% package org.allbinary.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.CommandListener

-module('FullScreenUtil').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FullScreenUtil':new()),
    ok.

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


getInstance() ->
        erlang:get(allbinary_java:static_key('FullScreenUtil', instance)).

% throws Exception
initOnRun(This, FullScreenInterface, CommandListener) ->
        ok.

init(This, FullScreenInterface) ->
        ok.

isScreenChange(This, IsFullScreen) when is_boolean(IsFullScreen) ->
        false.

isScreenChangeCanvas(This, FullScreenInterface) ->
        (erlang:get({This, '$class'})):isScreenChange(This, (erlang:get({FullScreenInterface, '$class'})):isFullScreenMode(FullScreenInterface)).

