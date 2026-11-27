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
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper
% import org.microemu.device.playn.PlaynImage
% import playn.core.CoreImage

-module('ImageCompleteUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCompleteUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ISREADY'}, "isReady"),
    erlang:put({This, 'COMPLETE'}, "Image loading complete for: "),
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
        erlang:get(allbinary_java:static_key('ImageCompleteUtil', instance)).

% throws Exception
waitForImage(This, Image, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ok.

% throws Exception
isReady(This, Image, Name, TimeDelayHelper) when (is_list(Name) orelse Name =:= undefined) ->
        try
        PlaynImage = Image,
        PlaynCoreImage = (erlang:get({PlaynImage, '$class'})):getImage(PlaynImage),
        case ((not (erlang:get({PlaynCoreImage, '$class'})):isReady(PlaynCoreImage)) orelse (((erlang:get({PlaynCoreImage, '$class'})):width(PlaynCoreImage) + (erlang:get({PlaynCoreImage, '$class'})):height(PlaynCoreImage)) =< 0)) of
            true ->
            (erlang:get({This, '$class'})):handleTimeout(This, Name),
            throw({'$return', false});
            false -> ok
        end,
        case (not (erlang:get({Image, '$class'})):isReady(Image)) of
            true ->
            (erlang:get({Image, '$class'})):init(Image, (erlang:get({Image, '$class'})):getImage(Image)),
            case (not (erlang:get({Image, '$class'})):isReady(Image)) of
                true ->
                'PreLogUtil':put(allbinary_java:string_concat(["Waiting for Not Ready Image: ", (erlang:get({Image, '$class'})):getName(Image)]), This, erlang:get({This, 'ISREADY'}));
                false -> ok
            end;
            false -> ok
        end,
        CommonStrings = 'CommonStrings':getInstance(),
        'PreLogUtil':put(allbinary_java:string_concat([erlang:get({This, 'COMPLETE'}), (erlang:get({Image, '$class'})):getName(Image)]), This, erlang:get({CommonStrings, 'SUCCESS'})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
handleTimeout(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ok.

% throws Exception
waitForAll(This) ->
        ok.

