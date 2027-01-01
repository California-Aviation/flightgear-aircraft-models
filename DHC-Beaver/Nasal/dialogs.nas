aircraft.livery.init("Aircraft/DHC-Beaver/Models/Liveries");
var Radio = gui.Dialog.new("/sim/gui/dialogs/radios/dialog",
        "Aircraft/DHC-Beaver/Systems/radios.xml");
var options = gui.Dialog.new("/sim/gui/dialogs/options/dialog",
        "Aircraft/DHC-Beaver/Systems/options.xml");
gui.menuBind("radio", "dialogs.Radio.open()");
gui.menuBind("autopilot-settings", "dialogs.ap_settings.open()");
