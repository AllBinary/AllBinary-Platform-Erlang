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
% package org.allbinary.log
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('LOGGING').
-allbinary_package('org.allbinary.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, logging}, 'BasicArrayListD':new()),
    put({?MODULE, 'GRAPHICSPAINT'}, 'LOGGING':new("Graphics Paint")),
    put({?MODULE, 'GRAPHICSCREATION'}, 'LOGGING':new("Graphics Creation")),
    put({?MODULE, 'GRAPHICSDELETION'}, 'LOGGING':new("Graphics Deletion")),
    put({?MODULE, 'LOADINGERROR'}, 'LOGGING':new("Loading Error")),
    put({?MODULE, 'MENUEVENT'}, 'LOGGING':new("Menu Action Event")),
    put({?MODULE, 'MOUSEEVENT'}, 'LOGGING':new("Mouse Action Event")),
    put({?MODULE, 'KEYEVENT'}, 'LOGGING':new("Keyboard Action Event")),
    put({?MODULE, 'ACTIONEVENT'}, 'LOGGING':new("Action Event")),
    put({?MODULE, 'ADJUSTMENTEVENT'}, 'LOGGING':new("Adjustment Action Event")),
    put({?MODULE, 'COMPONENTEVENT'}, 'LOGGING':new("Component Action Event")),
    put({?MODULE, 'CONTAINEREVENT'}, 'LOGGING':new("Container Action Event")),
    put({?MODULE, 'FOCUSEVENT'}, 'LOGGING':new("Focus Action Event")),
    put({?MODULE, 'HIERARCHYEVENT'}, 'LOGGING':new("Hierarchy Action Event")),
    put({?MODULE, 'INPUTEVENT'}, 'LOGGING':new("Input Action Event")),
    put({?MODULE, 'INVOCATIONEVENT'}, 'LOGGING':new("Invocation Action Event")),
    put({?MODULE, 'ITEMEVENT'}, 'LOGGING':new("Item Action Event")),
    put({?MODULE, 'PAINTEVENT'}, 'LOGGING':new("Paint Action Event")),
    put({?MODULE, 'TEXTEVENT'}, 'LOGGING':new("Text Action Event")),
    put({?MODULE, 'WINDOWEVENT'}, 'LOGGING':new("Window Action Event")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Value) when (is_list(Value) orelse Value =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Value),
    This.

'$init'(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
    init_fields(This),
        put({This, name}, Value),
        (fun(Target_N65768) -> (get({Target_N65768, '$class'})):add(Target_N65768, Value) end)(get(allbinary_java:static_key('LOGGING', logging))).

contains(LogType) ->
        (fun(Target_N65849) -> (get({Target_N65849, '$class'})):contains(Target_N65849, (get({LogType, '$class'})):toString(LogType)) end)(get(allbinary_java:static_key('LOGGING', logging))).

toString(This) ->
        get({This, name}).

