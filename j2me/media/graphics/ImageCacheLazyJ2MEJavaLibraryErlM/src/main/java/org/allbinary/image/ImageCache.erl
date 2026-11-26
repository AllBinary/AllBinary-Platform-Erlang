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
% package org.allbinary.image
% import java.io.InputStream
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.NullImage
% import org.allbinary.J2MEUtil
% import org.allbinary.TsUtil
% import org.allbinary.animation.image.LazyImageRotationAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.canvas.Processor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.system.Memory
% import org.allbinary.thread.BaseImageLoadingProcessor
% import org.allbinary.thread.ConcurrentImageLoadingProcessor
% import org.allbinary.thread.SynchObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.ABSystemWrapper

-module('ImageCache').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageCacheBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageCacheBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_IMAGE_CACHE'}, 'ImageCache':new()),
    ok.

init_fields(This) ->
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, concurrentImageLoadingProcessor}, 'ConcurrentImageLoadingProcessor':new(This)),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, resourceUtil}, 'ResourceUtil':getInstance()),
    erlang:put({This, gameGlobalsFactory}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, gdResources}, 'GDResources':getInstance()),
    erlang:put({This, loadNowList}, 'BasicArrayListD':new()),
    erlang:put({This, loadSoonList}, 'BasicArrayListD':new()),
    erlang:put({This, loadList}, 'BasicArrayListD':new()),
    erlang:put({This, loadAfterList}, 'BasicArrayListD':new()),
    erlang:put({This, lock}, 'SynchObject':new()),
    erlang:put({This, firstTime}, true),
    erlang:put({This, totalLoaded}, 0),
    erlang:put({This, progressEnded}, false),
    erlang:put({This, hasAnyLazyAnimationFactories}, false),
    erlang:put({This, processor}, 'FirstProcessor':new()),
    erlang:put({This, endProcessor}, 'Processor':getInstance()),
    erlang:put({This, 'LOAD_IMAGE_FOR_ANIMATION'}, "Load Image Animation"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ImageCacheBase':'$init'(This),
    init_fields(This),
        ok.

firstProcess(This) ->
        LogUtil = 'LogUtil':getInstance(),
        IsHTML = 'J2MEUtil':isHTML(),
        case IsHTML of
            true ->
            erlang:put({This, processor}, 'Processor':getInstance()),
            erlang:put({This, endProcessor}, 'HTMLEndProcessor':new());
            false ->
            erlang:put({This, processor}, 'NotHTMLProcessor':new()),
            erlang:put({This, endProcessor}, 'NotHTMLEndProcessor':new()),
            try
                (erlang:get({This, '$class'})):runTask(This)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'}))
            end
        end.

addListener(This, Renderer) ->
        ok.

% throws Exception
waitForLoadNow(This) ->
        case erlang:get({This, firstTime}) of
            true ->
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AbCanvas = erlang:get({AbToGBUtil, abCanvas}),
            (fun Loop() -> case (((fun(Target_N68533) -> (erlang:get({Target_N68533, '$class'})):isEmpty(Target_N68533) end)(erlang:get({This, loadNowList})) andalso (((not (erlang:get({AbCanvas, '$class'})):isInitialized(AbCanvas)) orelse (((erlang:get({AbCanvas, '$class'})):isInitialized(AbCanvas) andalso erlang:get({This, hasAnyLazyAnimationFactories})))))) andalso (not erlang:get({This, progressEnded}))) of true ->
                timer:sleep(120),
                Loop();
            false -> ok end end)(),
            erlang:put({This, firstTime}, false);
            false -> ok
        end.

% throws Exception
loadImageForAnimation(This) ->
        try
        erlang:put({local, ?MODULE, 'N68734', lazyImageRotationAnimation}, undefined),
        begin % synchronized
            case (fun(Target_N68783) -> (erlang:get({Target_N68783, '$class'})):isEmpty(Target_N68783) end)(erlang:get({This, loadNowList})) of
                true ->
                (fun(Target_N68810) -> (erlang:get({Target_N68810, '$class'})):process(Target_N68810) end)(erlang:get({This, endProcessor})),
                case (fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):isEmpty(Target_N68833) end)(erlang:get({This, loadSoonList})) of
                    true ->
                    case (fun(Target_N68997) -> (erlang:get({Target_N68997, '$class'})):isEmpty(Target_N68997) end)(erlang:get({This, loadAfterList})) of
                        true ->
                        case erlang:get({This, firstTime}) of
                            true ->
                            ok;
                            false ->
                            case erlang:get({erlang:get({This, gameGlobalsFactory}), newCanvas}) of
                            true ->
                            ok;
                            false ->
                            (erlang:get({This, '$class'})):loadNextImage(This)
                        end
                        end,
                        throw({'$return', ok});
                        false ->
                        erlang:put({local, ?MODULE, 'N68734', lazyImageRotationAnimation}, (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):get(Target_N69039, 0) end)(erlang:get({This, loadAfterList}))),
                        case (erlang:get({This, '$class'})):loadImageForLazyAnimation(This, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) of
                            true ->
                            (fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):remove(Target_N69109, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) end)(erlang:get({This, loadAfterList}));
                            false -> ok
                        end
                    end;
                    false ->
                    erlang:put({local, ?MODULE, 'N68734', lazyImageRotationAnimation}, (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):get(Target_N68875, 0) end)(erlang:get({This, loadSoonList}))),
                    case (erlang:get({This, '$class'})):loadImageForLazyAnimation(This, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) of
                        true ->
                        (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):remove(Target_N68945, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) end)(erlang:get({This, loadSoonList}));
                        false -> ok
                    end
                end,
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68734', lazyImageRotationAnimation}, (fun(Target_N69261) -> (erlang:get({Target_N69261, '$class'})):get(Target_N69261, 0) end)(erlang:get({This, loadNowList})))
        end,
        case (erlang:get({This, '$class'})):loadImageForLazyAnimation(This, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) of
            true ->
            begin % synchronized
                (fun(Target_N69353) -> (erlang:get({Target_N69353, '$class'})):remove(Target_N69353, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})) end)(erlang:get({This, loadNowList}))
            end,
            case (erlang:get({erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation}), layoutIndex}) =/= 0) of
                true ->
                List = (erlang:get({This, '$class'})):getAssociated(This, erlang:get({local, ?MODULE, 'N68734', lazyImageRotationAnimation})),
                begin % synchronized
                    Size = (erlang:get({List, '$class'})):size(List),
                    case (Size > 0) of
                        true ->
                        (fun(Target_N69573) -> (erlang:get({Target_N69573, '$class'})):addAllList(Target_N69573, List) end)(erlang:get({This, loadSoonList}));
                        false -> ok
                    end
                end;
                false -> ok
            end,
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            IsHTML = 'J2MEUtil':isHTML(),
            case ((fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):isEmpty(Target_N69739) end)(erlang:get({This, loadNowList})) andalso (((not IsHTML) orelse erlang:get({This, firstTime})))) of
                true ->
                (erlang:get({ProgressCanvas, '$class'})):endFromInitialLazyLoadingComplete(ProgressCanvas);
                false ->
                case ((erlang:get({This, totalLoaded}) rem 10) =:= 0) of
                    true ->
                    (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 1, erlang:get({This, 'LOAD_IMAGE_FOR_ANIMATION'}));
                    false -> ok
                end
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
loadImages(This) ->
        (fun Loop() -> case ((not (fun(Target_N70000) -> (erlang:get({Target_N70000, '$class'})):isEmpty(Target_N70000) end)(erlang:get({This, loadList}))) orelse (not (fun(Target_N70024) -> (erlang:get({Target_N70024, '$class'})):isEmpty(Target_N70024) end)(erlang:get({This, loadNowList})))) of true ->
            (erlang:get({This, '$class'})):loadImageForAnimations(This),
            (erlang:get({This, '$class'})):loadNextImage(This),
            Loop();
        false -> ok end end)().

% throws Exception
loadImageForAnimations(This) ->
        (fun Loop() -> case (not (fun(Target_N70119) -> (erlang:get({Target_N70119, '$class'})):isEmpty(Target_N70119) end)(erlang:get({This, loadNowList}))) of true ->
            (erlang:get({This, '$class'})):loadImageForAnimation(This),
            Loop();
        false -> ok end end)().

% throws Exception
loadRemainingAnimations(This) ->
        (fun Loop() -> case ((not (fun(Target_N70440) -> (erlang:get({Target_N70440, '$class'})):isEmpty(Target_N70440) end)(erlang:get({This, loadAfterList}))) orelse (not (fun(Target_N70464) -> (erlang:get({Target_N70464, '$class'})):isEmpty(Target_N70464) end)(erlang:get({This, loadNowList})))) of true ->
            (fun Loop() -> case (not (fun(Target_N70217) -> (erlang:get({Target_N70217, '$class'})):isEmpty(Target_N70217) end)(erlang:get({This, loadNowList}))) of true ->
                (erlang:get({This, '$class'})):loadImageForAnimation(This),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N70168', lazyImageRotationAnimation}, undefined),
            begin % synchronized
                case (not (fun(Target_N70283) -> (erlang:get({Target_N70283, '$class'})):isEmpty(Target_N70283) end)(erlang:get({This, loadAfterList}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N70168', lazyImageRotationAnimation}, (fun(Target_N70321) -> (erlang:get({Target_N70321, '$class'})):removeAt(Target_N70321, 0) end)(erlang:get({This, loadAfterList})));
                    false -> ok
                end
            end,
            case (erlang:get({local, ?MODULE, 'N70168', lazyImageRotationAnimation}) =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):loadImageForLazyAnimation(This, erlang:get({local, ?MODULE, 'N70168', lazyImageRotationAnimation}));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
loadImageForLazyAnimation(This, LazyImageRotationAnimation) ->
        try
        Image = (fun(Target_N70544) -> (erlang:get({Target_N70544, '$class'})):getImage(Target_N70544) end)(erlang:get({LazyImageRotationAnimation, animationInterfaceFactoryInterface})),
        case (erlang:get({This, '$class'})):loadImage(This, Image) of
            true ->
            (erlang:get({LazyImageRotationAnimation, '$class'})):setRealAnimation(LazyImageRotationAnimation),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
loadNextImage(This) ->
        try
        erlang:put({local, ?MODULE, 'N70713', image}, undefined),
        begin % synchronized
            case ((fun(Target_N70766) -> (erlang:get({Target_N70766, '$class'})):size(Target_N70766) end)(erlang:get({This, loadList})) =:= 0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N70713', image}, (fun(Target_N70819) -> (erlang:get({Target_N70819, '$class'})):removeAt(Target_N70819, 0) end)(erlang:get({This, loadList})))
        end,
        (erlang:get({This, '$class'})):loadImage(This, erlang:get({local, ?MODULE, 'N70713', image}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
loadImage(This, Image) ->
        try
        case (erlang:get({Image, '$class'})):isReady(Image) of
            true ->
            throw({'$return', true});
            false ->
            case ((erlang:get({Image, '$class'})):getImage(Image) =/= undefined) of
                true ->
                case (erlang:get({Image, '$class'})):setReady(Image) of
                    true ->
                    case (erlang:get({Image, '$class'})):isReady(Image) of
                        true ->
                        erlang:put({This, totalLoaded}, erlang:get({This, totalLoaded}) + 1),
                        throw({'$return', true});
                        false -> ok
                    end;
                    false -> ok
                end;
                false ->
                Key = (erlang:get({Image, '$class'})):getName(Image),
                Image2 = (erlang:get({This, '$class'})):creatImage(This, Key),
                case (erlang:get({Image2, '$class'})):isReady(Image2) of
                    true ->
                    (erlang:get({This, '$class'})):init(This, Image, Image2),
                    throw({'$return', true});
                    false ->
                    (erlang:get({Image, '$class'})):setImage(Image, (erlang:get({Image2, '$class'})):getImage(Image2))
                end
            end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
init(This, Image, Image2) ->
        (erlang:get({Image, '$class'})):init(Image, (erlang:get({Image2, '$class'})):getImage(Image2)).

% throws Exception
creatImage(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        InputStream = (fun(Target_N71563) -> (erlang:get({Target_N71563, '$class'})):getResourceAsStream(Target_N71563, Key) end)(erlang:get({This, resourceUtil})),
        Image = (fun(Target_N71627) -> (erlang:get({Target_N71627, '$class'})):createImageFromInputStream(Target_N71627, InputStream) end)('ImageFactory':getInstance()),
        (erlang:get({Image, '$class'})):setName(Image, Key),
        Image;
creatImage(This, Argument1) ->
    'ImageCacheBase':creatImage(This, Argument1).

% throws Exception
get(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N71781', foundIndex}, (erlang:get({This, '$class'})):getIndexWH(This, Width, Height)),
        erlang:put({local, ?MODULE, 'N71781', image}, (erlang:get({This, '$class'})):getFromAvailable(This, erlang:get({local, ?MODULE, 'N71781', foundIndex}), Width, Height)),
        case (erlang:get({local, ?MODULE, 'N71781', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({This, volume}, (erlang:get({This, volume}) + (Width * Height))),
            case (erlang:get({This, volume}) > 32000) of
                true ->
                (fun(Target_N72016) -> (erlang:get({Target_N72016, '$class'})):gc(Target_N72016) end)(erlang:get({This, tsUtil})),
                erlang:put({This, volume}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71781', image}, (erlang:get({This, '$class'})):createImage(This, Caller, Width, Height)),
            case (erlang:get({This, nextIndex}) > (array:size(erlang:get({This, widths})) - 1)) of
                true ->
                case (erlang:get({local, ?MODULE, 'N71781', foundIndex}) =:= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N71781', foundIndex}, erlang:get({This, nextIndex})),
                    erlang:put({This, widths}, array:set(erlang:get({This, nextIndex}), Width, erlang:get({This, widths}))),
                    erlang:put({This, heights}, array:set(erlang:get({This, nextIndex}), Height, erlang:get({This, heights}))),
                    erlang:put({This, nextIndex}, erlang:get({This, nextIndex}) + 1);
                    false -> ok
                end,
                (fun(Target_N72348) -> (erlang:get({Target_N72348, '$class'})):add(Target_N72348, erlang:get({local, ?MODULE, 'N71781', image})) end)(array:get(erlang:get({local, ?MODULE, 'N71781', foundIndex}), erlang:get({This, listOfList})));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N71781', image});
get(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':get(This, Argument1, Argument2, Argument3).

% throws Exception
getWithKey(This, Key) ->
        erlang:put({local, ?MODULE, 'N72524', image}, (erlang:get({This, '$class'})):getImage(This, Key)),
        case (erlang:get({local, ?MODULE, 'N72524', image}) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            InputStream = undefined,
            try
                erlang:put({local, ?MODULE, 'N72524', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N72737) -> (erlang:get({Target_N72737, '$class'})):put(Target_N72737, "Exception: Trying Again After GC", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N72797) -> (erlang:get({Target_N72797, '$class'})):putF(Target_N72797, (fun(Target_N72817) -> (erlang:get({Target_N72817, '$class'})):toString(Target_N72817) end)((fun(Target_N72824) -> (erlang:get({Target_N72824, '$class'})):append(Target_N72824, (fun(Target_N72860) -> (erlang:get({Target_N72860, '$class'})):toString(Target_N72860, InputStream) end)('StringUtil':getInstance())) end)((fun(Target_N72831) -> (erlang:get({Target_N72831, '$class'})):append(Target_N72831, "InputStream: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N72926) -> (erlang:get({Target_N72926, '$class'})):gc(Target_N72926) end)(erlang:get({This, tsUtil})),
                (fun(Target_N72949) -> (erlang:get({Target_N72949, '$class'})):gc(Target_N72949) end)(erlang:get({This, tsUtil})),
                (fun(Target_N72972) -> (erlang:get({Target_N72972, '$class'})):putF(Target_N72972, 'Memory':getInfo(), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                timer:sleep(100),
                erlang:put({local, ?MODULE, 'N72524', image}, (erlang:get({This, '$class'})):createImageFromInputStream(This, Key, InputStream))
            end,
            (fun(Target_N73132) -> (erlang:get({Target_N73132, '$class'})):put(Target_N73132, Key, erlang:get({local, ?MODULE, 'N72524', image})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N72524', image}).

getIndex(This, Key) ->
        try
        GdResources = 'GDResources':getInstance(),
        ResourceStringArray = erlang:get({GdResources, resourceStringArray}),
        Size = array:size(ResourceStringArray),
        lists:foreach(fun(Index) ->
            case (array:get(Index, ResourceStringArray) =:= Key) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N73557) -> (erlang:get({Target_N73557, '$class'})):putF(Target_N73557, (fun(Target_N73577) -> (erlang:get({Target_N73577, '$class'})):toString(Target_N73577) end)((fun(Target_N73584) -> (erlang:get({Target_N73584, '$class'})):append(Target_N73584, (fun(Target_N73620) -> (erlang:get({Target_N73620, '$class'})):toString(Target_N73620, Key) end)('StringUtil':getInstance())) end)((fun(Target_N73591) -> (erlang:get({Target_N73591, '$class'})):append(Target_N73591, "unable to find key: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageFromInputStream(This, Key, InputStream) ->
        try
        GdLazyResources = 'GDLazyResources':getInstance(),
        ResourceStringArray = erlang:get({GdLazyResources, requiredResourcesBeforeLoadingArray}),
        Size = array:size(ResourceStringArray),
        lists:foreach(fun(Index) ->
            case (Key =:= array:get(Index, ResourceStringArray)) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):creatImage(This, Key)});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):runTask(This),
        erlang:put({local, ?MODULE, 'N73744', index}, (erlang:get({This, '$class'})):getIndex(This, Key)),
        Width = array:get(erlang:get({local, ?MODULE, 'N73744', index}), erlang:get({GdLazyResources, imageResourceWidthArray})),
        Height = array:get(erlang:get({local, ?MODULE, 'N73744', index}), erlang:get({GdLazyResources, imageResourceHeightArray})),
        Image = (erlang:get({This, '$class'})):createImageLater(This, Key, Width, Height),
        begin % synchronized
            (fun(Target_N74338) -> (erlang:get({Target_N74338, '$class'})):add(Target_N74338, Image) end)(erlang:get({This, loadList}))
        end,
        Image
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageLater(This, Key, Width, Height) when (is_list(Key) orelse Key =:= undefined), is_integer(Width), is_integer(Height) ->
        'Image':createImageLater(Key, Width, Height);
createImageLater(This, Argument1, Argument2, Argument3) ->
    'ImageCacheBase':createImageLater(This, Argument1, Argument2, Argument3).

getAssociated(This, LazyImageRotationAnimation) ->
        List = 'BasicArrayListD':new(),
        begin % synchronized
            erlang:put({local, ?MODULE, 'N74649', lazyImageRotationAnimation2}, undefined),
            Size = (fun(Target_N74759) -> (erlang:get({Target_N74759, '$class'})):size(Target_N74759) end)(erlang:get({This, loadAfterList})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N74649', lazyImageRotationAnimation2}, (fun(Target_N74816) -> (erlang:get({Target_N74816, '$class'})):get(Target_N74816, Index) end)(erlang:get({This, loadAfterList}))),
                case (erlang:get({erlang:get({local, ?MODULE, 'N74649', lazyImageRotationAnimation2}), instanceId}) =:= erlang:get({LazyImageRotationAnimation, instanceId})) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, erlang:get({local, ?MODULE, 'N74649', lazyImageRotationAnimation2}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            Size2 = (erlang:get({List, '$class'})):size(List),
            lists:foreach(fun(Index) ->
                (fun(Target_N75059) -> (erlang:get({Target_N75059, '$class'})):remove(Target_N75059, (erlang:get({List, '$class'})):get(List, Index)) end)(erlang:get({This, loadAfterList}))
            end, lists:seq(0, Size2 - 1))
        end,
        List.

add(This, LazyImageRotationAnimation) ->
        begin % synchronized
            (fun(Target_N75269) -> (erlang:get({Target_N75269, '$class'})):add(Target_N75269, LazyImageRotationAnimation) end)(erlang:get({This, loadAfterList}))
        end.

% throws Exception
insertFirst(This, LazyImageRotationAnimation) ->
        case (fun(Target_N75373) -> (erlang:get({Target_N75373, '$class'})):contains(Target_N75373, LazyImageRotationAnimation) end)(erlang:get({This, loadNowList})) of
            true ->
            ok;
            false ->
            begin % synchronized
                (fun(Target_N75419) -> (erlang:get({Target_N75419, '$class'})):add(Target_N75419, LazyImageRotationAnimation) end)(erlang:get({This, loadNowList})),
                (fun(Target_N75453) -> (erlang:get({Target_N75453, '$class'})):remove(Target_N75453, LazyImageRotationAnimation) end)(erlang:get({This, loadAfterList}))
            end
        end,
        (erlang:get({This, '$class'})):runTask(This).

progressEnded(This) ->
        erlang:put({This, progressEnded}, true).

% throws Exception
runTask(This) ->
        (fun(Target_N75642) -> (erlang:get({Target_N75642, '$class'})):process(Target_N75642) end)(erlang:get({This, processor})).

initProgress(This) ->
        case erlang:get({This, firstTime}) of
            true ->
            erlang:put({This, firstTime}, false);
            false -> ok
        end.

isLazy(This) ->
        true.
% Java nested class NotHTMLProcessor: move it to its own module 'NotHTMLProcessor'
% Java nested class NotHTMLEndProcessor: move it to its own module 'NotHTMLEndProcessor'
% Java nested class HTMLEndProcessor: move it to its own module 'HTMLEndProcessor'
% Java nested class FirstProcessor: move it to its own module 'FirstProcessor'

