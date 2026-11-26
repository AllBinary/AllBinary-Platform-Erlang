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
% import org.allbinary.string.CommonSeps

-module('MouseStrings').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MouseStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MOUSE_PRESSED'}, "mousePressed"),
    erlang:put({This, 'MOUSE_RELEASED'}, "mouseReleased"),
    erlang:put({This, 'MOUSE_CLICKED'}, "mouseClicked"),
    erlang:put({This, 'MOUSE_DRAGGED'}, "mouseDragged"),
    erlang:put({This, 'MOUSE_MOVED'}, "mouseMoved"),
    erlang:put({This, 'MOUSE_PRESSED_LABEL'}, allbinary_java:string_concat(["MousePressed", erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})])),
    erlang:put({This, 'MOUSE_RELEASED_LABEL'}, allbinary_java:string_concat(["MouseReleased", erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})])),
    erlang:put({This, 'MOUSE_CLICKED_LABEL'}, allbinary_java:string_concat(["MouseClicked", erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})])),
    erlang:put({This, 'MOUSE_DRAGGED_LABEL'}, allbinary_java:string_concat(["MouseDragged", erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})])),
    erlang:put({This, 'MOUSE_MOVED_LABEL'}, allbinary_java:string_concat(["MouseMoved", erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})])),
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
        erlang:get(allbinary_java:static_key('MouseStrings', instance)).

