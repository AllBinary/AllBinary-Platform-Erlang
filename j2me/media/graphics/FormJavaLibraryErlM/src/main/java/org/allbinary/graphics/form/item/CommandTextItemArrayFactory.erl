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
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.MidpImageItem
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.form.ScreenInfo
% import org.allbinary.logic.VectorUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CommandTextItemArrayFactory').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, visitorInterface, undefined),
    ok.


new(VisitorInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, VisitorInterface),
    This.

'$init'(This, VisitorInterface) ->
    init_fields(This),
        erlang:put({This, visitorInterface}, VisitorInterface).

getInstance(This, Vector, BackgroundBasicColor, ForegroundBasicColor) ->
        VectorUtil = 'VectorUtil':getInstance(),
        Size = (erlang:get({VectorUtil, '$class'})):getSize(VectorUtil, Vector),
        (fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):clear(Target_N66148) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N66030', textItem}, undefined),
        erlang:put({local, ?MODULE, 'N66030', priorityLimit}, 7),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        IsLargeEnoughDisplayForBigMenu = ((((erlang:get({DisplayInfo, '$class'})):isPortrait(DisplayInfo) andalso ((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) >= erlang:get({'ScreenInfo':getInstance(), 'MEDIUM_WIDTH'})))) orelse (((not (erlang:get({DisplayInfo, '$class'})):isPortrait(DisplayInfo)) andalso ((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) >= erlang:get({'ScreenInfo':getInstance(), 'MEDIUM_WIDTH'}))))),
        case ((not IsLargeEnoughDisplayForBigMenu) andalso (Size > 3)) of
            true ->
            erlang:put({local, ?MODULE, 'N66030', priorityLimit}, 3);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66030', command}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66030', command}, (erlang:get({VectorUtil, '$class'})):elementAt(VectorUtil, Vector, Index)),
            case ((fun(Target_N66625) -> (erlang:get({Target_N66625, '$class'})):getPriority(Target_N66625) end)(erlang:get({local, ?MODULE, 'N66030', command})) < erlang:get({local, ?MODULE, 'N66030', priorityLimit})) of
                true ->
                ABoolean = (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):visit(Target_N66669, erlang:get({local, ?MODULE, 'N66030', command})) end)(erlang:get({This, visitorInterface})),
                case (erlang:get({ABoolean, '$class'})):booleanValue(ABoolean) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66030', textItem}, 'CommandTextItem':new(erlang:get({local, ?MODULE, 'N66030', command}), erlang:get(allbinary_java:static_key('MidpImageItem', 'LAYOUT_DEFAULT')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), BackgroundBasicColor, ForegroundBasicColor)),
                    (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):add(Target_N66852, erlang:get({local, ?MODULE, 'N66030', textItem})) end)(erlang:get({This, list}));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:put({local, ?MODULE, 'N66030', textItemArray}, array:new((fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):size(Target_N66993) end)(erlang:get({This, list})), {default, undefined})),
        Size2 = array:size(erlang:get({local, ?MODULE, 'N66030', textItemArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66030', textItemArray}, array:set(Index, array:get(Index, erlang:get({erlang:get({This, list}), objectArray})), erlang:get({local, ?MODULE, 'N66030', textItemArray})))
        end, lists:seq(0, Size2 - 1)),
        erlang:get({local, ?MODULE, 'N66030', textItemArray}).

