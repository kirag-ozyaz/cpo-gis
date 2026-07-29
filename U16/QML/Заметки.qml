<!DOCTYPE qgis PUBLIC 'http://mrcc.com/qgis.dtd' 'SYSTEM'>
<qgis simplifyLocal="1" version="3.10.12-A Coruña" simplifyDrawingHints="0" hasScaleBasedVisibilityFlag="0" labelsEnabled="0" readOnly="0" simplifyAlgorithm="0" simplifyMaxScale="1" simplifyDrawingTol="1" styleCategories="AllStyleCategories" maxScale="0" minScale="1e+08">
  <flags>
    <Identifiable>1</Identifiable>
    <Removable>1</Removable>
    <Searchable>1</Searchable>
  </flags>
  <renderer-v2 forceraster="0" enableorderby="0" symbollevels="0" type="singleSymbol">
    <symbols>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="0">
        <layer locked="0" class="SvgMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="35,35,35,255" k="color"/>
          <prop v="0" k="fixedAspectRatio"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="symbol/red-marker.svg" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="0.2" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="7" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
    </symbols>
    <rotation/>
    <sizescale/>
  </renderer-v2>
  <customproperties>
    <property value="Description" key="dualview/previewExpressions"/>
    <property value="0" key="embeddedWidgets/count"/>
    <property key="variableNames"/>
    <property key="variableValues"/>
  </customproperties>
  <blendMode>0</blendMode>
  <featureBlendMode>0</featureBlendMode>
  <layerOpacity>1</layerOpacity>
  <SingleCategoryDiagramRenderer diagramType="Histogram" attributeLegend="1">
    <DiagramCategory penAlpha="255" penWidth="0" penColor="#000000" lineSizeScale="3x:0,0,0,0,0,0" scaleBasedVisibility="0" maxScaleDenominator="1e+08" rotationOffset="270" height="15" minScaleDenominator="0" labelPlacementMethod="XHeight" width="15" diagramOrientation="Up" opacity="1" barWidth="5" sizeType="MM" lineSizeType="MM" enabled="0" backgroundAlpha="255" minimumSize="0" scaleDependency="Area" backgroundColor="#ffffff" sizeScale="3x:0,0,0,0,0,0">
      <fontProperties description="MS Shell Dlg 2,8.25,-1,5,50,0,0,0,0,0" style=""/>
      <attribute color="#000000" label="" field=""/>
    </DiagramCategory>
  </SingleCategoryDiagramRenderer>
  <DiagramLayerSettings showAll="1" linePlacementFlags="18" priority="0" zIndex="0" dist="0" placement="0" obstacle="0">
    <properties>
      <Option type="Map">
        <Option value="" type="QString" name="name"/>
        <Option name="properties"/>
        <Option value="collection" type="QString" name="type"/>
      </Option>
    </properties>
  </DiagramLayerSettings>
  <geometryOptions removeDuplicateNodes="0" geometryPrecision="0">
    <activeChecks/>
    <checkConfiguration/>
  </geometryOptions>
  <fieldConfiguration>
    <field name="id">
      <editWidget type="Hidden">
        <config>
          <Option/>
        </config>
      </editWidget>
    </field>
    <field name="DateEvent">
      <editWidget type="DateTime">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="allow_null"/>
            <Option value="true" type="bool" name="calendar_popup"/>
            <Option value="yyyy-MM-dd HH:mm" type="QString" name="display_format"/>
            <Option value="yyyy-MM-dd HH:mm:ss" type="QString" name="field_format"/>
            <Option value="false" type="bool" name="field_iso_format"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="Picture">
      <editWidget type="ExternalResource">
        <config>
          <Option type="Map">
            <Option value="1" type="int" name="DocumentViewer"/>
            <Option value="0" type="int" name="DocumentViewerHeight"/>
            <Option value="0" type="int" name="DocumentViewerWidth"/>
            <Option value="true" type="bool" name="FileWidget"/>
            <Option value="true" type="bool" name="FileWidgetButton"/>
            <Option value="" type="QString" name="FileWidgetFilter"/>
            <Option type="Map" name="PropertyCollection">
              <Option value="" type="QString" name="name"/>
              <Option type="invalid" name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
            <Option value="1" type="int" name="RelativeStorage"/>
            <Option value="0" type="int" name="StorageMode"/>
            <Option value="true" type="bool" name="UseLink"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="Visibly">
      <editWidget type="ValueMap">
        <config>
          <Option type="Map">
            <Option type="List" name="map">
              <Option type="Map">
                <Option value="1" type="QString" name="Активно"/>
              </Option>
              <Option type="Map">
                <Option value="0" type="QString" name="Удалено"/>
              </Option>
            </Option>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="Description">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="IsMultiline"/>
            <Option value="false" type="bool" name="UseHtml"/>
          </Option>
        </config>
      </editWidget>
    </field>
  </fieldConfiguration>
  <aliases>
    <alias index="0" name="" field="id"/>
    <alias index="1" name="Дата заметки" field="DateEvent"/>
    <alias index="2" name="Изображение" field="Picture"/>
    <alias index="3" name="Актуальность" field="Visibly"/>
    <alias index="4" name="Описание заметки" field="Description"/>
  </aliases>
  <excludeAttributesWMS/>
  <excludeAttributesWFS/>
  <defaults>
    <default applyOnUpdate="0" expression="" field="id"/>
    <default applyOnUpdate="0" expression="now()" field="DateEvent"/>
    <default applyOnUpdate="0" expression="" field="Picture"/>
    <default applyOnUpdate="0" expression="1" field="Visibly"/>
    <default applyOnUpdate="0" expression="" field="Description"/>
  </defaults>
  <constraints>
    <constraint constraints="3" exp_strength="0" notnull_strength="1" field="id" unique_strength="1"/>
    <constraint constraints="1" exp_strength="0" notnull_strength="1" field="DateEvent" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="Picture" unique_strength="0"/>
    <constraint constraints="1" exp_strength="0" notnull_strength="1" field="Visibly" unique_strength="0"/>
    <constraint constraints="1" exp_strength="0" notnull_strength="1" field="Description" unique_strength="0"/>
  </constraints>
  <constraintExpressions>
    <constraint desc="" exp="" field="id"/>
    <constraint desc="" exp="" field="DateEvent"/>
    <constraint desc="" exp="" field="Picture"/>
    <constraint desc="" exp="" field="Visibly"/>
    <constraint desc="" exp="" field="Description"/>
  </constraintExpressions>
  <expressionfields/>
  <attributeactions>
    <defaultAction value="{00000000-0000-0000-0000-000000000000}" key="Canvas"/>
  </attributeactions>
  <attributetableconfig actionWidgetStyle="dropDown" sortExpression="&quot;Description&quot;" sortOrder="0">
    <columns>
      <column width="-1" hidden="0" type="field" name="id"/>
      <column width="-1" hidden="0" type="field" name="Description"/>
      <column width="-1" hidden="0" type="field" name="DateEvent"/>
      <column width="-1" hidden="0" type="field" name="Picture"/>
      <column width="-1" hidden="1" type="actions"/>
      <column width="228" hidden="0" type="field" name="Visibly"/>
    </columns>
  </attributetableconfig>
  <conditionalstyles>
    <rowstyles/>
    <fieldstyles/>
  </conditionalstyles>
  <storedexpressions/>
  <editform tolerant="1"></editform>
  <editforminit/>
  <editforminitcodesource>0</editforminitcodesource>
  <editforminitfilepath></editforminitfilepath>
  <editforminitcode><![CDATA[# -*- coding: utf-8 -*-
"""
QGIS forms can have a Python function that is called when the form is
opened.

Use this function to add extra logic to your forms.

Enter the name of the function in the "Python Init function"
field.
An example follows:
"""
from qgis.PyQt.QtWidgets import QWidget

def my_form_open(dialog, layer, feature):
	geom = feature.geometry()
	control = dialog.findChild(QWidget, "MyLineEdit")
]]></editforminitcode>
  <featformsuppress>0</featformsuppress>
  <editorlayout>tablayout</editorlayout>
  <attributeEditorForm>
    <attributeEditorField index="0" showLabel="0" name="id"/>
    <attributeEditorField index="4" showLabel="1" name="Description"/>
    <attributeEditorField index="1" showLabel="0" name="DateEvent"/>
    <attributeEditorField index="3" showLabel="0" name="Visibly"/>
    <attributeEditorField index="2" showLabel="1" name="Picture"/>
  </attributeEditorForm>
  <editable>
    <field editable="0" name="DateEvent"/>
    <field editable="1" name="Description"/>
    <field editable="1" name="Picture"/>
    <field editable="1" name="Visibility"/>
    <field editable="1" name="Visibly"/>
    <field editable="1" name="_Visibility"/>
    <field editable="1" name="id"/>
  </editable>
  <labelOnTop>
    <field labelOnTop="0" name="DateEvent"/>
    <field labelOnTop="0" name="Description"/>
    <field labelOnTop="0" name="Picture"/>
    <field labelOnTop="0" name="Visibility"/>
    <field labelOnTop="0" name="Visibly"/>
    <field labelOnTop="0" name="_Visibility"/>
    <field labelOnTop="0" name="id"/>
  </labelOnTop>
  <widgets/>
  <previewExpression>"Description"</previewExpression>
  <mapTip>&lt;div class="container popup_lizmap_dd" style="width:100%;">
    
&lt;div class="before-tabs">

  
                    [% CASE
                        WHEN "Description" IS NOT NULL OR trim("Description") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Описание заметки&lt;/b>',
                            '&lt;div class="field">', "Description", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "DateEvent" IS NOT NULL OR trim("DateEvent") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Дата заметки&lt;/b>',
                            '&lt;div class="field">', 
                    format_date(
                        "DateEvent",
                        'yyyy-MM-dd HH:mm'
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "Visibly" IS NOT NULL OR trim("Visibly") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Актуальность&lt;/b>',
                            '&lt;div class="field">', 
                    map_get(
                        hstore_to_map('"0"=>"Удалено","1"=>"Активно"'),
                        "Visibly"
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "Picture" IS NOT NULL OR trim("Picture") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Изображение&lt;/b>',
                            '&lt;div class="field">', 
                    concat(
                       '&lt;a href="',
                       "Picture",
                       '" target="_blank">',
                       '
                       &lt;img src="',
                       "Picture",
                       '" width="100%" title="Изображение">',
                       '
                       &lt;/a>'
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
&lt;/div>
&lt;/div>
&lt;style>
    div.popup_lizmap_dd {
        margin: 2px;
    }
    div.popup_lizmap_dd div {
        padding: 5px;
    }
    div.popup_lizmap_dd div.tab-content{
        border: 1px solid rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li a {
        border: 1px solid rgba(150,150,150,0.5);
        border-bottom: none;
        color: grey;
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li.active a {
        color: #333333;
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div {
        border: 1px solid rgba(150,150,150,0.5);
        border-radius: 5px;
        background-color: rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div.field,
    div.popup_lizmap_dd div.field,
    div.popup_lizmap_dd div.tab-content div.field {
        background-color: white;
        border: 1px solid white;
    }
    div.popup_lizmap_dd div.tab-content legend {
        font-weight: bold;
        font-size: 1em !important;
        color: #333333;
        border-bottom: none;
        margin-top: 15px !important;
    }

&lt;/style>
</mapTip>
  <layerGeometryType>0</layerGeometryType>
</qgis>
