Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960554;
	b=K090V1+SEXhygdbb8U0jG5PPqikkPnMRpJwSahW+0lhJTHTkBEVp+2cBlJ1esaU8zH2B
	 +fXVMfF4U6sxPxNUEpZ2HWvt1PlmwWHnZBp7sWXsBRe7DxZKz8JSpsv53G+ipBV0k83Ua
	 2dMzZro7GgAJ1pG0HOUPNWpKQaKlRnK+7BSuTrOpYmV2j2Wocgm2jjsKuAEvlos3YTeSi
	 CwcV64pj/9IdVfzREJyBCoKo+YchXttKCTnFPUUKlbtGHBzg8FQeS7UTzEMMJifEWTYMl
	 vI0Gf1s5/Zv3/nAE8elRGyTufDoQfTs4HPCWP015k6s8CVDth1fML8qrEe7CVoMpsVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960554;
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
	bh=mVUq7KNZ6muLIYnH1M43Mg5NF1MIATISAWaMFj8nk/I=;
	b=v0vICfQdvYbN6RVHh0ZEGOvvwPokiU//MDpGE0FUcvqMwWJOCn1e5OOhIWL3y1SyBugf
	 OcW3e5QXtvE6BeIJa9+m5btx6Ndy2M2yhoh6m7FdqnNjAK5vKQU5mu+tO/ymD1x0el1Xv
	 QBL35WezXpfB/QrW8Gk4jj3iZcx70FAu++Gf/hiYcuxpVKk8QvFHcwln4B43MeRakOJ9N
	 lK5iLw7p+21FB46Y7txpd73VKsdqDcJSrY1zBcprLyfSFMlShAbbE56W1rBKg89TYMvPv
	 NkE69LqeUsxDaCjSudrEcoZrzrllSiVSwW4UlvE+QzM3pfZ1mLFMc3jsewkzLVjfpgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gSx0XCUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.42
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013042.outbound.protection.outlook.com [52.103.14.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4961606A323;
	Sun, 29 Nov 2026 13:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4961606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gSx0XCUt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ORlD6dAONn1Ma+BP7XQ0Zo7ECyX2wnG67dzwYM+FZh8KGZZ4sNvZDLIRBknjVhMnS9P/Ntd0LBzbxmErMrm2Bvy+WkJZsdPPf0qaUVWwMMihKnRTnL02oXO8/HMnhZojzHCLcvfKolrB2x/yXi/7qrpmsrEvv0J7gRqD00Naw7i/c8mUOlHKQwgynWCK3wweYfdOoSyQpz8XQirbm8OQgFVDvOXG+e6AMSDVHXdwOmzmPIFLGAbjm0xecbtXvx4EXlbS5cXvLWoXrrEhhNb2EpsN3WKfaGDkLeBDGIyHiS0JmA5ailI5Z7Ke66GBsb51dRgBSAZLY1MXpvdBHIjXqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mVUq7KNZ6muLIYnH1M43Mg5NF1MIATISAWaMFj8nk/I=;
 b=jIFYhT8kbHcDCW4YG9QUFYO1lGmJr7hplvMQksg1Z2Q+82j73XJndCHtbcTGeaj0VwwN9OUotXbx78HGNYJkC/lHoPFRxkUIpjhPeezwLAKVkEtHwGNz6peHKHoH72xqvabAbrrNvDROtbbf/MeGbAaz25avL58HAZUGpFf4VXsD1oZ9cynut7LMm9k7QIKxhLUKWRoU4WCpHdfHcyXzBBqFYYf8vGttwGYOmMox8OjoTlJbL1RQV3aJqp2vmG0FFa2fOPK6thRy/QLmQAamPgRP0ecub+LzTo7e3VxeCrsO4Aid1zQqXPsIZ4ruICJl4xXvI7bHlKnfpkDhtGn5zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVUq7KNZ6muLIYnH1M43Mg5NF1MIATISAWaMFj8nk/I=;
 b=gSx0XCUtMGALtfVNe/VyoMkPhAlcyK4Rse9KifW9AYezReYW5CWP9xdoEmZAWnm1i+qnsnt7UjiY3OorPjMrRe8wKW3d1GHD55i61ourfuJNxEJkCLmjLeYeI/YOFsi2KYM4Y4QMzfWxqq56cNYXTdKDo/laWfkG+4owPJYa4Zx32J9bXY+lJwENf5puOWJ35Dk8LDdACSqdnNvvsAY2w207qq/0WRawf2NA8XtODXt2SBWDLJu1/CyfUqa4BzVEBiAM3vyLSLbUPlUomsw9q/o4CbusVHASXlGqJ9DWWK3vEAdFbUo5d9nxQoL1XhtaxUwG95Vh9itr0BWzcE2EdA==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by DM4PR19MB7954.namprd19.prod.outlook.com
 (2603:10b6:8:18b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:55:52 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:55:52 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Sun, 29 Nov 2026 21:20:28 +0800
Message-ID:
 <CH5PR19MB99715661A6B795896AA15DFBD8AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
References: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
Subject: [PATCH can-next v1 1/3] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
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
X-Microsoft-Original-Message-ID: <20261129-k1-can0-v1-1-liucj1228@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: addf2560-64b8-4a56-0f9e-08df4e207b09
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|6090799003|37011999003|15080799012|19110799012|8060799015|24021099003|51005399006|25010399006|26104999009|440099028|3412199025|10035399007|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?c3uvVAlQR/VGKruhLzvRdrXrHqyirL2nUDswFM3+ylTvXgdrrsvSp1fjdabH?=
 =?us-ascii?Q?+kmkq4jJdXfIMH+YtlAbYT+L19hTJsuMYQr/LAj1DHDv1lPR3Kyq3IZePqS9?=
 =?us-ascii?Q?Y8gMBbtYCVxhTYRoHr4Cu2jIvUXjGIFDYg3lmn6kgZQ9CWwAR9uMW2plCwu0?=
 =?us-ascii?Q?klfBYZDzXOjDaFo3nxWy5vjZ4QGzAumwVw7Fqr6Z3ibKg4QqI0n3ESjECv9H?=
 =?us-ascii?Q?orSY2bQ0lqUIsKDfg7OtAzo4BUWSR9a63KfPO4l8tzmmK8Pz3HCW0sGATXOs?=
 =?us-ascii?Q?jrhofNG5atLEmC3AWkh8rBFi21AWv8+Lf6yVXs8cWpbNAeH1U8/B9lxIBhIN?=
 =?us-ascii?Q?pYUd4fqnZBy1xiwlX8WKxyhhsVDkoi5oxBXO66BYYLNBJHwx7QH9fYz0Nwob?=
 =?us-ascii?Q?T8YHQRUdOdGlqyExIMVAAVF4iBs9dg344UpdICf72LkUn2hgn5cCCbkKnARA?=
 =?us-ascii?Q?BmAqc506/t8yt4gsVu9qkAGCzz4LGvhBcWvCrrI+f2xK3MOJTy/3+g4tJUWq?=
 =?us-ascii?Q?pqCROYTR7N4ppITpvod/boZ7jcQpsp2NsMU3kdnLBMbG/S6fd23G643PQR/a?=
 =?us-ascii?Q?+qsBDs1umAu92/jU+ETwX4IrBfdRxoHzyLghmLqn9xInb2EARECdQKY0tYwM?=
 =?us-ascii?Q?b4Gqv2niYx7Ke8qFI7EUhqos/412RgyjLdvQl1Wx3FUx2ZZ3gEBYnyGi99zk?=
 =?us-ascii?Q?0NCRRxG+ttzf9oL3xvNepvBfQAxBOdPzk1BJ3nelLdYLZzKDK1Dsn+MPlviG?=
 =?us-ascii?Q?gmTph4Lsj6NaX6esG4jVzmWU0MtXQfPIvYPfoHflx4UtCExHwpkGRsV+k1QC?=
 =?us-ascii?Q?6tQI8jKwwGXtD64G9QBSAcwd8pV4gDekLSkLeI1aK5cZmPvy8CxC15JEoOMz?=
 =?us-ascii?Q?sXAQDK7C951FJaXdBSMU/FnxMhnWK8AjYWbxd4adnEDnIzrquW7ttwFV7/kf?=
 =?us-ascii?Q?kdNzQtM4j8rTdtVadWrKjZjCOi7I4wo8x8QbqFBTSoA=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cZE1hNqXvU5sI6sgckn/PBdSFXMmRyxs1ulOKPH7ICEGsNLn8NaLRN5soXnP?=
 =?us-ascii?Q?UQ4L+fgAQNzLa/5R3MIAQhGJxpC/rwx/bqUn0Ifw1fokxAXxxUnOrS2x9gqK?=
 =?us-ascii?Q?d/Yy3RS85w+RIpvkC54Dp8wz5bixx3RvMEnxEy/rCj7GkFVuxQXuMtdypS4f?=
 =?us-ascii?Q?r75TA2mD3xjsv8ibfJkwhZiNsLA1UogzarCzY3UpXzmD5Xl/AtCw6qDr5nfu?=
 =?us-ascii?Q?GEzSzq6JImkChFfo8l+ds0zE3SlgTC09fjqS339rhL/zNbEml8y64m2fZN7O?=
 =?us-ascii?Q?wTkSCwtXY6nYK0iTZiN2qmHGjTSoqMq2z39VJlNmNqcedSZAkh2RaWRks6r/?=
 =?us-ascii?Q?xE24iEiHXNh0MTwqUltCn31AikzunKxP8JGOUhbIT96bQNLdS0PCBRB6jFFM?=
 =?us-ascii?Q?kXUD2MLKjwTPQs7r2nmyuGb9xoMNUrvlyG7o/+tYdDeSfpcd+ywu4RBpLN0q?=
 =?us-ascii?Q?CYuUt2qRQu6vZ7Z8GDoJmrU+84S+8plbe90/ijtXoNZ4OKzkxKOHm4s7fNXd?=
 =?us-ascii?Q?og7yxIaIEWQBKZOGxHzTDV54ptQxllWuhVwugcnCVjDe74bvmIKM5B7k9nks?=
 =?us-ascii?Q?P4UrOAl+7/9SRZTpP/8Izl/9s/Yqn78B5ReHnyJvmWTVZbYMo9hjfPJLysJJ?=
 =?us-ascii?Q?z+UWYLt9sC+GvhH3kZmatU0uj3xGLxSgE/7Wg1IfVQmAl/BTm5kql0T/F18Q?=
 =?us-ascii?Q?t2usB5QicJEOxXoiT6Y9fNNXbRrn4F3Q1fi5s2UWuR8nopok5y8mCT6tgVGz?=
 =?us-ascii?Q?Ab0G8bO3+UtX4v8qMq13FYYweDRD8ITi0e2d+o+ykWDohPfg0OQ9WvOo3IA8?=
 =?us-ascii?Q?pkqpTtGQxJ2cIWTZHW9FCGcFmVvCOPn7BEweXmXCJBCcZm2X7ZBc2Z+tnFqv?=
 =?us-ascii?Q?6YHAA8Ns2whp69SfNzjrkCsFCMnWXXDkGYxsMBrmLTy5mnVeCDAxQGtE7lxa?=
 =?us-ascii?Q?dchuPNW82N0Qs/byrq/2Q6LmHI7hKKHcIQ13gLDynfwwMFt8Frip239fBYVQ?=
 =?us-ascii?Q?WBLhu4KyiZTp0Bdz3ZkiFohtLDbmsl4otGxl0xgeBugdA681JJC+waNs/TG0?=
 =?us-ascii?Q?84WfhWcZe/BDuUroH6zXuN0zv+gNOCCcpQ1iHE6Zm19SQYavlkXfoR+ayNR9?=
 =?us-ascii?Q?ljZQVZBA5mSV2D8jpUHbIcm6X4d5mIY5cgM2PC9w+4fCIg65M15cKKyop3X0?=
 =?us-ascii?Q?7nBMKjgiLNC+M6NzJWKPtQwCEhetQrBZbdy5y6pd5KCrZmpO+eEFmf4Fsfuy?=
 =?us-ascii?Q?J8ZPqXQCDjbG7XsPPb4Yh0AVMQ5EXCXvJZQ81yrEbDa0rBBv32fN5B/3ToWx?=
 =?us-ascii?Q?WU97jLmSBu9A1f9CFRqnHNKhAwplZgFkW4+tjPprjIb2JFvYxNW5YrO2crdI?=
 =?us-ascii?Q?QRYFoM7wtJ5qF6ZQmv4yGvb+PpesZHDO9kbS7Gipm50tmk3E/w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: addf2560-64b8-4a56-0f9e-08df4e207b09
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:55:52.1119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB7954

The APB clock controller on K1 gates the CAN0 register and protocol clocks
independently. A nonzero clock-frequency makes flexcan_probe() skip both
clock lookups, leaving the driver unable to enable either clock.

Require both clocks and the reset line for the K1 controller.

Signed-off-by: Liu Changjie <liucj1228@outlook.com>
---
 .../bindings/net/can/fsl,flexcan.yaml         | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index f81d56f7c..081237128 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -5,7 +5,7 @@ $id: http://devicetree.org/schemas/net/can/fsl,flexcan.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title:
-  Flexcan CAN controller on Freescale's ARM and PowerPC system-on-a-chip (SOC).
+  FlexCAN CAN controller
 
 maintainers:
   - Marc Kleine-Budde <mkl@pengutronix.de>
@@ -26,6 +26,7 @@ properties:
           - fsl,ls1021ar2-flexcan
           - fsl,lx2160ar1-flexcan
           - nxp,s32g2-flexcan
+          - spacemit,k1-flexcan
       - items:
           - enum:
               - fsl,imx53-flexcan
@@ -75,6 +76,9 @@ properties:
       boot loader. This property should only be used the used operating system
       doesn't support the clocks and clock-names property.
 
+  resets:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
@@ -152,6 +156,21 @@ required:
 
 allOf:
   - $ref: can-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: spacemit,k1-flexcan
+    then:
+      properties:
+        clock-frequency: false
+      required:
+        - resets
+        - clocks
+        - clock-names
+    else:
+      properties:
+        resets: false
   - if:
       properties:
         compatible:
