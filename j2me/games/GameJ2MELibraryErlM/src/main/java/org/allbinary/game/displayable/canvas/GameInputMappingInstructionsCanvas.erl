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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.paint.ColorFillBasePaintable
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.draw.DrawStringUtil
% import org.allbinary.logic.string.StringUtil

-module('GameInputMappingInstructionsCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameCommandCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameCommandCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DISPLAY'}, 'Command':new("Help", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({?MODULE, 'CLOSE'}, 'Command':new("Close", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({?MODULE, 'NAME'}, "GameInputMappingInstructionsCanvas"),
    ok.

init_fields(This) ->
    erlang:put({This, drawStringUtil}, 'DrawStringUtil':getInstance()),
    erlang:put({This, 'TITLE'}, "Input Instructions"),
    erlang:put({This, instructions}, array:from_list(["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."])),
    allbinary_java:init_field(This, colorFillPaintable, undefined),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(CommandListener, AllBinaryGameLayerManager) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, AllBinaryGameLayerManager),
    This.

'$init'(This, CommandListener, AllBinaryGameLayerManager) ->
        'GameCommandCanvas':'$init'(This, CommandListener, erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'NAME')), (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)),
        init_fields(This),
        (fun(Target_N66458) -> (erlang:get({Target_N66458, '$class'})):putF(Target_N66458, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, colorFillPaintable}, (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):getInstance(Target_N66540, (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), false) end)('ColorFillPaintableFactory':getInstance())).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'CLOSE'))),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

paint(This, Graphics) ->
        (fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):process(Target_N66793, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):paint(Target_N66831, Graphics) end)(erlang:get({This, colorFillPaintable})),
        HalfWidth = (fun(Target_N66873) -> (erlang:get({Target_N66873, '$class'})):getLastHalfWidth(Target_N66873) end)(erlang:get({This, displayInfo})),
        BeginWidth = (((fun(Target_N66922) -> (erlang:get({Target_N66922, '$class'})):stringWidth(Target_N66922, erlang:get({This, 'TITLE'})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, foregroundColor})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'TITLE'}), (HalfWidth - BeginWidth), erlang:get({This, fontHeight}), erlang:get({This, anchor})),
        (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):drawCenterStrings(Target_N67092, Graphics, erlang:get({This, instructions}), (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):getLastWidth(Target_N67131) end)(erlang:get({This, displayInfo})), erlang:get({This, fontHeight}), HalfWidth, (3 * erlang:get({This, fontHeight}))) end)(erlang:get({This, drawStringUtil})),
        'GameCommandCanvas':paint(This, Graphics).

