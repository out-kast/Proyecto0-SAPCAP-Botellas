sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"app/botellasui/test/integration/pages/BotellasList",
	"app/botellasui/test/integration/pages/BotellasObjectPage",
	"app/botellasui/test/integration/pages/MovimientosInventarioObjectPage"
], function (JourneyRunner, BotellasList, BotellasObjectPage, MovimientosInventarioObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('app/botellasui') + '/test/flp.html#app-preview',
        pages: {
			onTheBotellasList: BotellasList,
			onTheBotellasObjectPage: BotellasObjectPage,
			onTheMovimientosInventarioObjectPage: MovimientosInventarioObjectPage
        },
        async: true
    });

    return runner;
});

