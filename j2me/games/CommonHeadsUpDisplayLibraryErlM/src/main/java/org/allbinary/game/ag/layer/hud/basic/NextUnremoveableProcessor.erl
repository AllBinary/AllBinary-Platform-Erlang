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
% package org.allbinary.game.ag.layer.hud.basic
% import org.allbinary.canvas.Processor

-module('NextUnremoveableProcessor').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, updateMeasurementProcessor, undefined),
    ok.


new(UpdateMeasurementProcessor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, UpdateMeasurementProcessor),
    This.

'$init'(This, UpdateMeasurementProcessor) ->
    'Processor':'$init'(This),
    init_fields(This),
        put({This, updateMeasurementProcessor}, UpdateMeasurementProcessor).

% throws Exception
process(This) ->
        (get({get({This, updateMeasurementProcessor}), '$class'})):setNextUnremoveableProcess(get({This, updateMeasurementProcessor})).

