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
% package org.allbinary.game.commands
% import javax.microedition.lcdui.Command
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('GameCommandsFactory').
-allbinary_package('org.allbinary.game.commands').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'TOGGLE_FULLSCREEN'}, 'Command':new("Toggle FullScreen", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'TOGGLE_KEYBOARD'}, 'Command':new("Keyboard", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'SET_MENU_DISPLAYABLE'}, 'Command':new("Set Menu Displayable", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'APPLICATION_UPDATE'}, 'Command':new(erlang:get({'CommonStrings':getInstance(), 'UPDATE'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'DISPLAY_ABOUT'}, 'Command':new(erlang:get({'CanvasStrings':getInstance(), 'ABOUT'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 2)),
    erlang:put({This, 'OPEN_WEB_URL'}, 'Command':new("Open Web URL", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 2)),
    erlang:put({This, 'CLOSE_OPTIONS'}, 'Command':new("Back", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'DISPLAY_OPTIONS'}, 'Command':new(erlang:get({'CanvasStrings':getInstance(), 'OPTIONS'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 2)),
    erlang:put({This, 'START_TRACE'}, 'Command':new("Start Trace", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'STOP_TRACE'}, 'Command':new("Stop Trace", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'DEFAULT_OPTIONS'}, 'Command':new("Default", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'SHOW_GAME_CANVAS'}, 'Command':new("Back to Game", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'CLOSE_AND_SHOW_GAME_CANVAS'}, 'Command':new("Back", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'QUIT_COMMAND'}, 'Command':new("Quit", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'STOP')), 1)),
    erlang:put({This, 'RESTART_COMMAND'}, 'Command':new("Restart", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 0)),
    erlang:put({This, 'DISPLAY_SAVE_FORM'}, 'Command':new("Save To", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    erlang:put({This, 'SAVE'}, 'Command':new("Save", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    erlang:put({This, 'DISPLAY_LOAD_FORM'}, 'Command':new("Load", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    erlang:put({This, 'LOAD_FILE'}, 'Command':new("Load File", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    erlang:put({This, 'DELETE_FILE'}, 'Command':new("Delete File", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'EXIT_COMMAND'}, 'Command':new("Exit", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'EXIT')), 2)),
    erlang:put({This, 'EXIT_WITHOUT_PROGRESS_COMMAND'}, 'Command':new("Exit Without Progress", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'EXIT')), 2)),
    erlang:put({This, 'START_COMMAND'}, 'Command':new(erlang:get({'CommonStrings':getInstance(), 'START'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'CONTINUE_COMMAND'}, 'Command':new("Continue", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'SELECT_COMMAND'}, 'Command':new("Select", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'FEATURE_UPDATE'}, 'Command':new("Feature Update", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({This, 'BUY_COMMAND'}, 'Command':new("BUY", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameCommandsFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameCommandsFactory', instance), 'GameCommandsFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameCommandsFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

