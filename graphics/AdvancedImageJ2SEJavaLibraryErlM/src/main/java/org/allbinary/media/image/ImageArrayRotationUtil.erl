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
% package org.allbinary.media.image
% import java.awt.image.BufferedImage
% import java.io.IOException
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ImageArrayRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageArrayRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'TOTAL_ANGLE'}, "totalAngle: "),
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
        erlang:get(allbinary_java:static_key('ImageArrayRotationUtil', instance)).

% throws IOException
process(This, ImageProcessorInput, Input, Visitor) when (is_list(Input) orelse Input =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65938', totalAngle}, undefined),
        case (Input =:= erlang:get({erlang:get({This, commonStrings}), 'UP'})) of
            true ->
            erlang:put({local, ?MODULE, 'N65938', totalAngle}, allbinary_java:to_string((-90)));
            false ->
            case (Input =:= erlang:get({erlang:get({This, commonStrings}), 'DOWN'})) of
            true ->
            erlang:put({local, ?MODULE, 'N65938', totalAngle}, allbinary_java:to_string(90));
            false ->
            erlang:put({local, ?MODULE, 'N65938', totalAngle}, allbinary_java:to_string(Input))
        end
        end,
        erlang:put({local, ?MODULE, 'N65938', generatedBufferedImage}, undefined),
        BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
        lists:foreach(fun(Index) ->
            (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):putF(Target_N66288, allbinary_java:string_concat([erlang:get({This, 'TOTAL_ANGLE'}), erlang:get({local, ?MODULE, 'N65938', totalAngle})]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N65938', generatedBufferedImage}, (fun(Target_N66372) -> (erlang:get({Target_N66372, '$class'})):getRotatedImage(Target_N66372, array:get(Index, BufferedImageArray), (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):intValue(Target_N66417) end)(erlang:get({local, ?MODULE, 'N65938', totalAngle}))) end)('ImageJ2SERotationUtil':getInstance())),
            (erlang:get({Visitor, '$class'})):visit(Visitor, erlang:get({local, ?MODULE, 'N65938', generatedBufferedImage}), Input, Index)
        end, lists:seq(0, array:size(BufferedImageArray) - 1)).

