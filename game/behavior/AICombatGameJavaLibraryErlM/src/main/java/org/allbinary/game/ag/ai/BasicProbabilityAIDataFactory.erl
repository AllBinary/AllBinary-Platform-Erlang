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
% package org.allbinary.game.ag.ai
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.time.NoTimeDelayHelper
% import org.allbinary.util.ABHashtable

-module('BasicProbabilityAIDataFactory').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance(This) ->
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:new((erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')) + 1), {default, array:new(2, {default, undefined})})),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 14), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 14), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 18), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 18), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 22), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 22), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 26), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 26), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 30), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), array:set(0, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 30), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', likelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), array:set(1, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 40), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))), erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:new((erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')) + 1), {default, undefined})),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 0), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        erlang:put({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 10), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}))),
        InputProbability = 'InputProbability':new(erlang:get({local, ?MODULE, 'N65694', likelyhoodIntegerArray}), erlang:get({local, ?MODULE, 'N65694', repeatLikelyhoodIntegerArray}), 42, erlang:get(allbinary_java:static_key('NoTimeDelayHelper', 'SINGLETON'))),
        (erlang:get({InputProbability, '$class'})):toHashtable(InputProbability).

