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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage
% import org.microemu.device.playn.PlaynImmutableImage
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.CanvasImage
% import playn.core.CanvasSurface

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageRotationUtil', instance)).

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
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        try
        Image = (fun(Target_N65861) -> (erlang:get({Target_N65861, '$class'})):getInstance(Target_N65861, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)('ImageCreationUtil':getInstance()),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N65835', originalPlayNImage}, undefined),
            case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
                true ->
                erlang:put({local, ?MODULE, 'N65835', originalHTMLImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N65835', originalPlayNImage}, (fun(Target_N66267) -> (erlang:get({Target_N66267, '$class'})):getImage(Target_N66267) end)(erlang:get({local, ?MODULE, 'N65835', originalHTMLImage})));
                false ->
                erlang:put({local, ?MODULE, 'N65835', originalHTMLImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N65835', originalPlayNImage}, (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):getImage(Target_N66141) end)(erlang:get({local, ?MODULE, 'N65835', originalHTMLImage})))
            end,
            HtmlImage = Image,
            CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
            CanvasSurface = (erlang:get({HtmlImage, '$class'})):getCanvasSurface(HtmlImage, CanvasImage),
            (erlang:get({CanvasSurface, '$class'})):translate(CanvasSurface, allbinary_java:divide((fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):width(Target_N66514) end)(erlang:get({local, ?MODULE, 'N65835', originalPlayNImage})), 2), allbinary_java:divide((fun(Target_N66539) -> (erlang:get({Target_N66539, '$class'})):height(Target_N66539) end)(erlang:get({local, ?MODULE, 'N65835', originalPlayNImage})), 2)),
            (erlang:get({CanvasSurface, '$class'})):rotate(CanvasSurface, float(((RotationInDegrees) * math:pi() / 180))),
            (erlang:get({CanvasSurface, '$class'})):drawImage(CanvasSurface, erlang:get({local, ?MODULE, 'N65835', originalPlayNImage}), allbinary_java:divide((-(fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):width(Target_N66657) end)(erlang:get({local, ?MODULE, 'N65835', originalPlayNImage}))), 2), allbinary_java:divide((-(fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):height(Target_N66687) end)(erlang:get({local, ?MODULE, 'N65835', originalPlayNImage}))), 2)),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

