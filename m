Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798596637;
	b=4zzbsCCZjWtTwa0T7zydF5eeTXdHdIx2YeGe5aJ5tqG8ICXfXkLT9uA9066MSvewR/tk
	 pxqq9jD6JI7VE12pQZRojPtloKB1uC08Em25zxtth25EGHOYtnIXB3HJigAnsgGiFgvz5
	 VQJIMmTv2So47/JmuzrhJpIXNLdrOMB+zvrQPxIhPjbHFciDmJNQeJmrTtft8ld+hCA+R
	 evE2fjXVB0tNS7MrmnE88cXqHSH3MgEKSUkSOQPopD0+1M43ad+4LWeu8kCw1KfqLyMTA
	 aTctJaylQI3aWDp2IRcRXyGqx0zq8Al6K3940XvExAkxo4JEpkrdH6zhUMQLy32hYyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596637;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Xai8kbwKetv+V6NFoikWp6ksYkQOQzfBmJic8vIcVWo=;
	b=hyBvGqBkRRQNL+pV4TetlsD+5Bv9VucDCIJzAJnCjsLaaNZm4Z0+H/LU3k6Gu2dtSgP2
	 BUGg3uuIRwxQzKrYE1qXNOuiwOyELajrsR9qdRrv7CJVa4YipsdlaMaCUo3OUps3Scem2
	 ICaXY8uKau3Ncc6mFM5XDDYkJxYN8VvhFtGaMFSVXs+iVOBiC5bSTnfmIR73VLzkXwJdS
	 2Sq++S9IbvCen84yQzjc5cSjExzMLW4jaSO5r5POhCQEvQu3tLBzMYq3qIz3j8dvdRixY
	 BBkrL+0Fi9RjWCEuEpwvU1o8uBz9jpW4wrY4gGYQ/hW+ktwnTzLibug+7Rxhi2l7lBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2126.outbound.protection.partner.outlook.cn [139.219.146.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145B1606A31F;
	Wed, 30 Dec 2026 02:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mf4V+0XJYWzlntxjep0NZAdedI6z8RE1XWXUcPvZk4jgG81JUD6zUXCEHiehnMayDvP/0oMna3Sb8R+HZ1eIDWHJg7mCuCN1R2H007Tc9njp9C7sskFuKt6yGSL4VJpSnYvvkBc2stAKAeQGLDlPT8o0gw18bvodwwblcvK/vmKtt8QY1n/AiIWE6YDZpcZWAmhsJrFpXjke5HEaPHDn68yBYudrbLXrMJgYR6B6OpTAML9/amnv7cGeMizu3tZVoRHLZHL7rTuTS02FpI62sWXrNSvIORAY38KHxopTikM1T0cTe9BUWqlX5UiohIDEcXixVn5YBI3pMcihdwARIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xai8kbwKetv+V6NFoikWp6ksYkQOQzfBmJic8vIcVWo=;
 b=gnjwb5H8GhTrP5z9wrcjmU+xSETQZA8qcL6pmK9XE6rctC2yX/sFpfN4uBHau6BpXLd6tSTlhZLxYnN7ywiMtuiN/1TV+jLJleoP7ha5wdFPSF0AFIPwmyuQP/YuCkgVVhV8dB0sARNR1Pm19/U7NGYk9D/hRR7xJg7iN+kdSVdczjiMLDjMNYrOWdPDlpauHS/GorOpeJwZ+dx3EhJlfaiMFoEt/lVPb75iAktnsIFXOT3hDR4S3DdE+IOvVlQuUclE3Jw7l2T1DGv//Qth3BxhAnl+nSmtZwUysEs+hOnlzBNl1pNwa/oPvM1+BK3rPvlgkyENFJMmbSm61JOo/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13) by ZQ0PR01MB1126.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 30 Dec
 2026 02:10:25 +0000
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b]) by ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 02:10:25 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH v1 0/3] can: Add support for the Fraunhofer IPMS CAN-CTRL
Date: Tue, 29 Dec 2026 18:10:11 -0800
Message-Id: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1205:EE_|ZQ0PR01MB1126:EE_
X-MS-Office365-Filtering-Correlation-Id: d7c517a8-a03e-483f-c6da-08df661a10c6
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|7416014|261223233116899003|18002099003|38350700014|10067099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	768cSsUQ+dXCbm5Sn9EyUn8+TvdzeRHTDn7SwPojQLhgdbKukCZVrRfYq2e8XOjxzOPzR1Og6nhOFUouKKGvx5wTUkFMNMF5gTP/qZTZNl/alvZund+6q/XowrSmEXvgcIBQ4EiRRiM0kc0crXMSuLVhJOlPE2X2iiNAVoS70ZopKaQ4ymwVP7RexO1/ZeMijBzvPFFO/W1E/D/qQRURkecHqWluq1iGWBCJrBLzR55bpV+1NN01IwaHnXx+ykzlo/u1rj/WnKurrJyHhJ5KvVsEEynCClSh4Q9ZVr/EQ5NEZijnD2LAq3QYcr9X1dz/SVl+9AXjlD+o+c4/VjePOtzzM25PLStE7tk8zvGijFlS2KyOFx5qrRP6gvFmSML+lph3oSuRLaDV7eYh4FwQFB587tYVJr8EgG15lOQqO/nWGmMXynNUKPuknwaZs1vSxkrEzFDrxARTpdXYNwOD3Dh2JBiIa35lQhfUvR7Uyx34GMwVMYt6Bwf+QqTimg5tb7kNc7Hw/VK8k4GXVDX0SHMmKKQZT9FRRnVkGwZVLJaCryxEfVMPYO+18N/h2f3r
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(7416014)(261223233116899003)(18002099003)(38350700014)(10067099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Bvrqqp/9H5DIMSGxgb6MfgS+AGEPu7JInz/qIq2cr/Hhs4VPc7haxPCwtKn8?=
 =?us-ascii?Q?0m+IiSxM+T5j7Niq6Eni0p/Lc+Fk57Uc115QkiBQ9e3BnKRXAuoh7NkggcQl?=
 =?us-ascii?Q?k17snsbdTyRHyPtoHrke+ai/NOL6691bdNwJP2bpLh2BohJ1sAzX+ndSnZ5/?=
 =?us-ascii?Q?sg2vAb8Jxiuu5Ij2pNhB6ThNH5T8l+D0j74nd8b43NSIMQAmBg+IXEBwdzJh?=
 =?us-ascii?Q?SS/H9CAvKAuQG79Iy1eFYgMcgT64NAoo45gw1RchIJtvVFsWillAu4YN1NyV?=
 =?us-ascii?Q?s8dPDd8A3vHxO4bo+97+BA4k0b3kTVCGoMS42KRbxeXLyHTQsq79tDcQ4wx2?=
 =?us-ascii?Q?tetZzTrkq729agTIUl6ogvzomyHX1m0TBS1x86ZSt/FQDCC9ctbmFU8Z22a8?=
 =?us-ascii?Q?zgpLYoZXnLqLzSLxj1yt7ZuY7kAdVOoXApsLKJOCgHW59AmjvgTzQOdjB2oF?=
 =?us-ascii?Q?GMdvmQ3Gz6U81OpftEVt+5sY5dDBm44vzhWnwR523lT+z35LgdZH/brxLO+e?=
 =?us-ascii?Q?TKxkj3Z8IXgkZkLwLwath4JJHjauK0JzHQYO7mZ/32VBE3WkFOZU4RROBOGx?=
 =?us-ascii?Q?EmfDShsfJvy/xP4tCIGUieABH/4MNL6Yy18UWWcro4sZYj7uj4glGHG+2KNy?=
 =?us-ascii?Q?EA3C05eJS0T2aRtzvl9MkKhH4HoSVYoMO5mzSleVl1yOc9XbylgZFr+isx+e?=
 =?us-ascii?Q?CeqN2cjFNZh5+PLtcremhFIZukrtutAaErBZkPwb1d6dbdXwwt7ZFCz64NAR?=
 =?us-ascii?Q?/ikehElPp5XYyld8XzW+dEzoSt9BZZoxhJuCQymHEbPLC/3pL1AUD8aaxwIQ?=
 =?us-ascii?Q?bAepfqd9PEoGvIB2dkBZ0Vwg4NX9Hujf0yeoFLghHUF0eTbiCm87Qqv2a1Ub?=
 =?us-ascii?Q?XN6l9yDP8eIQ3cFdifALP/7WD/ClRWkbpr3wJ4lRFQdRkp1StS88+hznkUJh?=
 =?us-ascii?Q?DO0muRRv4DawDvXS5urfwj+R8mJODT7kJYqlguGi1EKNsAJrprRDsWyEPxkA?=
 =?us-ascii?Q?sQbHsfzHaLujGu92pRAEroRUNoiM62GZ3qrAIWLkvotLqynHTvZKxuCy+wyr?=
 =?us-ascii?Q?EF5mqIxoQAQAaERjZBLVSANNQvtuGwjeQsuLEFb1x3ytkpsMS8QDDTkCPIR/?=
 =?us-ascii?Q?j9qUR6gjUqgsHkH9geJcVp+B/NSP1zOAK1O/aoFTFlUr5Q0hq0kYcQseOhz0?=
 =?us-ascii?Q?kMJflJmB1dTvztcQVyJ4JSviuL2p2f75cAPKCeX7gJLXe/2yK0vUQShzvAEX?=
 =?us-ascii?Q?Bfn3IO70txiCRtWVeYVdHC7cffmAqp7RyMZWaiW9pEnmPjJYfYUCe+Nv/Z6a?=
 =?us-ascii?Q?ZGq1TzWtnBQI2R8chjdUWpwWQyzV5+Heez52Oh0jW1aM/moyWPjBTkdsZR4S?=
 =?us-ascii?Q?0Sod/UN6ZGNyV2X5zPh2a2bLsBlIJYf5rh+yzzJaHHQPbu++r1G25igoZG43?=
 =?us-ascii?Q?F/AkYPbZI5jyvS8QyfCCqTTelelDcghZcDRDWe+VR/3fF4mgWFzojRiqvdtw?=
 =?us-ascii?Q?4b8Y6kUp3DhKVAyqG0/K68XWabZ2nEA9bWw4D/93/Tb+9lYScCxTo2iQ50om?=
 =?us-ascii?Q?OIio2mPTeP9EbfpSXKlSO6Jymk+pJRVLZ2XH6dtKjzFz6CG8ex0VIlvBu8Pc?=
 =?us-ascii?Q?DPYPe/WSJk2R5a3BiTcohdVi37klLI8S83OPJ9D6Upp+OISC909lqcOwiTTy?=
 =?us-ascii?Q?bm5CHxm4CR1e2t0nOJXRYKplNwNu+3Vugfy1Z8M7yEvLxKzvf/yGidopKJu0?=
 =?us-ascii?Q?mU2x8/KtzZU69V+Vwk2Tuw+R8Pph6HOtmV/trASCqzCfD5P9bzI8?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7c517a8-a03e-483f-c6da-08df661a10c6
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:10:25.0220
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GMggjRpC69V7KWI67OqFOpvw7IJ7WGBj0zLfEFGMIuBiR7ZUzIDvNNJJ6Thjkg5r89rXQzSGR0a8FzMu/jOMNquP2Cw7f+JQswhmdVIG/92ip5s2JOV5hBPY9cxjKXhL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1126

This series adds a driver and the device tree binding for the CAN-CTRL
IP core of Fraunhofer IPMS, as used by the StarFive JHB100 SoC.

The IP core supports classical CAN, CAN FD and CAN XL. CAN XL is not
enabled on the JHB100, so the driver supports classical CAN and CAN FD
only. Transmitter delay compensation, loopback, listen-only and bus
error reporting are supported as well.

Changhuang Liang (3):
  dt-bindings: vendor-prefixes: Add Fraunhofer IPMS
  dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL
  can: ipms_can: Add driver for the Fraunhofer IPMS CAN-CTRL IP core

 .../devicetree/bindings/net/can/ipms,can.yaml |   84 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 MAINTAINERS                                   |    7 +
 drivers/net/can/Kconfig                       |    1 +
 drivers/net/can/Makefile                      |    1 +
 drivers/net/can/ipms_can/Kconfig              |   17 +
 drivers/net/can/ipms_can/Makefile             |    5 +
 drivers/net/can/ipms_can/ipms_can.c           | 1518 +++++++++++++++++
 8 files changed, 1635 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/can/ipms,can.yaml
 create mode 100644 drivers/net/can/ipms_can/Kconfig
 create mode 100644 drivers/net/can/ipms_can/Makefile
 create mode 100644 drivers/net/can/ipms_can/ipms_can.c

--
2.25.1
