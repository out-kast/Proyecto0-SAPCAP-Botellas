sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"app/movimientosinventario/test/integration/pages/MovimientosInventarioList",
	"app/movimientosinventario/test/integration/pages/MovimientosInventarioObjectPage"
], function (JourneyRunner, MovimientosInventarioList, MovimientosInventarioObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('app/movimientosinventario') + '/test/flp.html#app-preview',
        pages: {
			onTheMovimientosInventarioList: MovimientosInventarioList,
			onTheMovimientosInventarioObjectPage: MovimientosInventarioObjectPage
        },
        async: true
    });

    return runner;
});

