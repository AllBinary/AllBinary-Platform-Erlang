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
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.HashtableUtil
% import org.microemu.device.playn.PlaynImage
% import playn.core.CoreImage

-module('ImageWaitCompleteUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageCompleteUtil']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageCompleteUtil', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(18000)),
    erlang:put({This, allTimeDelayHelper}, 'TimeDelayHelper':new(120000)),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ImageCompleteUtil':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
waitForImage(This, Image, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):setStartTimeTNT(Target_N66033) end)(erlang:get({This, timeDelayHelper})),
        (erlang:get({This, '$class'})):waitForATime(This, Image, Name, erlang:get({This, timeDelayHelper}));
waitForImage(This, Argument1, Argument2) ->
    'ImageCompleteUtil':waitForImage(This, Argument1, Argument2).

% throws Exception
handleTimeout(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):isTimeTNT(Target_N66200) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", Name])});
            false -> ok
        end;
handleTimeout(This, Argument1) ->
    'ImageCompleteUtil':handleTimeout(This, Argument1).

% throws Exception
waitForATime(This, Image, Name, TimeDelayHelper) when (is_list(Name) orelse Name =:= undefined) ->
        PlaynImage = Image,
        PlaynCoreImage = (erlang:get({PlaynImage, '$class'})):getImage(PlaynImage),
        (fun Loop() -> case ((not (erlang:get({PlaynCoreImage, '$class'})):isReady(PlaynCoreImage)) orelse (((erlang:get({PlaynCoreImage, '$class'})):width(PlaynCoreImage) + (erlang:get({PlaynCoreImage, '$class'})):height(PlaynCoreImage)) =< 0)) of true ->
            case (erlang:get({TimeDelayHelper, '$class'})):isTimeTNT(TimeDelayHelper) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", Name])});
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case (not (erlang:get({Image, '$class'})):isReady(Image)) of
            true ->
            (erlang:get({Image, '$class'})):init(Image, (erlang:get({Image, '$class'})):getImage(Image));
            false -> ok
        end;
waitForATime(This, Argument1, Argument2, Argument3) ->
    'ImageCompleteUtil':waitForATime(This, Argument1, Argument2, Argument3).

% throws Exception
waitForAll(This) ->
        (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):setStartTimeTNT(Target_N66782) end)(erlang:get({This, allTimeDelayHelper})),
        Hashtable = (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):getHashtableP(Target_N66820) end)('GameFeatureImageCacheFactory':getInstance()),
        ObjectArray = (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):getKeysAsArray(Target_N66897, Hashtable) end)('HashtableUtil':getInstance()),
        Size = array:size(ObjectArray),
        'PreLogUtil':put(allbinary_java:string_concat(["Image Total: ", Size]), This, "waitForAll"),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):waitForATime(This, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, ObjectArray)), array:get(Index, ObjectArray), erlang:get({This, allTimeDelayHelper}))
        end, lists:seq(0, Size - 1)).

