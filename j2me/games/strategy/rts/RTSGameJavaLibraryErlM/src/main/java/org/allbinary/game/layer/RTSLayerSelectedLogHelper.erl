% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.math.NamedAngle
% import org.allbinary.math.PositionStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.util.BasicArrayList

-module('RTSLayerSelectedLogHelper').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSLayerLogHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSLayerLogHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'RTSLayerSelectedLogHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, positionStrings}, 'PositionStrings':getInstance()),
    erlang:put({This, 'TRACKTO_TURNTO'}, "trackTo:turnTo"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RTSLayerLogHelper':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('RTSLayerSelectedLogHelper', instanceC)).

setClosestGeographicMapCellHistory(This, AssociatedAdvancedRTSGameLayer, PathsList) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'START'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({PathsList, '$class'})):size(PathsList)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " -> "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):toString(Target_N66487, PathsList) end)('StringUtil':getInstance())),
        (fun(Target_N66528) -> (erlang:get({Target_N66528, '$class'})):putF(Target_N66528, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: setClosestGeographicMapCellHistory") end)(erlang:get({This, logUtil})).

trackTo(This, AssociatedAdvancedRTSGameLayer, NextUnvisitedPathGeographicMapCellPosition, Dx, Dy, Reason) when is_integer(Dx), is_integer(Dy), (is_list(Reason) orelse Reason =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):toString(Target_N66808, NextUnvisitedPathGeographicMapCellPosition) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DX_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dx),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DY_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dy),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Reason),
        (fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):putF(Target_N67110, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: trackTo") end)(erlang:get({This, logUtil}));
trackTo(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSLayerLogHelper':trackTo(This, Argument1, Argument2, Argument3, Argument4, Argument5).

turnTo(This, AssociatedAdvancedRTSGameLayer, Dx, Dy, AngleInfo, Angle, MovementAngle, Evading, TargetAngle) when is_integer(Dx), is_integer(Dy), is_integer(Angle), is_boolean(Evading), is_integer(TargetAngle) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " steering - "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DX_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dx),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DY_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dy),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " angle: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Angle),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " movementAngle: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({MovementAngle, name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'FORWARD_SLASH'})),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, trunc((erlang:get({MovementAngle, '$class'})):getValue(MovementAngle))),
        case (AngleInfo =/= undefined) of
            true ->
            AngleIncrement = (fun(Target_N67858) -> (erlang:get({Target_N67858, '$class'})):getAngleIncrement(Target_N67858) end)((erlang:get({AngleInfo, '$class'})):getAngleIncrementInfo(AngleInfo)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " angleIncrement: "),
            (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, AngleIncrement);
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Evading: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, Evading),
        (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):putF(Target_N68016, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil}));
turnTo(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'RTSLayerLogHelper':turnTo(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

doneMoving(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68276) -> (erlang:get({Target_N68276, '$class'})):putF(Target_N68276, (fun(Target_N68296) -> (erlang:get({Target_N68296, '$class'})):toString(Target_N68296) end)((fun(Target_N68303) -> (erlang:get({Target_N68303, '$class'})):append(Target_N68303, " steering - done moving 0,0") end)((fun(Target_N68310) -> (erlang:get({Target_N68310, '$class'})):append(Target_N68310, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

closeEnough(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68441) -> (erlang:get({Target_N68441, '$class'})):putF(Target_N68441, (fun(Target_N68461) -> (erlang:get({Target_N68461, '$class'})):toString(Target_N68461) end)((fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):append(Target_N68468, " steering - close enough") end)((fun(Target_N68475) -> (erlang:get({Target_N68475, '$class'})):append(Target_N68475, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

movingLeft(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68606) -> (erlang:get({Target_N68606, '$class'})):putF(Target_N68606, (fun(Target_N68626) -> (erlang:get({Target_N68626, '$class'})):toString(Target_N68626) end)((fun(Target_N68633) -> (erlang:get({Target_N68633, '$class'})):append(Target_N68633, " steering - allow movingLeft") end)((fun(Target_N68640) -> (erlang:get({Target_N68640, '$class'})):append(Target_N68640, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

movingRight(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68771) -> (erlang:get({Target_N68771, '$class'})):putF(Target_N68771, (fun(Target_N68791) -> (erlang:get({Target_N68791, '$class'})):toString(Target_N68791) end)((fun(Target_N68798) -> (erlang:get({Target_N68798, '$class'})):append(Target_N68798, " steering - allow movingRight") end)((fun(Target_N68805) -> (erlang:get({Target_N68805, '$class'})):append(Target_N68805, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

movingUp(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68936) -> (erlang:get({Target_N68936, '$class'})):putF(Target_N68936, (fun(Target_N68956) -> (erlang:get({Target_N68956, '$class'})):toString(Target_N68956) end)((fun(Target_N68963) -> (erlang:get({Target_N68963, '$class'})):append(Target_N68963, " steering - allow movingUp") end)((fun(Target_N68970) -> (erlang:get({Target_N68970, '$class'})):append(Target_N68970, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

movingDown(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69101) -> (erlang:get({Target_N69101, '$class'})):putF(Target_N69101, (fun(Target_N69121) -> (erlang:get({Target_N69121, '$class'})):toString(Target_N69121) end)((fun(Target_N69128) -> (erlang:get({Target_N69128, '$class'})):append(Target_N69128, " steering - allow movingDown") end)((fun(Target_N69135) -> (erlang:get({Target_N69135, '$class'})):append(Target_N69135, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

currentMoveEnded(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69266) -> (erlang:get({Target_N69266, '$class'})):putF(Target_N69266, (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):toString(Target_N69286) end)((fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):append(Target_N69293, " steering - correct angle, but movement not needed for current deltas so reseting movement angle") end)((fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):append(Target_N69300, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

evade(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69431) -> (erlang:get({Target_N69431, '$class'})):putF(Target_N69431, (fun(Target_N69451) -> (erlang:get({Target_N69451, '$class'})):toString(Target_N69451) end)((fun(Target_N69458) -> (erlang:get({Target_N69458, '$class'})):append(Target_N69458, " steering - evade") end)((fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):append(Target_N69465, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

rotateLeft(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69596) -> (erlang:get({Target_N69596, '$class'})):putF(Target_N69596, (fun(Target_N69616) -> (erlang:get({Target_N69616, '$class'})):toString(Target_N69616) end)((fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):append(Target_N69623, " steering - rotating left") end)((fun(Target_N69630) -> (erlang:get({Target_N69630, '$class'})):append(Target_N69630, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

rotateRight(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69761) -> (erlang:get({Target_N69761, '$class'})):putF(Target_N69761, (fun(Target_N69781) -> (erlang:get({Target_N69781, '$class'})):toString(Target_N69781) end)((fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):append(Target_N69788, " steering - rotating right") end)((fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):append(Target_N69795, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

handle(This, AssociatedAdvancedRTSGameLayer, MovementAngle) ->
        (fun(Target_N69926) -> (erlang:get({Target_N69926, '$class'})):putF(Target_N69926, (fun(Target_N69946) -> (erlang:get({Target_N69946, '$class'})):toString(Target_N69946) end)((fun(Target_N69953) -> (erlang:get({Target_N69953, '$class'})):appendshort(Target_N69953, trunc((erlang:get({MovementAngle, '$class'})):getValue(MovementAngle))) end)((fun(Target_N69960) -> (erlang:get({Target_N69960, '$class'})):append(Target_N69960, erlang:get({erlang:get({This, commonSeps}), 'FORWARD_SLASH'})) end)((fun(Target_N69967) -> (erlang:get({Target_N69967, '$class'})):append(Target_N69967, erlang:get({MovementAngle, name})) end)((fun(Target_N69974) -> (erlang:get({Target_N69974, '$class'})):append(Target_N69974, " steering - movementAngle: ") end)((fun(Target_N69981) -> (erlang:get({Target_N69981, '$class'})):append(Target_N69981, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new())))))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

noRotation(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N70199) -> (erlang:get({Target_N70199, '$class'})):putF(Target_N70199, (fun(Target_N70219) -> (erlang:get({Target_N70219, '$class'})):toString(Target_N70219) end)((fun(Target_N70226) -> (erlang:get({Target_N70226, '$class'})):append(Target_N70226, " steering - Do not rotate") end)((fun(Target_N70233) -> (erlang:get({Target_N70233, '$class'})):append(Target_N70233, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACKTO_TURNTO'})) end)(erlang:get({This, logUtil})).

notOnPath(This, AssociatedAdvancedRTSGameLayer, GeographicMapCellHistory, CurrentGeographicMapCellPosition, PathList) ->
        StringUtil = 'StringUtil':getInstance(),
        (fun(Target_N70414) -> (erlang:get({Target_N70414, '$class'})):putF(Target_N70414, (fun(Target_N70434) -> (erlang:get({Target_N70434, '$class'})):toString(Target_N70434) end)((fun(Target_N70441) -> (erlang:get({Target_N70441, '$class'})):append(Target_N70441, (erlang:get({StringUtil, '$class'})):toString(StringUtil, PathList)) end)((fun(Target_N70448) -> (erlang:get({Target_N70448, '$class'})):append(Target_N70448, " - trying to move but not on path: ") end)((fun(Target_N70455) -> (erlang:get({Target_N70455, '$class'})):append(Target_N70455, (erlang:get({StringUtil, '$class'})):toString(StringUtil, CurrentGeographicMapCellPosition)) end)((fun(Target_N70462) -> (erlang:get({Target_N70462, '$class'})):append(Target_N70462, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):appendint(Target_N70469, trunc((erlang:get({GeographicMapCellHistory, '$class'})):getTotalVisited(GeographicMapCellHistory))) end)((fun(Target_N70476) -> (erlang:get({Target_N70476, '$class'})):append(Target_N70476, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N70483) -> (erlang:get({Target_N70483, '$class'})):append(Target_N70483, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new())))))))), This, "turnTo") end)(erlang:get({This, logUtil})).

