Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960558;
	b=RDghjNnbUWJZTWQYtnt8pP6ZF36Yg37HL9whgOxYUQKF6Jy6YqlWQcDru3L6KP6AOANq
	 ftP/WzkKWYQIpIVfTrjUcW4FbCA6ZVC+QRfhPm1+tXBx6hw6dDs6YwaPQb09zOqJ0v4P9
	 rIWxbLv022c1w0yRkgM95mmlxrHRD2BRIcyqiraiY2b3HawNOPmb8BMOzamcJ/l46gc7B
	 4bCTRY/ZNtv3U5x5ykOJpRDhHjo/gpG9JfQxtXy2bzfg53Fs3Uw3yG0ruzHnSiQwHStmo
	 4+NAu7naj73xioQZ6zQfNXNK3LlcLTBjEz7nK2UGh72aG235tvR5bVSbJcAA6A6Sqww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960558;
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
	bh=ZWZahfVEZmNi6aXxoM7Oi7wpHo3WGtq2aoewd5cMmqc=;
	b=Lkfwqdi+UcuDnXg37Fv4caHcXYvUBQJ879MooywHIVeY1y7oYpAfPHMSqvt88ACizclS
	 DLaV316+ls6WaVS0gLANw1XBYQasVh+cqWzllwF4+zKOuyBsYoOUdJJ7mhc+KsnXJs9SI
	 EVFHGxe3kpwT2YmED1qlD+q5Erj6bjplHUe2UfGQkAkMbUHVt5t8KitSz017xjqmQRPK7
	 DaOOIt8bTJhuUVndyqhb55xZjO7NdGW69Qfuet4orPIJVMxxUPqRccweuPz+bZP4Lc3Ak
	 AkQGcFP0BMLpPB8fxLReCVlz9FbOLxx56A8j32QqMc7Hdemp/rrxzuPlJixOohfCDqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="gL/FriJJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010023.outbound.protection.outlook.com [52.103.2.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90CD606A329;
	Sun, 29 Nov 2026 13:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gL/FriJJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iaPYBwaUQAVA9pxEoxy3K4SZrNI7uxGaXwfsLKAjKZpl2nT5EbnXoEBW5UsutOby7gtBV/vUI2tCyTcnsGlE2qcAKOoRQh54S3fX1eNNg9hAkXPOEwPJTmTy8p1njvttOXtc5w/jdJBXEs7GbpzXJ4f6sY3+QSA83P1SY/F+8UpdRiqI59O+hdfbaXU5j5Eopm1cWXfktIC3QWJg0Pz2VOftefKyhHaG1bE/moSI90JQ6QtQNk0i2BRil8jf3PSDfwiYgkAAeqEXJ62QEmeMdUOjcdNNJZDOvlKFRB1UtsVlLf1zf2Y8QBcHwiD8JJyTWpnFIR6agqNwNay2M4Nt5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZWZahfVEZmNi6aXxoM7Oi7wpHo3WGtq2aoewd5cMmqc=;
 b=IJZAPJdkgPR28c1HygyEbnb0h9h3mGimVQR5bShC0jP0fOVrP1/TfQ54OzV4MqNiLhbJcQZ3SBkHpFX25BD+cuOiC9F7OI3nIFg0yzUWvpYH94BKEHvO49PnQbcvLTDAFDNVbXXhKKdgQoF28O6HqWry4zfoPOdlFueEmoWamgjiqklpFQbl8UR1SyT5P+YiGiEuhPXQM1q5Zk3AOr2m85JYOwpRckyRP+Q+zYiwsyPstMwxSMIj/wYrrbkeo+f7ABvZU3k1NJnPqvqOA0ltzYwoLteea06wVpSMjqdCDsNoW3OlEkTRBz6c5DXkuGkQiFj3gfcNlAtbZ3JrjExlfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZWZahfVEZmNi6aXxoM7Oi7wpHo3WGtq2aoewd5cMmqc=;
 b=gL/FriJJ7jsBNXfrUVV5ZutiVA+SCQd3BWPasakOIoNA36Ef7Kq63l/q5HSES6oaiCz1cxNS0oU1nLCSpoUcIQVSLoT/gzSMm27Yy+el7St45FX+8KGr8KDzUUGr+FEShiK6ed5SPfIeFZhyM65QQpuCoN4uVK0ByTnA1godayGuy2c2eqahN+H8P8b/E71T2q3lTnXXo7fG5dGRLrZ5CL7HjaoNb1SGxtpW43IDS/lg1BHRdx9WaqcvkAdNhQUCXdg3kVD74lAmNXNyyzgtrD+wB99wprmZq2t3nzQfYYkpMRCyYh8yCVAoVuhKiJ5emuXKyY5zL/K7vnZH7CXSPw==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by DM4PR19MB7954.namprd19.prod.outlook.com
 (2603:10b6:8:18b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:55:56 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:55:56 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Sun, 29 Nov 2026 21:20:28 +0800
Message-ID:
 <CH5PR19MB9971564087135CA94233D2ECDBAC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
References: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
Subject: [PATCH can-next v1 2/3] can: flexcan: support 32-bit writes when
 initializing ECC RAM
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
X-Microsoft-Original-Message-ID: <20261129-k1-can0-v1-2-liucj1228@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 46d0dd0e-f1dc-4a38-aea2-08df4e207d84
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|6090799003|37011999003|15080799012|41001999006|19110799012|8060799015|24021099003|51005399006|25010399006|26104999009|440099028|3412199025|10035399007|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?GsTWG4q7SqJgRDqfcvU+2AJ6LYc7ZrYG/yPXLIGBL2+0rpxhlskyoO0zCXIf?=
 =?us-ascii?Q?wjeMAndFZi2jMKd3UFK3esEoEcuDJ3l+FOLphhuULKE4uOohG2rMrjWcxIyg?=
 =?us-ascii?Q?RHKWX9HFWm0GAhlvlWSZ59NuILAwo3WM+ZrdB07JQ3TtH9b6Yl2usb6hkWnl?=
 =?us-ascii?Q?B3Gvf3/joYaQ9RO/A3UCPHS2tEy/Ry2abSX5FGVy1A6RBTLnkFcDQD2KItsK?=
 =?us-ascii?Q?uj8fs/wIsv0bSo9Fsn51oU/hQdgqYc1tVNYWEpe9MO8WIIBkPQ97c3UMoK/2?=
 =?us-ascii?Q?kgyqNmdgICmoszWuSudIxGoBMd6tER7cOwzqznJHxkuS0bxhpOA6wA3GXZqC?=
 =?us-ascii?Q?TZg+DhFwsNPyNyULHoXfVs32JO7oPX/YgQhzoIvE2lkAahKGW7/XcF8Tf0Gi?=
 =?us-ascii?Q?mIOUp8LCWMFaXYfmZhFzq1HCwfHeWf5CEtUQQcXyIyfT5Em7VultZWk8ojWn?=
 =?us-ascii?Q?Ivuyt3oBIKgDs3RLTGMcp/y5aoR06nZlBeJ9CkCwwgFusGMrO/S7viQBJf+6?=
 =?us-ascii?Q?6S/W0ubj8EZk+8bwfVhrkhvPXF/x5UJ4ofLOz0Kc2L+ck+JLzlOM5Rb8cm2N?=
 =?us-ascii?Q?dCiHG5e0hN31yFnllR85DhWyHCemySXVofczRlRv+w300yZgChM/5+91kz/O?=
 =?us-ascii?Q?QiXq+1So2qADWk+BioSiZt1uvjIQET5jpMJCpgJYCJuP7KczQ1FEYvBELQXg?=
 =?us-ascii?Q?95L67I6fQIihGCIpsARRvUX/uXybr69Tt0jT+BzTw/F8s7aMA/0a0eemI/2z?=
 =?us-ascii?Q?sMmR7ZM07iTGoOOg0LK35gvErV9xCRO/l669a7kW4rg5wKfv3AXHFGh8qUAW?=
 =?us-ascii?Q?rS7Cz4Zk+RjKg1uJb9lb6tA6GNx81dhACH6PWMMuoPHPh2RYc8ssd/WN2G3Y?=
 =?us-ascii?Q?1KMKy4nTsUnIgeTQwnMNwYO24tqmvzfbLI5fP8TcFTXhidRnQas7s6+WhRAu?=
 =?us-ascii?Q?d/WPVGicauYFB3wGoiSTBzTAkTtvLta+eB0FwRehoFHpSNqGr7vUpolqCPMZ?=
 =?us-ascii?Q?lgBCVHsXRZGugs64QcDVwnt3wQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rvX61/eCckTLxUsj1t8yUsxTwap6Rs2qsnhJrsldInx+wwaYGRvx4ejgREhp?=
 =?us-ascii?Q?SWIKJ3iAY42542+Xq40a0J0nv/sXHjmMIg6anPrNdEDGGYf9P8Dm/LBVmL8x?=
 =?us-ascii?Q?Nn65QxU385eg3Q4+PDufeu2/hmMQ50pc3h0ByNczY4qqv9FdsJIZKmdFd6/j?=
 =?us-ascii?Q?K2gQIKK+r1UP+B/oM46FqNGavr9dOm67bWRaxzbOF7dzL3h8X6E8KO+V2qDi?=
 =?us-ascii?Q?5Q/ow1Om7Nh/mCOTe9kZ64RfrvZr6lE0KgWNvenyudx1JgpkNJPDGfJYRcos?=
 =?us-ascii?Q?xz+nteJYjOQn/dblqF9Ce+SifbOg4yC87lWQh9whv7vSaKqGOT7L9Kt2PNjz?=
 =?us-ascii?Q?DBgPrlyQuFdoEwwNSsW7BrMrmz6rVHTFVaPeTGI4n/1zpLIEsIfDxVnAOKJN?=
 =?us-ascii?Q?gCJKI8OTVF3Q6tZhPwhV3wlcOqhOjn3nh7p4APe0RNFsR4fySSaOW8Z3Imhf?=
 =?us-ascii?Q?mK8HXQccNu9IId/KgbPl+gogmFKXMBb6vDF/p+oQTgnvacHGMcV4ZQyzjqBL?=
 =?us-ascii?Q?LTvwAN7x3/GSu8QIW7rvB6RMQWru/1RJN6P/zIY0jMbRmtrY/yd38vUa0uKm?=
 =?us-ascii?Q?afuhO6n0Z2vX9/3CXpG6RBsXDmevqraspQk7bNLDHF5QmOlH8SBmiGAEjSal?=
 =?us-ascii?Q?u2UJBZocaKdqVSxrmdlmgtBeuhZndgRWZwOv7Fed21L7uVlwlenJpkMN/HU/?=
 =?us-ascii?Q?R4JVnDZ7VWy9wzly+ztTaT//GxgP+xi1TtOPi9lKMX79kTxssVsvnqA+VBCF?=
 =?us-ascii?Q?NJmoDrJuqnhEIuV6AAbuKMoCkSUAZ12IYrSSumYF9fFpiavl+6FM77qQDjcE?=
 =?us-ascii?Q?5zpF8Zt68Dc0veA4E4D2HpA84Za41A2eOol0NsWLiEcRDWUywO6TcvjSVrQz?=
 =?us-ascii?Q?PpBh6i7CLH491EZwaVA8KO3iYIS1sZYRSf03456336F1CjzHrtzZZTBycGo8?=
 =?us-ascii?Q?Jnm4QzZShstr/afay1hLJd8ge9zptkhNuiMwUVD0nXXV8pvBpTPagMK+X5SJ?=
 =?us-ascii?Q?SMKVnkaWdgzmeZ3N+0O4eyLGM/f5fQ0PsveXjEBdjsmlzVWO8gWO3MGDBnnw?=
 =?us-ascii?Q?7+g1DxUJgb/Cl8+id6zzw0+DYZ8zpA8odXR5+5zLLF8BUGBbrTRtLH9BPevL?=
 =?us-ascii?Q?/+iSp8Xy2pBk5r/TZ4mu7G8lmmon7hPGC6fkZ7lw6H7I0xbXgzn11vM7ptBN?=
 =?us-ascii?Q?oE99dtuB7AoxwdUQfl1UPCqLwhPr2I8Ha+7N8si/3OOXYjU5FvdMIFvAWicJ?=
 =?us-ascii?Q?AwzQNb03XYRtUyyhw1RrPLln0RFgCTO4Lby3BLBfhB61TnsZOHvSIdxy6Fij?=
 =?us-ascii?Q?plCJNh2WwY7Fr05YZD5DdyKpWdaGnFSnntHxU4OYbEfdjeq6J3Ibc/NFbXCA?=
 =?us-ascii?Q?J30EaFB01ncrT1Clsz90hYftg2gChOEP2H8uoYX2e/Yvl2CkTg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46d0dd0e-f1dc-4a38-aea2-08df4e207d84
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:55:56.2584
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB7954

On RV64, memset_io() uses 64-bit stores for aligned I/O ranges. The vendor
driver for the SpacemiT X1 initializes FlexCAN ECC RAM with 32-bit writes,
including the second RAM window when CAN FD is enabled.

Select the access width per device so FlexCAN can use its 32-bit register
accessor on this hardware and retain memset_io() elsewhere.

Link: https://github.com/orangepi-xunlong/linux-orangepi/blob/ae9e974d3e19f460b6397bfe8f0f1417a073ce05/drivers/net/can/flexcan/flexcan-core.c#L1382
Signed-off-by: Liu Changjie <liucj1228@outlook.com>
---
 drivers/net/can/flexcan/flexcan-core.c | 18 ++++++++++++++++--
 drivers/net/can/flexcan/flexcan.h      |  3 +++
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 86b40abe9..a05928d5e 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -292,6 +292,8 @@ struct flexcan_regs {
 };
 
 static_assert(sizeof(struct flexcan_regs) ==  0x4 * 18 + 0xfb8);
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init), sizeof(u32)));
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init_fd), sizeof(u32)));
 
 static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data = {
 	.quirks = FLEXCAN_QUIRK_BROKEN_PERR_STATE |
@@ -1354,6 +1356,18 @@ static void flexcan_set_bittiming(struct net_device *dev)
 		return flexcan_set_bittiming_ctrl(dev);
 }
 
+static void flexcan_clear_ram(const struct flexcan_priv *priv, void __iomem *addr,
+			      size_t size)
+{
+	if (!(priv->devtype_data.quirks & FLEXCAN_QUIRK_ECC_WRITE32)) {
+		memset_io(addr, 0, size);
+		return;
+	}
+
+	for (size_t offset = 0; offset < size; offset += sizeof(u32))
+		priv->write(0, addr + offset);
+}
+
 static void flexcan_ram_init(struct net_device *dev)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
@@ -1372,10 +1386,10 @@ static void flexcan_ram_init(struct net_device *dev)
 	reg_ctrl2 |= FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);
 
-	memset_io(&regs->init, 0, sizeof(regs->init));
+	flexcan_clear_ram(priv, &regs->init, sizeof(regs->init));
 
 	if (priv->can.ctrlmode & CAN_CTRLMODE_FD)
-		memset_io(&regs->init_fd, 0, sizeof(regs->init_fd));
+		flexcan_clear_ram(priv, &regs->init_fd, sizeof(regs->init_fd));
 
 	reg_ctrl2 &= ~FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);
diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 16692a250..06a7bd545 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -75,6 +75,9 @@
  */
 #define FLEXCAN_QUIRK_SECONDARY_MB_IRQ	BIT(18)
 
+/* Initialize ECC-protected RAM through 32-bit writes. */
+#define FLEXCAN_QUIRK_ECC_WRITE32 BIT(19)
+
 struct flexcan_devtype_data {
 	u32 quirks;		/* quirks needed for different IP cores */
 };
