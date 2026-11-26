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
% package org.allbinary.business.advertisement
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.logic.system.security.licensing.LockedUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('Advertisements').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, bannerList}, 'BasicArrayListD':new()),
    erlang:put({This, pageList}, 'BasicArrayListD':new()),
    erlang:put({This, myRandomFactory}, 'MyRandomFactory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


addPage(This, AdvertisementProcessorInterface) ->
        case (not (fun(Target_N65810) -> (erlang:get({Target_N65810, '$class'})):contains(Target_N65810, AdvertisementProcessorInterface) end)(erlang:get({This, pageList}))) of
            true ->
            (fun(Target_N65849) -> (erlang:get({Target_N65849, '$class'})):add(Target_N65849, AdvertisementProcessorInterface) end)(erlang:get({This, pageList}));
            false -> ok
        end.

startRandomPage(This) ->
        Size = (fun(Target_N65939) -> (erlang:get({Target_N65939, '$class'})):size(Target_N65939) end)(erlang:get({This, pageList})),
        case (Size > 0) of
            true ->
            Random = (fun(Target_N66006) -> (erlang:get({Target_N66006, '$class'})):getAbsoluteNextInt(Target_N66006, Size) end)(erlang:get({This, myRandomFactory})),
            AdvertisementProcessorInterface = array:get(Random, erlang:get({erlang:get({This, pageList}), objectArray})),
            (erlang:get({AdvertisementProcessorInterface, '$class'})):start(AdvertisementProcessorInterface);
            false -> ok
        end.

processRandomPage(This) ->
        case (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):isLocked(Target_N66219) end)('LockedUtil':getInstance()) of
            true ->
            Size = (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):size(Target_N66259) end)(erlang:get({This, pageList})),
            case (Size > 0) of
                true ->
                Random = (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):getAbsoluteNextInt(Target_N66326, Size) end)(erlang:get({This, myRandomFactory})),
                AdvertisementProcessorInterface = array:get(Random, erlang:get({erlang:get({This, pageList}), objectArray})),
                (erlang:get({AdvertisementProcessorInterface, '$class'})):process(AdvertisementProcessorInterface);
                false -> ok
            end;
            false -> ok
        end.

stopAllPage(This) ->
        erlang:put({local, ?MODULE, 'N66481', index}, (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):size(Target_N66621) end)(erlang:get({This, pageList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66481', index}, erlang:get({local, ?MODULE, 'N66481', index}) - 1), erlang:get({local, ?MODULE, 'N66481', index}) end >= 0) of true ->
            AdvertisementProcessorInterface = array:get(erlang:get({local, ?MODULE, 'N66481', index}), erlang:get({erlang:get({This, pageList}), objectArray})),
            (erlang:get({AdvertisementProcessorInterface, '$class'})):stop(AdvertisementProcessorInterface),
            Loop();
        false -> ok end end)().

addBanner(This, AdvertisementProcessorInterface) ->
        case (not (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):contains(Target_N66685, AdvertisementProcessorInterface) end)(erlang:get({This, bannerList}))) of
            true ->
            (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):add(Target_N66724, AdvertisementProcessorInterface) end)(erlang:get({This, bannerList}));
            false -> ok
        end.

startAll(This) ->
        erlang:put({local, ?MODULE, 'N66795', index}, (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):size(Target_N66935) end)(erlang:get({This, bannerList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66795', index}, erlang:get({local, ?MODULE, 'N66795', index}) - 1), erlang:get({local, ?MODULE, 'N66795', index}) end >= 0) of true ->
            AdvertisementProcessorInterface = array:get(erlang:get({local, ?MODULE, 'N66795', index}), erlang:get({erlang:get({This, bannerList}), objectArray})),
            (erlang:get({AdvertisementProcessorInterface, '$class'})):start(AdvertisementProcessorInterface),
            Loop();
        false -> ok end end)().

stopAllBanner(This) ->
        erlang:put({local, ?MODULE, 'N66984', index}, (fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):size(Target_N67124) end)(erlang:get({This, bannerList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66984', index}, erlang:get({local, ?MODULE, 'N66984', index}) - 1), erlang:get({local, ?MODULE, 'N66984', index}) end >= 0) of true ->
            AdvertisementProcessorInterface = array:get(erlang:get({local, ?MODULE, 'N66984', index}), erlang:get({erlang:get({This, bannerList}), objectArray})),
            (erlang:get({AdvertisementProcessorInterface, '$class'})):stop(AdvertisementProcessorInterface),
            Loop();
        false -> ok end end)().

getBanner(This, Index) when is_integer(Index) ->
        AdvertisementProcessorInterface = array:get(Index, erlang:get({erlang:get({This, bannerList}), objectArray})),
        AdvertisementProcessorInterface.

stopAll(This) ->
        (erlang:get({This, '$class'})):stopAllBanner(This),
        (erlang:get({This, '$class'})):stopAllPage(This).

