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
% package org.allbinary.game.part
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.PrimitiveLongUtil
% import org.allbinary.util.ABHashtable

-module('CountedLayerInterfaceFactoryPart').
-allbinary_package('org.allbinary.game.part').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PartInterface
% implements UpdateMyFontInterface
-allbinary_implements(['PartInterface', 'UpdateMyFontInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'}, 'CountedLayerInterfaceFactoryPart':new(0, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')))),
    ok.

init_fields(This) ->
    erlang:put({This, 'updateMyFontProcessor_pCountedLayerInterfaceFactoryPart'}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, 'myFontProcessor_pCountedLayerInterfaceFactoryPart'}, erlang:get({This, 'updateMyFontProcessor_pCountedLayerInterfaceFactoryPart'})),
    erlang:put({This, 'animationInterface_pCountedLayerInterfaceFactoryPart'}, (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):getInstance(Target_N66114, 0) end)('NullAnimationFactory':getFactoryInstance())),
    allbinary_java:init_field(This, 'total_pCountedLayerInterfaceFactoryPart', 0),
    erlang:put({This, 'totalString_pCountedLayerInterfaceFactoryPart'}, erlang:get({'NullUtil':getInstance(), 'NULL_CHAR_ARRAY'})),
    allbinary_java:init_field(This, 'xOffset_pCountedLayerInterfaceFactoryPart', 0),
    erlang:put({This, 'countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart'}, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))),
    allbinary_java:init_field(This, 'primitiveLongUtil_pCountedLayerInterfaceFactoryPart', undefined),
    ok.


new(Total, CountedPickedUpLayerInterfaceFactory) when is_integer(Total) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Total, CountedPickedUpLayerInterfaceFactory),
    This.

'$init'(This, Total, CountedPickedUpLayerInterfaceFactory) when is_integer(Total) ->
    init_fields(This),
        erlang:put({This, 'primitiveLongUtil_pCountedLayerInterfaceFactoryPart'}, 'PrimitiveLongUtil':createPowerOfTen(1000)),
        (erlang:get({This, '$class'})):init(This, Total, CountedPickedUpLayerInterfaceFactory).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (erlang:get({This, '$class'})):setXOffset(This, (begin erlang:erase({'$out_array', 'charsWidth', 3, 1}), erlang:put({'$out_array_taking', 'charsWidth', 3, 1}, true), OutArrayCall_N66575 = (erlang:get({Font, '$class'})):charsWidth(Font, erlang:get({This, 'totalString_pCountedLayerInterfaceFactoryPart'}), 0, (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):getCurrentTotalDigits(Target_N66607) end)(erlang:get({This, 'primitiveLongUtil_pCountedLayerInterfaceFactoryPart'}))), erlang:erase({'$out_array_taking', 'charsWidth', 3, 1}), case erlang:erase({'$out_array', 'charsWidth', 3, 1}) of undefined -> ok; OutArray_N66592 -> erlang:put({This, 'totalString_pCountedLayerInterfaceFactoryPart'}, OutArray_N66592) end, OutArrayCall_N66575 end + (((erlang:get({Font, '$class'})):getSize(Font) bsr 1)))),
        erlang:put({This, 'myFontProcessor_pCountedLayerInterfaceFactoryPart'}, 'MyFontProcessor':getInstance()).

init(This, Total, CountedPickedUpLayerInterfaceFactory) when is_integer(Total) ->
        (erlang:get({This, '$class'})):setCountedPickedUpLayerInterfaceFactory(This, CountedPickedUpLayerInterfaceFactory),
        erlang:put({This, 'total_pCountedLayerInterfaceFactoryPart'}, Total).

% throws Exception
getInstance(This, Hashtable, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        try
        case (erlang:get({This, 'total_pCountedLayerInterfaceFactoryPart'}) > 0) of
            true ->
            (erlang:get({This, '$class'})):setTotal(This, (erlang:get({This, 'total_pCountedLayerInterfaceFactoryPart'}) - 1)),
            throw({'$return', (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):getNextInstance(Target_N66985, Hashtable, X, Y, Z) end)((erlang:get({This, '$class'})):getCountedPickedUpLayerInterfaceFactory(This))});
            false ->
            erlang:error({'Exception', "No more left. Could use a listener to automatically remove"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTotal(This) ->
        erlang:get({This, 'total_pCountedLayerInterfaceFactoryPart'}).

setTotal(This, Total) when is_integer(Total) ->
        erlang:put({This, 'total_pCountedLayerInterfaceFactoryPart'}, Total),
        erlang:put({This, 'totalString_pCountedLayerInterfaceFactoryPart'}, (fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):getCharArray(Target_N67277, Total) end)(erlang:get({This, 'primitiveLongUtil_pCountedLayerInterfaceFactoryPart'}))),
        erlang:put({This, 'myFontProcessor_pCountedLayerInterfaceFactoryPart'}, erlang:get({This, 'updateMyFontProcessor_pCountedLayerInterfaceFactoryPart'})).

paint(This, Graphics) ->
        (fun(Target_N67399) -> (erlang:get({Target_N67399, '$class'})):process(Target_N67399, Graphics) end)(erlang:get({This, 'myFontProcessor_pCountedLayerInterfaceFactoryPart'})).

paintThreed(This, Graphics) ->
        ok.

getAnimationInterface(This) ->
        erlang:get({This, 'animationInterface_pCountedLayerInterfaceFactoryPart'}).

setAnimationInterface(This, AnimationInterface) ->
        erlang:put({This, 'animationInterface_pCountedLayerInterfaceFactoryPart'}, AnimationInterface).

getXOffset(This) ->
        erlang:get({This, 'xOffset_pCountedLayerInterfaceFactoryPart'}).

setXOffset(This, TotalStringWidth) when is_integer(TotalStringWidth) ->
        erlang:put({This, 'xOffset_pCountedLayerInterfaceFactoryPart'}, TotalStringWidth).

getTotalString(This) ->
        erlang:get({This, 'totalString_pCountedLayerInterfaceFactoryPart'}).

getCountedPickedUpLayerInterfaceFactory(This) ->
        erlang:get({This, 'countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart'}).

setCountedPickedUpLayerInterfaceFactory(This, CountedPickedUpLayerInterfaceFactory) ->
        erlang:put({This, 'countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart'}, CountedPickedUpLayerInterfaceFactory).

