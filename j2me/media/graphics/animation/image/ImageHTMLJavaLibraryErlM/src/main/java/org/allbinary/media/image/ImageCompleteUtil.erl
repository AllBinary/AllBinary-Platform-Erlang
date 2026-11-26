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
% import javax.microedition.lcdui.Image
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.HashtableUtil
% import org.microemu.device.playn.PlaynImage

-module('ImageCompleteUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCompleteUtil':new()),
    ok.

init_fields(This) ->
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageCompleteUtil', instance)).

% throws Exception
waitForImage(This, Image, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N65981) -> (erlang:get({Target_N65981, '$class'})):setStartTime(Target_N65981) end)(erlang:get({This, timeDelayHelper})),
        (erlang:get({This, '$class'})):waitForATime(This, Image, Name, erlang:get({This, timeDelayHelper})).

% throws Exception
isReady(This, Image, Name, TimeDelayHelper) when (is_list(Name) orelse Name =:= undefined) ->
        try
        PlaynImage = Image,
        case ((not (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):isReady(Target_N66177) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage))) andalso (((fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):width(Target_N66210) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage)) + (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):height(Target_N66234) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage))) =:= 0)) of
            true ->
            case (erlang:get({TimeDelayHelper, '$class'})):isTime(TimeDelayHelper) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", Name])});
                false -> ok
            end,
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
waitForATime(This, Image, Name, TimeDelayHelper) when (is_list(Name) orelse Name =:= undefined) ->
        PlaynImage = Image,
        (fun Loop() -> case ((not (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):isReady(Target_N66583) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage))) andalso (((fun(Target_N66616) -> (erlang:get({Target_N66616, '$class'})):width(Target_N66616) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage)) + (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):height(Target_N66640) end)((erlang:get({PlaynImage, '$class'})):getImage(PlaynImage))) =:= 0)) of true ->
            case (erlang:get({TimeDelayHelper, '$class'})):isTime(TimeDelayHelper) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", Name])});
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
waitForAll(This) ->
        (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):setStartTime(Target_N66765) end)(erlang:get({This, allTimeDelayHelper})),
        Hashtable = (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):getHashtable(Target_N66796) end)('GameFeatureImageCacheFactory':getInstance()),
        ObjectArray = (fun(Target_N66847) -> (erlang:get({Target_N66847, '$class'})):getKeysAsArray(Target_N66847, Hashtable) end)('HashtableUtil':getInstance()),
        Size = array:size(ObjectArray),
        'PreLogUtil':put(allbinary_java:string_concat(["Total: ", Size]), This, "waitForAll"),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):waitForATime(This, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, ObjectArray)), array:get(Index, ObjectArray), erlang:get({This, allTimeDelayHelper}))
        end, lists:seq(0, Size - 1)).

