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
% package org.allbinary.image.gui
% import java.awt.image.BufferedImage
% import java.io.File
% import javax.swing.DefaultListModel
% import javax.swing.ImageIcon
% import javax.swing.Icon
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.ImageUnifierCell
% import org.allbinary.media.image.ImageUnifierProperties
% import org.allbinary.media.image.ImageUnifierUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.ImagesRatioUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import java.beans.PropertyChangeEvent
% import java.beans.PropertyChangeListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.ImageIconUnique
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_3
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_4
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_5
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_6
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_7
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_8
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_9
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_10
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_11
% import org.allbinary.image.gui.ImageUnifierJPanel.ImageUnifierJPanel_Anon_initComponents_12

-module('ImageUnifierJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessorInputCompositeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessorInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
    erlang:put({This, imagesRatioUtil}, 'ImagesRatioUtil':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, imageUnifierProperties, undefined),
    allbinary_java:init_field(This, result, undefined),
    erlang:put({This, isImageFillIn}, true),
    allbinary_java:init_field(This, avgRatioJTextField, undefined),
    allbinary_java:init_field(This, cellHeightJTextField, undefined),
    allbinary_java:init_field(This, cellRatioJTextField, undefined),
    allbinary_java:init_field(This, cellWidthJTextField, undefined),
    allbinary_java:init_field(This, columnsJTextField, undefined),
    allbinary_java:init_field(This, downJButton, undefined),
    allbinary_java:init_field(This, fudgeItJButton, undefined),
    allbinary_java:init_field(This, imageJList, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, jButton2, undefined),
    allbinary_java:init_field(This, jButtonOrder, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
    allbinary_java:init_field(This, jScrollPane2, undefined),
    allbinary_java:init_field(This, rowsJTextField, undefined),
    allbinary_java:init_field(This, upJButton, undefined),
    ok.


new(ImageProcessorInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setImageProcessorInput(This, ImageProcessorInput).

init(This) ->
        try
            ImageProcessorInput = (erlang:get({This, '$class'})):getImageProcessorInput(This),
            BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            erlang:put({This, icon}, array:new(array:size(BufferedImageArray), {default, undefined})),
            DefaultListModel = 'DefaultListModel':new(),
            lists:foreach(fun(Index) ->
                Width = (fun(Target_N67473) -> (erlang:get({Target_N67473, '$class'})):getWidth(Target_N67473) end)(array:get(Index, BufferedImageArray)),
                Height = (fun(Target_N67531) -> (erlang:get({Target_N67531, '$class'})):getHeight(Target_N67531) end)(array:get(Index, BufferedImageArray)),
                NewWidth = 52,
                OldRatio = (Width / Height),
                NewHeight = trunc(((float(NewWidth) / OldRatio))),
                IconBufferedImage = (fun(Target_N67737) -> (erlang:get({Target_N67737, '$class'})):createBufferedImage(Target_N67737, array:get(Index, BufferedImageArray), NewWidth, NewHeight, true) end)('ImageUtil':getInstance()),
                erlang:put({This, icon}, array:set(Index, 'ImageIconUnique':new(IconBufferedImage, Index), erlang:get({This, icon}))),
                (erlang:get({DefaultListModel, '$class'})):addElement(DefaultListModel, array:get(Index, erlang:get({This, icon})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            (fun(Target_N68006) -> (erlang:get({Target_N68006, '$class'})):setModel(Target_N68006, DefaultListModel) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateOnPropertiesChange(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68067) -> (erlang:get({Target_N68067, '$class'})):put(Target_N68067, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

updateImage(This) ->
        try
            BufferedImageArray = (fun(Target_N68212) -> (erlang:get({Target_N68212, '$class'})):getBufferedImageArray(Target_N68212) end)((erlang:get({This, '$class'})):getImageProcessorInput(This)),
            erlang:put({local, ?MODULE, 'N68178', tempBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):getElementAt(Target_N68355, Index) end)((fun(Target_N68362) -> (erlang:get({Target_N68362, '$class'})):getModel(Target_N68362) end)(erlang:get({This, imageJList}))),
                BufferedImage = (fun(Target_N68436) -> (erlang:get({Target_N68436, '$class'})):createBufferedImage(Target_N68436, array:get((erlang:get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):getWidth(Target_N68489) end)((fun(Target_N68496) -> (erlang:get({Target_N68496, '$class'})):getImageUnifierCell(Target_N68496) end)(erlang:get({This, imageUnifierProperties}))), (fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):getHeight(Target_N68516) end)((fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):getImageUnifierCell(Target_N68523) end)(erlang:get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                erlang:put({local, ?MODULE, 'N68178', tempBufferedImageArray}, array:set(Index, BufferedImage, erlang:get({local, ?MODULE, 'N68178', tempBufferedImageArray})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((fun(Target_N68691) -> (erlang:get({Target_N68691, '$class'})):getRows(Target_N68691) end)(erlang:get({This, imageUnifierProperties})) * (fun(Target_N68710) -> (erlang:get({Target_N68710, '$class'})):getColumns(Target_N68710) end)(erlang:get({This, imageUnifierProperties}))),
            AverageRatio = (fun(Target_N68753) -> (erlang:get({Target_N68753, '$class'})):getAverage(Target_N68753, erlang:get({local, ?MODULE, 'N68178', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil})),
            erlang:put({local, ?MODULE, 'N68178', averageRatioString}, (erlang:get({AverageRatio, '$class'})):toString(AverageRatio)),
            case (string:length(erlang:get({local, ?MODULE, 'N68178', averageRatioString})) > 4) of
                true ->
                erlang:put({local, ?MODULE, 'N68178', averageRatioString}, string:slice(erlang:get({local, ?MODULE, 'N68178', averageRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (fun(Target_N68944) -> (erlang:get({Target_N68944, '$class'})):setText(Target_N68944, erlang:get({local, ?MODULE, 'N68178', averageRatioString})) end)(erlang:get({This, avgRatioJTextField})),
            (fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):setEnabled(Target_N68978, false) end)(erlang:get({This, fudgeItJButton})),
            case (not (fun(Target_N69016) -> (erlang:get({Target_N69016, '$class'})):isEqual(Target_N69016, erlang:get({local, ?MODULE, 'N68178', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil}))) of
                true ->
                case erlang:get({This, isImageFillIn}) of
                    true ->
                    (fun(Target_N69082) -> (erlang:get({Target_N69082, '$class'})):setEnabled(Target_N69082, true) end)(erlang:get({This, fudgeItJButton}));
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({This, '$class'})):updateImage(This, erlang:get({local, ?MODULE, 'N68178', tempBufferedImageArray}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69160) -> (erlang:get({Target_N69160, '$class'})):put(Target_N69160, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateImage", E) end)(erlang:get({This, logUtil}))
        end.

updateImageWithFudgedImages(This) ->
        try
            BufferedImageArray = (fun(Target_N69290) -> (erlang:get({Target_N69290, '$class'})):getBufferedImageArray(Target_N69290) end)((erlang:get({This, '$class'})):getImageProcessorInput(This)),
            erlang:put({local, ?MODULE, 'N69256', tempBufferedImageArray}, array:new(array:size(BufferedImageArray), {default, undefined})),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N69433) -> (erlang:get({Target_N69433, '$class'})):getElementAt(Target_N69433, Index) end)((fun(Target_N69440) -> (erlang:get({Target_N69440, '$class'})):getModel(Target_N69440) end)(erlang:get({This, imageJList}))),
                BufferedImage = (fun(Target_N69514) -> (erlang:get({Target_N69514, '$class'})):createBufferedImage(Target_N69514, array:get((erlang:get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N69567) -> (erlang:get({Target_N69567, '$class'})):getWidth(Target_N69567) end)((fun(Target_N69574) -> (erlang:get({Target_N69574, '$class'})):getImageUnifierCell(Target_N69574) end)(erlang:get({This, imageUnifierProperties}))), (fun(Target_N69594) -> (erlang:get({Target_N69594, '$class'})):getHeight(Target_N69594) end)((fun(Target_N69601) -> (erlang:get({Target_N69601, '$class'})):getImageUnifierCell(Target_N69601) end)(erlang:get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                erlang:put({local, ?MODULE, 'N69256', tempBufferedImageArray}, array:set(Index, BufferedImage, erlang:get({local, ?MODULE, 'N69256', tempBufferedImageArray})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((fun(Target_N69776) -> (erlang:get({Target_N69776, '$class'})):getRows(Target_N69776) end)(erlang:get({This, imageUnifierProperties})) * (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):getColumns(Target_N69795) end)(erlang:get({This, imageUnifierProperties}))),
            AverageRatio = (fun(Target_N69845) -> (erlang:get({Target_N69845, '$class'})):getAverage(Target_N69845, erlang:get({local, ?MODULE, 'N69256', tempBufferedImageArray}), TotalImages) end)(erlang:get({This, imagesRatioUtil})),
            FudgedBufferedImageArray = (fun(Target_N69913) -> (erlang:get({Target_N69913, '$class'})):fudge(Target_N69913, erlang:get({local, ?MODULE, 'N69256', tempBufferedImageArray}), TotalImages, AverageRatio) end)(erlang:get({This, imagesRatioUtil})),
            (erlang:get({This, '$class'})):updateImage(This, FudgedBufferedImageArray)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70018) -> (erlang:get({Target_N70018, '$class'})):put(Target_N70018, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateImageWithFudgedImages", E) end)(erlang:get({This, logUtil}))
        end.

updateImage(This, TempBufferedImageArray) when (is_tuple(TempBufferedImageArray) orelse TempBufferedImageArray =:= undefined) ->
        erlang:put({This, result}, (fun(Target_N70140) -> (erlang:get({Target_N70140, '$class'})):getImage(Target_N70140, TempBufferedImageArray, erlang:get({This, imageUnifierProperties})) end)('ImageUnifierUtil':getInstance())),
        Image = 'ImageIcon':new(erlang:get({This, result})),
        Label = 'JLabel':new(Image),
        (fun(Target_N70308) -> (erlang:get({Target_N70308, '$class'})):add(Target_N70308, Label) end)((fun(Target_N70315) -> (erlang:get({Target_N70315, '$class'})):getViewport(Target_N70315) end)(erlang:get({This, jScrollPane2}))),
        (erlang:get({This, '$class'})):updateUI(This);
updateImage(This, Argument1) ->
    'JPanel':updateImage(This, Argument1).

updateOnPropertiesChange(This) ->
        case (((((fun(Target_N70438) -> (erlang:get({Target_N70438, '$class'})):length(Target_N70438) end)((fun(Target_N70445) -> (erlang:get({Target_N70445, '$class'})):getText(Target_N70445) end)(erlang:get({This, rowsJTextField}))) > 0) andalso ((fun(Target_N70474) -> (erlang:get({Target_N70474, '$class'})):length(Target_N70474) end)((fun(Target_N70481) -> (erlang:get({Target_N70481, '$class'})):getText(Target_N70481) end)(erlang:get({This, columnsJTextField}))) > 0)) andalso ((fun(Target_N70511) -> (erlang:get({Target_N70511, '$class'})):length(Target_N70511) end)((fun(Target_N70518) -> (erlang:get({Target_N70518, '$class'})):getText(Target_N70518) end)(erlang:get({This, cellWidthJTextField}))) > 0)) andalso ((fun(Target_N70548) -> (erlang:get({Target_N70548, '$class'})):length(Target_N70548) end)((fun(Target_N70555) -> (erlang:get({Target_N70555, '$class'})):getText(Target_N70555) end)(erlang:get({This, cellHeightJTextField}))) > 0)) of
            true ->
            erlang:put({This, imageUnifierProperties}, 'ImageUnifierProperties':new()),
            (fun(Target_N70621) -> (erlang:get({Target_N70621, '$class'})):setRows(Target_N70621, (fun(Target_N70654) -> (erlang:get({Target_N70654, '$class'})):getText(Target_N70654) end)(erlang:get({This, rowsJTextField}))) end)(erlang:get({This, imageUnifierProperties})),
            (fun(Target_N70681) -> (erlang:get({Target_N70681, '$class'})):setColumns(Target_N70681, (fun(Target_N70714) -> (erlang:get({Target_N70714, '$class'})):getText(Target_N70714) end)(erlang:get({This, columnsJTextField}))) end)(erlang:get({This, imageUnifierProperties})),
            ImageUnifierCell = 'ImageUnifierCell':new((fun(Target_N70782) -> (erlang:get({Target_N70782, '$class'})):getText(Target_N70782) end)(erlang:get({This, cellWidthJTextField})), (fun(Target_N70816) -> (erlang:get({Target_N70816, '$class'})):getText(Target_N70816) end)(erlang:get({This, cellHeightJTextField}))),
            (fun(Target_N70858) -> (erlang:get({Target_N70858, '$class'})):setImageUnifierCell(Target_N70858, ImageUnifierCell) end)(erlang:get({This, imageUnifierProperties})),
            CellRatio = ((float((erlang:get({ImageUnifierCell, '$class'})):getWidth(ImageUnifierCell)) / (erlang:get({ImageUnifierCell, '$class'})):getHeight(ImageUnifierCell))),
            erlang:put({local, ?MODULE, 'N70411', cellRatioString}, (erlang:get({CellRatio, '$class'})):toString(CellRatio)),
            case (string:length(erlang:get({local, ?MODULE, 'N70411', cellRatioString})) > 4) of
                true ->
                erlang:put({local, ?MODULE, 'N70411', cellRatioString}, string:slice(erlang:get({local, ?MODULE, 'N70411', cellRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (fun(Target_N71109) -> (erlang:get({Target_N71109, '$class'})):setText(Target_N71109, erlang:get({local, ?MODULE, 'N70411', cellRatioString})) end)(erlang:get({This, cellRatioJTextField})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

initComponents(This) ->
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        erlang:put({This, jScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, imageJList}, 'JList':new()),
        erlang:put({This, jScrollPane2}, 'JScrollPane':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, jButton1}, 'JButton':new()),
        erlang:put({This, upJButton}, 'JButton':new()),
        erlang:put({This, downJButton}, 'JButton':new()),
        erlang:put({This, fudgeItJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, columnsJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, rowsJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, cellWidthJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, cellHeightJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, cellRatioJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, avgRatioJTextField}, 'JTextField':new()),
        erlang:put({This, jButton2}, 'JButton':new()),
        erlang:put({This, jButtonOrder}, 'JButton':new()),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(500, 375)),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(0, 0)),
        (fun(Target_N72016) -> (erlang:get({Target_N72016, '$class'})):setMinimumSize(Target_N72016, 'Dimension':new(50, 0)) end)(erlang:get({This, imageJList})),
        (fun(Target_N72065) -> (erlang:get({Target_N72065, '$class'})):setViewportView(Target_N72065, erlang:get({This, imageJList})) end)(erlang:get({This, jScrollPane1})),
        (fun(Target_N72102) -> (erlang:get({Target_N72102, '$class'})):setText(Target_N72102, "Save") end)(erlang:get({This, jButton1})),
        (fun(Target_N72132) -> (erlang:get({Target_N72132, '$class'})):addActionListener(Target_N72132, 'ImageUnifierJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, jButton1})),
        (fun(Target_N72173) -> (erlang:get({Target_N72173, '$class'})):setText(Target_N72173, "Up") end)(erlang:get({This, upJButton})),
        (fun(Target_N72203) -> (erlang:get({Target_N72203, '$class'})):addActionListener(Target_N72203, 'ImageUnifierJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, upJButton})),
        (fun(Target_N72244) -> (erlang:get({Target_N72244, '$class'})):setText(Target_N72244, "Down") end)(erlang:get({This, downJButton})),
        (fun(Target_N72274) -> (erlang:get({Target_N72274, '$class'})):addActionListener(Target_N72274, 'ImageUnifierJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, downJButton})),
        (fun(Target_N72315) -> (erlang:get({Target_N72315, '$class'})):setText(Target_N72315, "Fudge It!") end)(erlang:get({This, fudgeItJButton})),
        (fun(Target_N72345) -> (erlang:get({Target_N72345, '$class'})):addActionListener(Target_N72345, 'ImageUnifierJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, fudgeItJButton})),
        (fun(Target_N72386) -> (erlang:get({Target_N72386, '$class'})):setText(Target_N72386, "Columns:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N72416) -> (erlang:get({Target_N72416, '$class'})):setText(Target_N72416, erlang:get({CommonPhoneStrings, 'TWO'})) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72458) -> (erlang:get({Target_N72458, '$class'})):addActionListener(Target_N72458, 'ImageUnifierJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72499) -> (erlang:get({Target_N72499, '$class'})):addPropertyChangeListener(Target_N72499, 'ImageUnifierJPanel_Anon_initComponents_6':new(This)) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72540) -> (erlang:get({Target_N72540, '$class'})):addKeyListener(Target_N72540, 'ImageUnifierJPanel_Anon_initComponents_7':new(This)) end)(erlang:get({This, columnsJTextField})),
        (fun(Target_N72581) -> (erlang:get({Target_N72581, '$class'})):setText(Target_N72581, "Rows:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N72611) -> (erlang:get({Target_N72611, '$class'})):setText(Target_N72611, erlang:get({CommonPhoneStrings, 'TWO'})) end)(erlang:get({This, rowsJTextField})),
        (fun(Target_N72653) -> (erlang:get({Target_N72653, '$class'})):addActionListener(Target_N72653, 'ImageUnifierJPanel_Anon_initComponents_8':new(This)) end)(erlang:get({This, rowsJTextField})),
        (fun(Target_N72694) -> (erlang:get({Target_N72694, '$class'})):setText(Target_N72694, "Cell Width:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N72724) -> (erlang:get({Target_N72724, '$class'})):setText(Target_N72724, "200") end)(erlang:get({This, cellWidthJTextField})),
        (fun(Target_N72754) -> (erlang:get({Target_N72754, '$class'})):addActionListener(Target_N72754, 'ImageUnifierJPanel_Anon_initComponents_9':new(This)) end)(erlang:get({This, cellWidthJTextField})),
        (fun(Target_N72795) -> (erlang:get({Target_N72795, '$class'})):setText(Target_N72795, "Cell Height:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N72825) -> (erlang:get({Target_N72825, '$class'})):setText(Target_N72825, "150") end)(erlang:get({This, cellHeightJTextField})),
        (fun(Target_N72855) -> (erlang:get({Target_N72855, '$class'})):addActionListener(Target_N72855, 'ImageUnifierJPanel_Anon_initComponents_10':new(This)) end)(erlang:get({This, cellHeightJTextField})),
        (fun(Target_N72896) -> (erlang:get({Target_N72896, '$class'})):setText(Target_N72896, "Cell Ratio:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N72926) -> (erlang:get({Target_N72926, '$class'})):setEditable(Target_N72926, false) end)(erlang:get({This, cellRatioJTextField})),
        (fun(Target_N72956) -> (erlang:get({Target_N72956, '$class'})):setText(Target_N72956, "Avg Image Ratio:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N72986) -> (erlang:get({Target_N72986, '$class'})):setEditable(Target_N72986, false) end)(erlang:get({This, avgRatioJTextField})),
        (fun(Target_N73016) -> (erlang:get({Target_N73016, '$class'})):setText(Target_N73016, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, jButton2})),
        (fun(Target_N73061) -> (erlang:get({Target_N73061, '$class'})):addActionListener(Target_N73061, 'ImageUnifierJPanel_Anon_initComponents_11':new(This)) end)(erlang:get({This, jButton2})),
        (fun(Target_N73102) -> (erlang:get({Target_N73102, '$class'})):setText(Target_N73102, "Order") end)(erlang:get({This, jButtonOrder})),
        (fun(Target_N73132) -> (erlang:get({Target_N73132, '$class'})):addActionListener(Target_N73132, 'ImageUnifierJPanel_Anon_initComponents_12':new(This)) end)(erlang:get({This, jButtonOrder})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N73226) -> (erlang:get({Target_N73226, '$class'})):setLayout(Target_N73226, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N73277) -> (erlang:get({Target_N73277, '$class'})):addGroup(Target_N73277, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N73353) -> (erlang:get({Target_N73353, '$class'})):addContainerGap(Target_N73353) end)((fun(Target_N73360) -> (erlang:get({Target_N73360, '$class'})):addGroup(Target_N73360, (fun(Target_N73393) -> (erlang:get({Target_N73393, '$class'})):addComponent(Target_N73393, erlang:get({This, jButtonOrder}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73400) -> (erlang:get({Target_N73400, '$class'})):addGroup(Target_N73400, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N74605) -> (erlang:get({Target_N74605, '$class'})):addGroup(Target_N74605, (fun(Target_N74757) -> (erlang:get({Target_N74757, '$class'})):addGroup(Target_N74757, (fun(Target_N74864) -> (erlang:get({Target_N74864, '$class'})):addGap(Target_N74864, 1, 1, 1) end)((fun(Target_N74871) -> (erlang:get({Target_N74871, '$class'})):addComponent(Target_N74871, erlang:get({This, columnsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 102, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N74764) -> (erlang:get({Target_N74764, '$class'})):addComponent(Target_N74764, erlang:get({This, rowsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 103, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N74612) -> (erlang:get({Target_N74612, '$class'})):addPreferredGap(Target_N74612, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N74619) -> (erlang:get({Target_N74619, '$class'})):addGroup(Target_N74619, (fun(Target_N74644) -> (erlang:get({Target_N74644, '$class'})):addComponent(Target_N74644, erlang:get({This, jLabel1})) end)((fun(Target_N74651) -> (erlang:get({Target_N74651, '$class'})):addComponent(Target_N74651, erlang:get({This, jLabel2})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N73407) -> (erlang:get({Target_N73407, '$class'})):addComponent(Target_N73407, erlang:get({This, jButton2}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73414) -> (erlang:get({Target_N73414, '$class'})):addComponent(Target_N73414, erlang:get({This, cellWidthJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73421) -> (erlang:get({Target_N73421, '$class'})):addComponent(Target_N73421, erlang:get({This, cellHeightJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73428) -> (erlang:get({Target_N73428, '$class'})):addComponent(Target_N73428, erlang:get({This, jLabel5}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73435) -> (erlang:get({Target_N73435, '$class'})):addComponent(Target_N73435, erlang:get({This, cellRatioJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73442) -> (erlang:get({Target_N73442, '$class'})):addComponent(Target_N73442, erlang:get({This, jLabel6}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73449) -> (erlang:get({Target_N73449, '$class'})):addComponent(Target_N73449, erlang:get({This, avgRatioJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73456) -> (erlang:get({Target_N73456, '$class'})):addGroup(Target_N73456, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N73983) -> (erlang:get({Target_N73983, '$class'})):addPreferredGap(Target_N73983, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 96, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73990) -> (erlang:get({Target_N73990, '$class'})):addComponent(Target_N73990, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N73463) -> (erlang:get({Target_N73463, '$class'})):addGroup(Target_N73463, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N73865) -> (erlang:get({Target_N73865, '$class'})):addPreferredGap(Target_N73865, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 99, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73872) -> (erlang:get({Target_N73872, '$class'})):addComponent(Target_N73872, erlang:get({This, jLabel3})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N73470) -> (erlang:get({Target_N73470, '$class'})):addComponent(Target_N73470, erlang:get({This, fudgeItJButton}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N73477) -> (erlang:get({Target_N73477, '$class'})):addGroup(Target_N73477, (fun(Target_N73584) -> (erlang:get({Target_N73584, '$class'})):addComponent(Target_N73584, erlang:get({This, downJButton}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 70, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73591) -> (erlang:get({Target_N73591, '$class'})):addPreferredGap(Target_N73591, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 10, 'Short':'MAX_VALUE'()) end)((fun(Target_N73598) -> (erlang:get({Target_N73598, '$class'})):addComponent(Target_N73598, erlang:get({This, upJButton}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 71, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N73484) -> (erlang:get({Target_N73484, '$class'})):addComponent(Target_N73484, erlang:get({This, jButton1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))))))))))))))) end)((fun(Target_N73367) -> (erlang:get({Target_N73367, '$class'})):addContainerGap(Target_N73367) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N75040) -> (erlang:get({Target_N75040, '$class'})):addGroup(Target_N75040, (fun(Target_N75092) -> (erlang:get({Target_N75092, '$class'})):addGap(Target_N75092, 66, 66, 66) end)((fun(Target_N75099) -> (erlang:get({Target_N75099, '$class'})):addComponent(Target_N75099, erlang:get({This, avgRatioJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75106) -> (erlang:get({Target_N75106, '$class'})):addPreferredGap(Target_N75106, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75113) -> (erlang:get({Target_N75113, '$class'})):addComponent(Target_N75113, erlang:get({This, jLabel6})) end)((fun(Target_N75120) -> (erlang:get({Target_N75120, '$class'})):addGap(Target_N75120, 7, 7, 7) end)((fun(Target_N75127) -> (erlang:get({Target_N75127, '$class'})):addComponent(Target_N75127, erlang:get({This, cellRatioJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75134) -> (erlang:get({Target_N75134, '$class'})):addPreferredGap(Target_N75134, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N75141) -> (erlang:get({Target_N75141, '$class'})):addComponent(Target_N75141, erlang:get({This, jLabel5})) end)((fun(Target_N75148) -> (erlang:get({Target_N75148, '$class'})):addPreferredGap(Target_N75148, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75155) -> (erlang:get({Target_N75155, '$class'})):addComponent(Target_N75155, erlang:get({This, jButton2})) end)((fun(Target_N75162) -> (erlang:get({Target_N75162, '$class'})):addPreferredGap(Target_N75162, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75169) -> (erlang:get({Target_N75169, '$class'})):addComponent(Target_N75169, erlang:get({This, cellHeightJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75176) -> (erlang:get({Target_N75176, '$class'})):addPreferredGap(Target_N75176, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75183) -> (erlang:get({Target_N75183, '$class'})):addComponent(Target_N75183, erlang:get({This, jLabel4})) end)((fun(Target_N75190) -> (erlang:get({Target_N75190, '$class'})):addPreferredGap(Target_N75190, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75197) -> (erlang:get({Target_N75197, '$class'})):addComponent(Target_N75197, erlang:get({This, cellWidthJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75204) -> (erlang:get({Target_N75204, '$class'})):addPreferredGap(Target_N75204, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75211) -> (erlang:get({Target_N75211, '$class'})):addComponent(Target_N75211, erlang:get({This, jLabel3})) end)((fun(Target_N75218) -> (erlang:get({Target_N75218, '$class'})):addPreferredGap(Target_N75218, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75225) -> (erlang:get({Target_N75225, '$class'})):addGroup(Target_N75225, (fun(Target_N75722) -> (erlang:get({Target_N75722, '$class'})):addComponent(Target_N75722, erlang:get({This, rowsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75729) -> (erlang:get({Target_N75729, '$class'})):addComponent(Target_N75729, erlang:get({This, jLabel1})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75232) -> (erlang:get({Target_N75232, '$class'})):addPreferredGap(Target_N75232, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75239) -> (erlang:get({Target_N75239, '$class'})):addGroup(Target_N75239, (fun(Target_N75561) -> (erlang:get({Target_N75561, '$class'})):addComponent(Target_N75561, erlang:get({This, columnsJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75568) -> (erlang:get({Target_N75568, '$class'})):addComponent(Target_N75568, erlang:get({This, jLabel2})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75246) -> (erlang:get({Target_N75246, '$class'})):addPreferredGap(Target_N75246, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75253) -> (erlang:get({Target_N75253, '$class'})):addComponent(Target_N75253, erlang:get({This, fudgeItJButton})) end)((fun(Target_N75260) -> (erlang:get({Target_N75260, '$class'})):addPreferredGap(Target_N75260, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75267) -> (erlang:get({Target_N75267, '$class'})):addComponent(Target_N75267, erlang:get({This, jButtonOrder})) end)((fun(Target_N75274) -> (erlang:get({Target_N75274, '$class'})):addPreferredGap(Target_N75274, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75281) -> (erlang:get({Target_N75281, '$class'})):addGroup(Target_N75281, (fun(Target_N75368) -> (erlang:get({Target_N75368, '$class'})):addComponent(Target_N75368, erlang:get({This, downJButton})) end)((fun(Target_N75375) -> (erlang:get({Target_N75375, '$class'})):addComponent(Target_N75375, erlang:get({This, upJButton})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75288) -> (erlang:get({Target_N75288, '$class'})):addPreferredGap(Target_N75288, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75295) -> (erlang:get({Target_N75295, '$class'})):addComponent(Target_N75295, erlang:get({This, jButton1})) end)((fun(Target_N75302) -> (erlang:get({Target_N75302, '$class'})):addContainerGap(Target_N75302) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))))))))))))))))))))))))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N76537) -> (erlang:get({Target_N76537, '$class'})):addGroup(Target_N76537, (fun(Target_N76589) -> (erlang:get({Target_N76589, '$class'})):addComponent(Target_N76589, erlang:get({This, jScrollPane2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 527, 'Short':'MAX_VALUE'()) end)((fun(Target_N76596) -> (erlang:get({Target_N76596, '$class'})):addPreferredGap(Target_N76596, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N76603) -> (erlang:get({Target_N76603, '$class'})):addComponent(Target_N76603, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N76610) -> (erlang:get({Target_N76610, '$class'})):addPreferredGap(Target_N76610, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N76617) -> (erlang:get({Target_N76617, '$class'})):addComponent(Target_N76617, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 84, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N76877) -> (erlang:get({Target_N76877, '$class'})):addGroup(Target_N76877, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N76953) -> (erlang:get({Target_N76953, '$class'})):addContainerGap(Target_N76953) end)((fun(Target_N76960) -> (erlang:get({Target_N76960, '$class'})):addGroup(Target_N76960, (fun(Target_N76985) -> (erlang:get({Target_N76985, '$class'})):addComponent(Target_N76985, erlang:get({This, jScrollPane1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N76992) -> (erlang:get({Target_N76992, '$class'})):addComponent(Target_N76992, erlang:get({This, jScrollPane2}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N76999) -> (erlang:get({Target_N76999, '$class'})):addComponent(Target_N76999, erlang:get({This, jPanel1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), 0, 445, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

jButton2ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldKeyPressed(This, Evt) ->
        ok.

columnsJTextFieldKeyTyped(This, Evt) ->
        ok.

columnsJTextFieldPropertyChange(This, Evt) ->
        ok.

fudgeItJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateImageWithFudgedImages(This).

cellHeightJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

cellWidthJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

rowsJTextFieldActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateOnPropertiesChange(This).

jButton1ActionPerformed(This, Evt) ->
        try
            FileArray = (fun(Target_N77985) -> (erlang:get({Target_N77985, '$class'})):getFiles(Target_N77985) end)(erlang:get({This, imageProcessorInput})),
            File = array:get(0, FileArray),
            erlang:put({local, ?MODULE, 'N77951', filePath}, (erlang:get({File, '$class'})):getAbsolutePath(File)),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N77951', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N77951', filePath}, (fun(Target_N78201) -> (erlang:get({Target_N78201, '$class'})):toString(Target_N78201) end)((fun(Target_N78208) -> (erlang:get({Target_N78208, '$class'})):append(Target_N78208, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N78215) -> (erlang:get({Target_N78215, '$class'})):append(Target_N78215, "_Unified") end)((fun(Target_N78222) -> (erlang:get({Target_N78222, '$class'})):appendint(Target_N78222, trunc((fun(Target_N78365) -> (erlang:get({Target_N78365, '$class'})):getRows(Target_N78365) end)(erlang:get({This, imageUnifierProperties})))) end)((fun(Target_N78229) -> (erlang:get({Target_N78229, '$class'})):append(Target_N78229, "_By_") end)((fun(Target_N78236) -> (erlang:get({Target_N78236, '$class'})):appendint(Target_N78236, trunc((fun(Target_N78334) -> (erlang:get({Target_N78334, '$class'})):getColumns(Target_N78334) end)(erlang:get({This, imageUnifierProperties})))) end)((fun(Target_N78243) -> (erlang:get({Target_N78243, '$class'})):append(Target_N78243, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N78250) -> (erlang:get({Target_N78250, '$class'})):append(Target_N78250, string:slice(erlang:get({local, ?MODULE, 'N77951', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new()))))))))),
            (fun(Target_N78423) -> (erlang:get({Target_N78423, '$class'})):putF(Target_N78423, allbinary_java:string_concat(["New File Path: ", erlang:get({local, ?MODULE, 'N77951', filePath})]), This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, logUtil})),
            OutputFile = 'JavaFile':new(erlang:get({local, ?MODULE, 'N77951', filePath})),
            (fun(Target_N78550) -> (erlang:get({Target_N78550, '$class'})):saveWithBatik(Target_N78550, 'FileWrapperUtil':wrapFile(OutputFile), erlang:get({This, result})) end)('ImagePersistanceUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78635) -> (erlang:get({Target_N78635, '$class'})):put(Target_N78635, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "jButton1ActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

downJButtonActionPerformed(This, Evt) ->
        Index = (fun(Target_N78788) -> (erlang:get({Target_N78788, '$class'})):getSelectedIndex(Target_N78788) end)(erlang:get({This, imageJList})),
        DefaultListModel = (fun(Target_N78837) -> (erlang:get({Target_N78837, '$class'})):getModel(Target_N78837) end)(erlang:get({This, imageJList})),
        case ((Index >= 0) andalso ((Index + 1) < (erlang:get({DefaultListModel, '$class'})):size(DefaultListModel))) of
            true ->
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index + 1)),
            (fun(Target_N79066) -> (erlang:get({Target_N79066, '$class'})):setSelectedIndex(Target_N79066, (Index + 1)) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

upJButtonActionPerformed(This, Evt) ->
        Index = (fun(Target_N79198) -> (erlang:get({Target_N79198, '$class'})):getSelectedIndex(Target_N79198) end)(erlang:get({This, imageJList})),
        case (Index > 0) of
            true ->
            DefaultListModel = (fun(Target_N79272) -> (erlang:get({Target_N79272, '$class'})):getModel(Target_N79272) end)(erlang:get({This, imageJList})),
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index - 1)),
            (fun(Target_N79433) -> (erlang:get({Target_N79433, '$class'})):setSelectedIndex(Target_N79433, (Index - 1)) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

jButtonOrderActionPerformed(This, Evt) ->
        DefaultListModel = (fun(Target_N79568) -> (erlang:get({Target_N79568, '$class'})):getModel(Target_N79568) end)(erlang:get({This, imageJList})),
        Size = (erlang:get({DefaultListModel, '$class'})):size(DefaultListModel),
        Last = (Size - 1),
        lists:foreach(fun(Index) ->
            IndexedImageIcon = (erlang:get({DefaultListModel, '$class'})):remove(DefaultListModel, Last),
            (erlang:get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Last - Index))
        end, lists:seq(Last, 0, -1)),
        case (Size > 0) of
            true ->
            (fun(Target_N79915) -> (erlang:get({Target_N79915, '$class'})):setSelectedIndex(Target_N79915, 0) end)(erlang:get({This, imageJList})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput),
        (erlang:get({This, '$class'})):init(This).

