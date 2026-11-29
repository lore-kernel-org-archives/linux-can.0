Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960562;
	b=Uc/ryrj1iIAEjj8RUYpNhOBPVtlPUJwLHOngG9getM3lpdSE6f5n28Upqs6OTG1O9au8
	 K/4aaef+FASYOks8sRA0OG0VMjbjlkC1uTohA5mHbuusjFPabdmrOeFbl0Hx6evsBf76a
	 dHvfEkfvUaLmnb59E4V+sxFBidoATLUppzK4OegM8/VFj9tr4lyF9Y/cxdQtp6z5ZDgVG
	 YY8F5xDIHJTC15nLXcvRKKFnKqE8VttrSCrVQG7+ODu5ae30ZrVJ0IxhwkhYsWTP9I+HA
	 6kaw+DFZatisOMk2GGn0HhVXB/DJa+Up3SQV/Eqe23dYTqH+tO2XwiIB1pAZLVzqtGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960562;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Message-ID:
	 In-Reply-To:References:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4PXY9A5clKsqdcphHpFAEyDoVTiqioFAlK5VqrbUR+M=;
	b=Po93uL8h5rrLiL0UbJ7F8iI+OsTWqtKN4+3gKhQqKcCvkr4MtphsHhXwK5gYHSat1jaQ
	 KOf7LI6h/taQlQHVwO5GPZYvvbHMoTyvmt+WcmINCYnDTAFyNmYy367f4BgbusBskoSY2
	 tPpJWJEkC91CmhY5KeI3JOW4BBoHELSFdYmYpDsf7q6zBDm68fWREZzCRxnOTPSp+09oe
	 xJwq68y48a47soOmdpr3wsB+r63sK4A+DqFwuyrL9zV5NuGAuLh3OunW31YmuNY2Eceei
	 9nOVsAC0clYU07Kx775SwrimJF/PnUcKgEfybJ0sPQjRyNKZkzuUfjZr5emUWvLOrjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vGE6WTMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.18
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19010018.outbound.protection.outlook.com [52.103.23.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914CA606A334;
	Sun, 29 Nov 2026 13:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vGE6WTMd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WC1PaZdQxB8/K6cPGyd197TGOX5u9lE3TJtPSN+Pd21RlybFlXg8VK0VQjQjuiNCkPnHFNOOGkF55LNSvHZbFWE+F+g3DlKlxTmMCNFCdUZ/1NZoqVOATOkQdWIwCEunh0KY7eXGEF4nm5BQaVs4BflI0uubvnd1mrmmc1Gs6gkDgAxwnX2YnlnkvcEgTksdBwnmqtW4U5Uea2X2LeYrOAzQe5jAVcFXSIWi4oVvwvL/PT0AAFfJ2BZ60kbP+7JvndBY1Tgr00UvgfGiCULS3L6P2w8M0xbzNM4s4OQpA1D4D21OIFwD4XiNbDZEMWlcxm2SNOGV9xV2CVLny+wmrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4PXY9A5clKsqdcphHpFAEyDoVTiqioFAlK5VqrbUR+M=;
 b=Lc2CRI286X8DwhXZkSNJV7NSZhF1pU2YR26njljY8/qmPn/Dv3tHzN19PnL5/VpOYUU4qS0YMQMBd5XMyNoqBiHlnWmT0i1JoY0OkFOJ+S4I9OuyE9qsTrhHjYRlP+s65LzMZW1tX6y0GcWMULnfn6oFiBSPaJ0di+T728FUrCNJgR5+ivaA6IIc0FeROOwxK5tJZgOi2GiN17Of0EF2VLQv/7r3pOeloYt7fQ5EjAPOzg2X31Smbnani4WLBSgr+8Ib/xe1xNdjLwj88I6uFRWA6qnSNmQuhtVaTQrF6RIrdF8/gxekJJSR8NRcq4xMS1oYVnXG4UrldQZliM3tvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4PXY9A5clKsqdcphHpFAEyDoVTiqioFAlK5VqrbUR+M=;
 b=vGE6WTMdlkbJ5M00aYmVozLqy7nFJ8G+WH7gIbpy0qTkyZ16DV6jcDSZzbC2bEwv/l6W4tNabKThIyKkGSbkRHicGsY5jS5ixTOkF97b7kEoppYt0GmaDsVtddhglTWeFCN/tXLO0H2EPkWvs34Hrxo5YBzEvcMUIH4TDxYAvJwXoLdYljE8btoVRGrauJwkZGx1LDZN9RWe8xqzdTxOkC9plXny+rllSjP5WJVeX3BR23HZYH3Kzn/ud+xbcV8QUbO1kE7VzpwqqylJ/4ZTkenGikukU54dBWojCmZ7TGkPXHzxCMPiD7IsQwkxDJj1kEV9MVhADxF3CZwHotXXbA==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by DM4PR19MB7954.namprd19.prod.outlook.com
 (2603:10b6:8:18b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:56:00 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:56:00 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Sun, 29 Nov 2026 21:20:28 +0800
Message-ID:
 <CH5PR19MB997156A567322673077A739563AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
References: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
Subject: [PATCH can-next v1 3/3] can: flexcan: add support for SpacemiT K1
 CAN0
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
    Rob Herring <robh@kernel.org>,
    Krzysztof Kozlowski <krzk+dt@kernel.org>,
    Conor Dooley <conor+dt@kernel.org>,
    linux-can@vger.kernel.org,
    devicetree@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    spacemit@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    Yixun Lan <dlan@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SE2P216CA0073.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::16) To CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23)
X-Microsoft-Original-Message-ID: <20261129-k1-can0-v1-3-liucj1228@outlook.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|DM4PR19MB7954:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f0e0ad3-89eb-408c-6b66-08df4e207ffe
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|6090799003|37011999003|15080799012|41001999006|19110799012|8060799015|24021099003|51005399006|25010399006|26104999009|440099028|3412199025|12091999003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?oBG65FW2bWH+PcAHuaNid+z0plU03kxHUM3T2dn6DGfBRW06ssv4hWNEmQYD?=
 =?us-ascii?Q?EpwB1SBQSPGHHM1qqIWIFPNPp1AUzP2O5F4FhlagDWmGatn5AgveQE4LbyXu?=
 =?us-ascii?Q?hPRztnqoXbozRwZRRMb/TsK3oYxhyRLhKKMZjA1lzeV04cPXUscF5HFJxi98?=
 =?us-ascii?Q?AuLIe+mYIwqX076Wnfy1brj77IT+LAUsnMKwFU2aw/kQGApcb1pkkq2kqina?=
 =?us-ascii?Q?J8GGP7r5ZTs6m4E06eXymfdgY60fO1uAQxmv4p00TcZYCFCFtVjDuU+w2cEU?=
 =?us-ascii?Q?f6rywxdOStUCV07WsFIRceCLyG4Pd8jhfpI91zLI/a3WDm+t0jagTrXfYmib?=
 =?us-ascii?Q?e3Ghc81mPe+9Yey5tHt8f1IZPh8s0NZTuYo1Zq1+l45VFRr8xg/h0koTfzmI?=
 =?us-ascii?Q?8Px8AgFZMhss8yNxshXu3/9BgjYsb+lgw/O+r6qNmGOk+O7F4oWyRyYIvfxs?=
 =?us-ascii?Q?qmegQ/UB1RuXH4prEeHlAvNLvPY1j41ivdqRSU3R7s666B75NM49oNkFsbZV?=
 =?us-ascii?Q?PKVPTvI6YsPM9kaaXb89k/yBGakIGJ1COFmaC5naOJUbaFbFrrWIUc2Ru+HC?=
 =?us-ascii?Q?co/Hj/hcdzdWAgc9QDdzD9X9PCSihjzoWv2t20hQhZss8djbCjcpJFGSTQ/M?=
 =?us-ascii?Q?PnkyNJqxk1U/CdFex1z+iX2mL5/cYMWEYPGDP7YrebFu27BcvzECaBfAX+vc?=
 =?us-ascii?Q?rR4YIefoSyiEQ8R9TqMmMU/EOfhxkyO+jVew53dwcGZiLVqc9rsZUFfS4bwL?=
 =?us-ascii?Q?JLGAKZ4+v5rEX67zUJLF1ok15RNuClDRvKplx9fRhiidFHopftvAf6nGt9Fj?=
 =?us-ascii?Q?8m8fjbsL+4dHVZCD2mX3XzkNEqNciwvCOBiMEHGcD21E+PXnWtNfWIj0sRjr?=
 =?us-ascii?Q?Yn0ZeTI3ZezAyiB3cIeSK5ThBAGHUrQF4WAg8oEk5C9PpsL41+n/FGivwktA?=
 =?us-ascii?Q?5cDodixwJNBC+bDL5zZ1WSa5b2dpy75uwhApg/Cq3rbl+FPAHeOlb8gfBSF7?=
 =?us-ascii?Q?E7lKephyIXynqgq/ABhB2iml1TiMlGaTFA1RHvsxGt5WPvrC3TE4Ha3pOtO5?=
 =?us-ascii?Q?W/PORTZG?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0UEsVPsL9La6hopC8kWczpr50Uzh1iWv9D2i3INEHg5voZNDcdB8w2V5X+ix?=
 =?us-ascii?Q?gkeeuVICG9oOW4N00oXa992Y3njQgzd6ydX5GoXG53mGs04Q/cka8VMjXOFr?=
 =?us-ascii?Q?0tjQYcZRU94b3YtHyhxCvpZngdesenBAYcW+P7r2Xr9Du8YaQgLBf/cpzlCM?=
 =?us-ascii?Q?lDbRjJIFPzf8HO2/6BZVWliQhROgCfdu5tzJVgTRrqQaXKXs5nstTWLssoDy?=
 =?us-ascii?Q?0KCGWIg1+0IY1Z22iyMW6TBXBy/t0dvBaeYFqUPYQU45lE4tNNP6WCFl4GWD?=
 =?us-ascii?Q?bwaMBc5a/AZbpul9fTQ6xV7u08D296EOgEWiSFuftbsltKDOJJYtex3QfQ1l?=
 =?us-ascii?Q?sBDE+c6n0HTipAOEkDPfe1cvEyfxnCA11DK7jx70pKiQwDZIB3E7X6ph+DXi?=
 =?us-ascii?Q?MW3L/e40AQoHaf/QZoAhgzaD+4myOQDsUEl2xxR1kRcFpphno4pJeKh6LZlW?=
 =?us-ascii?Q?N3slGtkbhm399kLcgNpKbUvU1uavO6KOuzHgI6lIx+E8jZk2KZ7RvXB6f6iZ?=
 =?us-ascii?Q?39aDEo+7KTSI/qYsdqP41UUXpL67AAfcWpH4OPVw9NTTwUITyvy1lJxahLXb?=
 =?us-ascii?Q?bB3yA7vN8dKTCxTnxSG5oZVhdanRvur2hogYA8y5yf8cxoNhKF0jKT/q/p25?=
 =?us-ascii?Q?cYUppv7PJi1e22zzWKOApveJLcQZxO1XzTFu335nkPZFhYoZfzhXzE9gKhWe?=
 =?us-ascii?Q?A8ZrnRbSPmEVkf6EH8mYvl05/sH5x345BqSdmtp0I9KZoYROpdFW7ZnCaf58?=
 =?us-ascii?Q?DVx273LKS36+o/dRkAA7wSnerdwIYlYq34soATEbd0LQ5ccPA73NBpmCZ/qY?=
 =?us-ascii?Q?QlDS5AL8GmgcY2HaH5kSRTSSqeYIpa9TvIngXC8turVNl3+R7/24UKx1x/dH?=
 =?us-ascii?Q?zXqu71aWYqTr5D84TdUW8bopfj3QkWwpeypwfhx8i8A75aL917Gvn7Asfry1?=
 =?us-ascii?Q?cxWmiG6EXjI9iGf1DZEnoVkRGCkCnlizAEQ1kioJvq6raTmLjk2lok83Vkoo?=
 =?us-ascii?Q?cOEwzO1jR1No20hGcvrbkSyOfpBbavFQP+Ybd73QR6BlmNTrTsW6OpDnYePe?=
 =?us-ascii?Q?tJYOBSEhZEhkkcTI42nFvDN91grPXZFzgkhyJ7rMBp1bUltBjGEoZwPOFAq3?=
 =?us-ascii?Q?/kl1SRTRcQvQytQMpAwngHI3zwYRCB61kB/Ce6t3hojvUgVv0dmLQIuCx9Wx?=
 =?us-ascii?Q?YhuzKcFrEt0bQ6VrGFppVRP8sIYgW9CKEJmwdlaBhxBGndFSsa6It47HmjV+?=
 =?us-ascii?Q?HdjIee0FQ8hxdcU/s74qhrSHMqPxioi0nSquOrzB+kpW3a998uU1+rEFA8Sw?=
 =?us-ascii?Q?D1BT+mJIGe6BS1KUblb9RZj7NKd9qr1hkbvg4lwO9uEzrPK3wbgK6SC7rdk0?=
 =?us-ascii?Q?7zNkczksnAs2QLm/oHsUlc8riQki2VNGAQ4vrJOS5loY79X8FQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f0e0ad3-89eb-408c-6b66-08df4e207ffe
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:56:00.4487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB7954

On K1, the RST bit in APBC_CAN_CLK_RST holds both the register interface
and the CAN protocol engine in reset at power-on. Enabling the two clocks
leaves both domains in reset when register_flexcandev() first accesses the
controller.

Deassert the K1 reset in flexcan_probe() and keep both domains out of reset
for as long as the driver owns the controller.

Signed-off-by: Liu Changjie <liucj1228@outlook.com>
---
 drivers/net/can/flexcan/flexcan-core.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index a05928d5e..8753d5590 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -31,6 +31,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 
 #include "flexcan.h"
 
@@ -399,6 +400,14 @@ static const struct flexcan_devtype_data nxp_s32g2_devtype_data = {
 		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
 };
 
+static const struct flexcan_devtype_data spacemit_k1_devtype_data = {
+	.quirks = FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS |
+		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_BROKEN_PERR_STATE |
+		FLEXCAN_QUIRK_USE_RX_MAILBOX | FLEXCAN_QUIRK_SUPPORT_FD |
+		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_ECC_WRITE32 |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR,
+};
+
 static const struct can_bittiming_const flexcan_bittiming_const = {
 	.name = DRV_NAME,
 	.tseg1_min = 4,
@@ -2084,6 +2093,7 @@ static const struct of_device_id flexcan_of_match[] = {
 	{ .compatible = "fsl,ls1021ar2-flexcan", .data = &fsl_ls1021a_r2_devtype_data, },
 	{ .compatible = "fsl,lx2160ar1-flexcan", .data = &fsl_lx2160a_r1_devtype_data, },
 	{ .compatible = "nxp,s32g2-flexcan", .data = &nxp_s32g2_devtype_data, },
+	{ .compatible = "spacemit,k1-flexcan", .data = &spacemit_k1_devtype_data, },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, flexcan_of_match);
@@ -2162,6 +2172,14 @@ static int flexcan_probe(struct platform_device *pdev)
 		return PTR_ERR(regs);
 
 	devtype_data = device_get_match_data(&pdev->dev);
+	if (devtype_data == &spacemit_k1_devtype_data) {
+		struct reset_control *rst;
+
+		rst = devm_reset_control_get_exclusive_deasserted(&pdev->dev, NULL);
+		if (IS_ERR(rst))
+			return dev_err_probe(&pdev->dev, PTR_ERR(rst),
+					     "failed to deassert reset\n");
+	}
 
 	if ((devtype_data->quirks & FLEXCAN_QUIRK_SUPPORT_FD) &&
 	    !((devtype_data->quirks &
