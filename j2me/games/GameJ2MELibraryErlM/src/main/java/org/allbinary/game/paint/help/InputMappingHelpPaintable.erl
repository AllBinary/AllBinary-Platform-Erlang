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
% package org.allbinary.game.paint.help
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.mapping.GameInputMapping
% import org.allbinary.game.input.mapping.PersistentInputMapping
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('InputMappingHelpPaintable').
-allbinary_package('org.allbinary.game.paint.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HelpPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HelpPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'AND'}, " and "),
    erlang:put({?MODULE, 'SEP'}, ", "),
    erlang:put({?MODULE, 'MORE_THAN_TWO_IN_LIST_AND'}, ", and "),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, gameInputMappingArray, undefined),
    erlang:put({This, keyMappingArray}, array:new(0, {default, undefined})),
    erlang:put({This, actionBasicColor}, erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'})),
    erlang:put({This, inputBasicColorArray}, array:new(0, {default, array:new(0, {default, undefined})})),
    allbinary_java:init_field(This, selectedBasicColor, undefined),
    erlang:put({This, updateMyFontProperties}, 'UpdateMyFontProperties':new()),
    ok.


new(GameInputMappingArray, BackgroundBasicColor, BasicColor) when (is_tuple(GameInputMappingArray) orelse GameInputMappingArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameInputMappingArray, BackgroundBasicColor, BasicColor),
    This.

'$init'(This, GameInputMappingArray, BackgroundBasicColor, BasicColor) when (is_tuple(GameInputMappingArray) orelse GameInputMappingArray =:= undefined) ->
        'HelpPaintable':'$init'(This, "Input Mapping", BackgroundBasicColor, BasicColor),
        init_fields(This),
        erlang:put({This, gameInputMappingArray}, GameInputMappingArray),
        (erlang:get({This, '$class'})):update(This, erlang:get({This, 'NONE'}), erlang:get({This, 'NONE'})),
        case ((BackgroundBasicColor =:= erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'})) orelse (BasicColor =:= erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'}))) of
            true ->
            erlang:put({This, selectedBasicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'RED'}));
            false ->
            erlang:put({This, selectedBasicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'}))
        end.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        UpdateMyFontProperties = 'UpdateMyFontProperties':new(),
        erlang:put({UpdateMyFontProperties, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        StringMaker = 'StringMaker':new(),
        InputInfo = erlang:get({This, inputInfo}),
        Size = array:size(InputInfo),
        erlang:put({UpdateMyFontProperties, actionStringArray}, array:new(Size, {default, undefined})),
        erlang:put({UpdateMyFontProperties, keymappingBeginWidthArray}, array:new(Size, {default, 0})),
        erlang:put({UpdateMyFontProperties, actionStringDeltaXArray}, array:new(Size, {default, 0})),
        erlang:put({UpdateMyFontProperties, inputDeltaXArray}, array:new(Size, {default, array:new(0, {default, 0})})),
        erlang:put({UpdateMyFontProperties, sepArray}, array:new(Size, {default, array:new(0, {default, undefined})})),
        erlang:put({UpdateMyFontProperties, sepWidthArray}, array:new(Size, {default, array:new(0, {default, 0})})),
        erlang:put({local, ?MODULE, 'N67299', list}, undefined),
        erlang:put({local, ?MODULE, 'N67299', keyMappings}, undefined),
        erlang:put({local, ?MODULE, 'N67299', actionString}, undefined),
        erlang:put({local, ?MODULE, 'N67299', input}, undefined),
        erlang:put({local, ?MODULE, 'N67299', size2}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67299', list}, array:get(Index, erlang:get({This, keyMappingArray}))),
            erlang:put({local, ?MODULE, 'N67299', keyMappings}, (erlang:get({This, '$class'})):get(This, erlang:get({local, ?MODULE, 'N67299', list}))),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            erlang:put({local, ?MODULE, 'N67299', actionString}, (fun(Target_N68190) -> (erlang:get({Target_N68190, '$class'})):toString(Target_N68190) end)((fun(Target_N68197) -> (erlang:get({Target_N68197, '$class'})):append(Target_N68197, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):append(Target_N68204, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):append(Target_N68211, erlang:get({erlang:get({This, commonSeps}), 'COLON'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, array:get(Index, InputInfo))))))),
            erlang:put({UpdateMyFontProperties, actionStringArray}, array:set(Index, erlang:get({local, ?MODULE, 'N67299', actionString}), erlang:get({UpdateMyFontProperties, actionStringArray}))),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            erlang:put({UpdateMyFontProperties, keymappingBeginWidthArray}, array:set(Index, (((erlang:get({Font, '$class'})):stringWidth(Font, (fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):toString(Target_N68471) end)((fun(Target_N68478) -> (erlang:get({Target_N68478, '$class'})):append(Target_N68478, erlang:get({local, ?MODULE, 'N67299', keyMappings})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, array:get(Index, erlang:get({UpdateMyFontProperties, actionStringArray})))))) bsr 1)), erlang:get({UpdateMyFontProperties, keymappingBeginWidthArray}))),
            erlang:put({UpdateMyFontProperties, actionStringDeltaXArray}, array:set(Index, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({local, ?MODULE, 'N67299', actionString})), erlang:get({UpdateMyFontProperties, actionStringDeltaXArray}))),
            erlang:put({local, ?MODULE, 'N67299', size2}, (fun(Target_N68634) -> (erlang:get({Target_N68634, '$class'})):size(Target_N68634) end)(erlang:get({local, ?MODULE, 'N67299', list}))),
            erlang:put({UpdateMyFontProperties, inputDeltaXArray}, array:set(Index, array:new(erlang:get({local, ?MODULE, 'N67299', size2}), {default, 0}), erlang:get({UpdateMyFontProperties, inputDeltaXArray}))),
            erlang:put({UpdateMyFontProperties, sepArray}, array:set(Index, array:new(erlang:get({local, ?MODULE, 'N67299', size2}), {default, undefined}), erlang:get({UpdateMyFontProperties, sepArray}))),
            erlang:put({UpdateMyFontProperties, sepWidthArray}, array:set(Index, array:new(erlang:get({local, ?MODULE, 'N67299', size2}), {default, 0}), erlang:get({UpdateMyFontProperties, sepWidthArray}))),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N67299', input}, array:get(Index2, erlang:get({erlang:get({local, ?MODULE, 'N67299', list}), objectArray}))),
                erlang:put({UpdateMyFontProperties, inputDeltaXArray}, array:set(Index, array:set(Index2, (erlang:get({Font, '$class'})):stringWidth(Font, (fun(Target_N68965) -> (erlang:get({Target_N68965, '$class'})):getName(Target_N68965) end)(erlang:get({local, ?MODULE, 'N67299', input}))), array:get(Index, erlang:get({UpdateMyFontProperties, inputDeltaXArray}))), erlang:get({UpdateMyFontProperties, inputDeltaXArray}))),
                erlang:put({UpdateMyFontProperties, sepArray}, array:set(Index, array:set(Index2, erlang:get({This, 'EMPTY_STRING'}), array:get(Index, erlang:get({UpdateMyFontProperties, sepArray}))), erlang:get({UpdateMyFontProperties, sepArray}))),
                case ((Index2 + 1) < (fun(Target_N69066) -> (erlang:get({Target_N69066, '$class'})):size(Target_N69066) end)(erlang:get({local, ?MODULE, 'N67299', list}))) of
                    true ->
                    case ((fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):size(Target_N69095) end)(erlang:get({local, ?MODULE, 'N67299', list})) =:= 2) of
                        true ->
                        erlang:put({UpdateMyFontProperties, sepArray}, array:set(Index, array:set(Index2, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'AND')), array:get(Index, erlang:get({UpdateMyFontProperties, sepArray}))), erlang:get({UpdateMyFontProperties, sepArray})));
                        false ->
                        case ((Index2 + 2) =:= (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):size(Target_N69145) end)(erlang:get({local, ?MODULE, 'N67299', list}))) of
                            true ->
                            erlang:put({UpdateMyFontProperties, sepArray}, array:set(Index, array:set(Index2, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'MORE_THAN_TWO_IN_LIST_AND')), array:get(Index, erlang:get({UpdateMyFontProperties, sepArray}))), erlang:get({UpdateMyFontProperties, sepArray})));
                            false ->
                            erlang:put({UpdateMyFontProperties, sepArray}, array:set(Index, array:set(Index2, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'SEP')), array:get(Index, erlang:get({UpdateMyFontProperties, sepArray}))), erlang:get({UpdateMyFontProperties, sepArray})))
                        end
                    end;
                    false -> ok
                end,
                case (array:get(Index2, array:get(Index, erlang:get({UpdateMyFontProperties, sepArray}))) =/= erlang:get({This, 'EMPTY_STRING'})) of
                    true ->
                    erlang:put({UpdateMyFontProperties, sepWidthArray}, array:set(Index, array:set(Index2, (erlang:get({Font, '$class'})):stringWidth(Font, array:get(Index2, array:get(Index, erlang:get({UpdateMyFontProperties, sepArray})))), array:get(Index, erlang:get({UpdateMyFontProperties, sepWidthArray}))), erlang:get({UpdateMyFontProperties, sepWidthArray})));
                    false -> ok
                end
            end, lists:seq(0, erlang:get({local, ?MODULE, 'N67299', size2}) - 1))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, updateMyFontProperties}, UpdateMyFontProperties),
        'HelpPaintable':updateMeasurement(This, Graphics).

update(This, SelectedGameKey, SelectedInput) ->
        StringMaker = 'StringMaker':new(),
        (fun(Target_N69855) -> (erlang:get({Target_N69855, '$class'})):putF(Target_N69855, (fun(Target_N69875) -> (erlang:get({Target_N69875, '$class'})):toString(Target_N69875) end)((fun(Target_N69882) -> (erlang:get({Target_N69882, '$class'})):append(Target_N69882, (fun(Target_N70005) -> (erlang:get({Target_N70005, '$class'})):toString(Target_N70005, SelectedInput) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69889) -> (erlang:get({Target_N69889, '$class'})):append(Target_N69889, " Input: ") end)((fun(Target_N69896) -> (erlang:get({Target_N69896, '$class'})):append(Target_N69896, (fun(Target_N69963) -> (erlang:get({Target_N69963, '$class'})):toString(Target_N69963, SelectedGameKey) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69903) -> (erlang:get({Target_N69903, '$class'})):append(Target_N69903, "selected GameKey: ") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'}))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        GameKeyMapping = (fun(Target_N70081) -> (erlang:get({Target_N70081, '$class'})):getPersistentInputMappingInstance(Target_N70081) end)('PlatformInputMappingFactory':getInstance()),
        Size = array:size(erlang:get({This, gameInputMappingArray})),
        erlang:put({local, ?MODULE, 'N69798', keyInfo}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N69798', keyMappingArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N69798', actionBasicColor}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N69798', inputBasicColorArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N69798', gameInputMapping}, undefined),
        erlang:put({local, ?MODULE, 'N69798', gameKey}, undefined),
        erlang:put({local, ?MODULE, 'N69798', list}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69798', gameInputMapping}, array:get(Index, erlang:get({This, gameInputMappingArray}))),
            erlang:put({local, ?MODULE, 'N69798', gameKey}, (fun(Target_N70586) -> (erlang:get({Target_N70586, '$class'})):getGameKey(Target_N70586) end)(erlang:get({local, ?MODULE, 'N69798', gameInputMapping}))),
            erlang:put({local, ?MODULE, 'N69798', list}, (fun(Target_N70619) -> (erlang:get({Target_N70619, '$class'})):getMappedInput(Target_N70619, erlang:get({local, ?MODULE, 'N69798', gameKey})) end)((erlang:get({GameKeyMapping, '$class'})):getInputMapping(GameKeyMapping))),
            Size2 = (fun(Target_N70667) -> (erlang:get({Target_N70667, '$class'})):size(Target_N70667) end)(erlang:get({local, ?MODULE, 'N69798', list})),
            erlang:put({local, ?MODULE, 'N69798', inputBasicColorArray}, array:set(Index, array:new(Size2, {default, undefined}), erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray}))),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N69798', inputBasicColorArray}, array:set(Index, array:set(Index2, erlang:get({This, basicColor}), array:get(Index, erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray}))), erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray})))
            end, lists:seq(0, Size2 - 1)),
            case (erlang:get({local, ?MODULE, 'N69798', gameKey}) =:= SelectedGameKey) of
                true ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (fun(Target_N70999) -> (erlang:get({Target_N70999, '$class'})):putF(Target_N70999, (fun(Target_N71019) -> (erlang:get({Target_N71019, '$class'})):toString(Target_N71019) end)((fun(Target_N71026) -> (erlang:get({Target_N71026, '$class'})):append(Target_N71026, (fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):toString(Target_N71058, SelectedGameKey) end)(erlang:get({This, stringUtil}))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "Found: selected GameKey: "))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N69798', actionBasicColor}, array:set(Index, erlang:get({This, selectedBasicColor}), erlang:get({local, ?MODULE, 'N69798', actionBasicColor}))),
                IndexOfSelectedInput = (fun(Target_N71167) -> (erlang:get({Target_N71167, '$class'})):indexOf(Target_N71167, SelectedInput) end)(erlang:get({local, ?MODULE, 'N69798', list})),
                case (IndexOfSelectedInput >= 0) of
                    true ->
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (fun(Target_N71277) -> (erlang:get({Target_N71277, '$class'})):putF(Target_N71277, (fun(Target_N71297) -> (erlang:get({Target_N71297, '$class'})):toString(Target_N71297) end)((fun(Target_N71304) -> (erlang:get({Target_N71304, '$class'})):append(Target_N71304, (fun(Target_N71336) -> (erlang:get({Target_N71336, '$class'})):toString(Target_N71336, SelectedInput) end)(erlang:get({This, stringUtil}))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "Found: selected Input: "))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N69798', inputBasicColorArray}, array:set(Index, array:set(IndexOfSelectedInput, erlang:get({This, selectedBasicColor}), array:get(Index, erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray}))), erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray})));
                    false -> ok
                end;
                false ->
                erlang:put({local, ?MODULE, 'N69798', actionBasicColor}, array:set(Index, erlang:get({This, basicColor}), erlang:get({local, ?MODULE, 'N69798', actionBasicColor})))
            end,
            erlang:put({local, ?MODULE, 'N69798', keyInfo}, array:set(Index, (fun(Target_N71479) -> (erlang:get({Target_N71479, '$class'})):getName(Target_N71479) end)(erlang:get({local, ?MODULE, 'N69798', gameInputMapping})), erlang:get({local, ?MODULE, 'N69798', keyInfo}))),
            erlang:put({local, ?MODULE, 'N69798', keyMappingArray}, array:set(Index, erlang:get({local, ?MODULE, 'N69798', list}), erlang:get({local, ?MODULE, 'N69798', keyMappingArray})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, keyMappingArray}, erlang:get({local, ?MODULE, 'N69798', keyMappingArray})),
        erlang:put({This, actionBasicColor}, erlang:get({local, ?MODULE, 'N69798', actionBasicColor})),
        erlang:put({This, inputBasicColorArray}, erlang:get({local, ?MODULE, 'N69798', inputBasicColorArray})),
        'HelpPaintable':setInputInfoP(This, erlang:get({local, ?MODULE, 'N69798', keyInfo})),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

get(This, KeyList) ->
        StringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71813', key}, undefined),
        Size = (erlang:get({KeyList, '$class'})):size(KeyList),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N71813', key}, array:get(Index, erlang:get({KeyList, objectArray}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72025) -> (erlang:get({Target_N72025, '$class'})):getName(Target_N72025) end)(erlang:get({local, ?MODULE, 'N71813', key}))),
            case ((Index + 1) < (erlang:get({KeyList, '$class'})):size(KeyList)) of
                true ->
                case ((erlang:get({KeyList, '$class'})):size(KeyList) =:= 2) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'AND')));
                    false ->
                    case ((Index + 2) =:= (erlang:get({KeyList, '$class'})):size(KeyList)) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'MORE_THAN_TWO_IN_LIST_AND')));
                        false ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('InputMappingHelpPaintable', 'SEP')))
                    end
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

paint(This, Graphics) ->
        (fun(Target_N72452) -> (erlang:get({Target_N72452, '$class'})):process(Target_N72452, Graphics) end)(erlang:get({This, myFontProcessor})),
        HalfWidth = (fun(Target_N72501) -> (erlang:get({Target_N72501, '$class'})):getLastHalfWidth(Target_N72501) end)(erlang:get({This, displayInfo})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N72556) -> (erlang:get({Target_N72556, '$class'})):intValue(Target_N72556) end)(erlang:get({This, basicColor}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, title}), (HalfWidth - erlang:get({This, titleBeginWidth})), erlang:get({erlang:get({This, updateMyFontProperties}), charHeight}), erlang:get({This, anchor})),
        InputInfo = erlang:get({This, inputInfo}),
        Size = array:size(InputInfo),
        erlang:put({local, ?MODULE, 'N72441', y}, 0),
        erlang:put({local, ?MODULE, 'N72441', deltaX}, 0),
        erlang:put({local, ?MODULE, 'N72441', size2}, 0),
        erlang:put({local, ?MODULE, 'N72441', actionString}, undefined),
        erlang:put({local, ?MODULE, 'N72441', input}, undefined),
        erlang:put({local, ?MODULE, 'N72441', list}, undefined),
        erlang:put({local, ?MODULE, 'N72441', sep}, undefined),
        erlang:put({local, ?MODULE, 'N72441', beginWidth}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N72441', y}, (((Index + 3)) * erlang:get({erlang:get({This, updateMyFontProperties}), charHeight}))),
            erlang:put({local, ?MODULE, 'N72441', deltaX}, 0),
            erlang:put({local, ?MODULE, 'N72441', list}, array:get(Index, erlang:get({This, keyMappingArray}))),
            erlang:put({local, ?MODULE, 'N72441', size2}, (fun(Target_N73128) -> (erlang:get({Target_N73128, '$class'})):size(Target_N73128) end)(erlang:get({local, ?MODULE, 'N72441', list}))),
            erlang:put({local, ?MODULE, 'N72441', beginWidth}, array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), keymappingBeginWidthArray}))),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N73214) -> (erlang:get({Target_N73214, '$class'})):intValue(Target_N73214) end)(array:get(Index, erlang:get({This, actionBasicColor})))),
            erlang:put({local, ?MODULE, 'N72441', actionString}, array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), actionStringArray}))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({local, ?MODULE, 'N72441', actionString}), ((HalfWidth - erlang:get({local, ?MODULE, 'N72441', beginWidth})) + erlang:get({local, ?MODULE, 'N72441', deltaX})), erlang:get({local, ?MODULE, 'N72441', y}), erlang:get({This, anchor})),
            erlang:put({local, ?MODULE, 'N72441', deltaX}, (erlang:get({local, ?MODULE, 'N72441', deltaX}) + array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), actionStringDeltaXArray})))),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N72441', input}, array:get(Index2, erlang:get({erlang:get({local, ?MODULE, 'N72441', list}), objectArray}))),
                (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N73521) -> (erlang:get({Target_N73521, '$class'})):intValue(Target_N73521) end)(array:get(Index2, array:get(Index, erlang:get({This, inputBasicColorArray}))))),
                (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N73587) -> (erlang:get({Target_N73587, '$class'})):getName(Target_N73587) end)(erlang:get({local, ?MODULE, 'N72441', input})), ((HalfWidth - erlang:get({local, ?MODULE, 'N72441', beginWidth})) + erlang:get({local, ?MODULE, 'N72441', deltaX})), erlang:get({local, ?MODULE, 'N72441', y}), erlang:get({This, anchor})),
                erlang:put({local, ?MODULE, 'N72441', deltaX}, (erlang:get({local, ?MODULE, 'N72441', deltaX}) + array:get(Index2, array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), inputDeltaXArray}))))),
                erlang:put({local, ?MODULE, 'N72441', sep}, array:get(Index2, array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), sepArray})))),
                (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N73799) -> (erlang:get({Target_N73799, '$class'})):intValue(Target_N73799) end)(erlang:get({This, basicColor}))),
                (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({local, ?MODULE, 'N72441', sep}), ((HalfWidth - erlang:get({local, ?MODULE, 'N72441', beginWidth})) + erlang:get({local, ?MODULE, 'N72441', deltaX})), erlang:get({local, ?MODULE, 'N72441', y}), erlang:get({This, anchor})),
                erlang:put({local, ?MODULE, 'N72441', deltaX}, (erlang:get({local, ?MODULE, 'N72441', deltaX}) + array:get(Index2, array:get(Index, erlang:get({erlang:get({This, updateMyFontProperties}), sepWidthArray})))))
            end, lists:seq(0, erlang:get({local, ?MODULE, 'N72441', size2}) - 1))
        end, lists:seq(0, Size - 1)).

