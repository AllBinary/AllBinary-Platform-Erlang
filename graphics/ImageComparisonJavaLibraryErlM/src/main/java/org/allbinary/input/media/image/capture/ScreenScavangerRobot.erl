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
% package org.allbinary.input.media.image.capture
% import java.awt.Dimension
% import java.awt.Rectangle
% import java.awt.Toolkit
% import java.awt.image.BufferedImage
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('ScreenScavangerRobot').
-allbinary_package('org.allbinary.input.media.image.capture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getScreenAsBufferedImages(This) ->
        (fun(Target_N65973) -> (erlang:get({Target_N65973, '$class'})):putF(Target_N65973, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getScreenAsBufferedImages") end)(erlang:get({This, logUtil})),
        DimScreenSize = (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):getScreenSize(Target_N66040) end)('Toolkit':getDefaultToolkit()),
        RectScreenSize = 'Rectangle':new(DimScreenSize),
        RobotHashtable = (fun(Target_N66155) -> (erlang:get({Target_N66155, '$class'})):get(Target_N66155) end)('InputRobotFactory':getInstance()),
        erlang:put({local, ?MODULE, 'N65962', bufferedImageArray}, array:new(1, {default, undefined})),
        Index = 0,
        InputRobotInterface = (erlang:get({RobotHashtable, '$class'})):get(RobotHashtable, "Java Robot"),
        erlang:put({local, ?MODULE, 'N65962', bufferedImageArray}, array:set(Index, (erlang:get({InputRobotInterface, '$class'})):createScreenCapture(InputRobotInterface, RectScreenSize), erlang:get({local, ?MODULE, 'N65962', bufferedImageArray}))),
        (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):putF(Target_N66424, "Finish", This, "getScreenAsBufferedImages") end)(erlang:get({This, logUtil})),
        erlang:get({local, ?MODULE, 'N65962', bufferedImageArray}).

