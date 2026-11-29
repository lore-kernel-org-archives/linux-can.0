Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960549;
	b=l5c9qbvu+qW+q6S8l8xFYl46XTKK3qXkKdoRz/0Ljk/V+EQnHdu191/WJOkVZ8azDCKt
	 acRzfVDOnwcP9SGKlpIR/ey3xf7yoE1Fe8C1jMlNRdNjHActEicAFwC7UtIhF0uE5HuzP
	 L88H09UokxgJHWj7P8WSth9LoBBpPwtEVD8XyHJwG8qzmubG496JcA5u6CFgENKYEBUxA
	 G139u7HSSKt7kOTw4kk0Y1KxgBRWkAumwX5Lt6aOBj25WW0/EjwjMDUY7Aal0dIuVAaCQ
	 18iuahSsBQCeYE8iSJngm2XhzBXEvHxZBc9KTo2lATVFeWUznLucyFppe6Xxi6aI5Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960549;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=BhKS/4lLyXfG6Rv82ykgWtFexa+df/Sc4TyqD/nUtG4=;
	b=zLWoRpJ0ztU9AcqGJmHq1ZPltDs4pVGzZ8YqS3iHQiYixaSWmJEoMRKSaKK7F/Q77Cle
	 eiUn/EEHOvJrzi0hTyo01OLiM48o69C9nUOkvj+4Lz1QjScaPQVLdJq9xm6F7OqlxXe9V
	 22VciAGIQbRD0ZkNQFLspF7N9XKp/r/jHlXWym5/11N3yX+Mj79H0Q+PzKsudfN2vvIdK
	 7gNMS6cbQc+fMCRpl/wwqzIPl9FmKxm0wptc/d2VCGBdxh0Yy0nVT+58jSwXZHsSOveMS
	 f/sXiMmp75vtqfLalx1GgIVqu6n8AzqOkEJTyVRP+fqzQwjD9a8a0E/G9osEONgGBvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qmh8FafR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010022.outbound.protection.outlook.com [52.103.2.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B3606A31C;
	Sun, 29 Nov 2026 13:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qmh8FafR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nrCeVmYNoFiciOrYXQBl/M/FEYNdcvqB+ODB3A9U8UD1QmeVJ3AZ1G9Zivd4aYwgxXdCYrdFJ+a24tCjXzBayDXg6DBhJ+I023HmeiB1jKltzDq1uveS8+eTtli4aet9CIctCEVDdmC0BktAKTm7+JOAuNNzwZiCFRSG3eY1A+gF5671UkmUg5WnPx8E8f2bAIiRw4TdlgKMM/aPyAXQqz/vOy9TQJBbS8qtSRCnxcV/QzfxQYyuZ+1SSsl9t0gSnr8q0++t55AalqKmgvysiL1U7FPRZ1KThWD/ey2FKkh5PGDBqmi5vRwBatTG09xwsO3YY201Qkdj1xpZ3SiA0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BhKS/4lLyXfG6Rv82ykgWtFexa+df/Sc4TyqD/nUtG4=;
 b=Zog+6kBhV580hIPOvSvYVP7ZVdX9n7Rel87/WZrWpKPu9sqQnj0j5s4QAyhOSVq9wlXX3qEd3T/3yReqI5h+7iZvGaShprXU2s8wks1xRDFtm77znp1hkCQXpzmQ7VybKWcELSSa9/vw0lyakcYfBVba+Kb42br7uh+6YWF3rDZ+wV8+L/mTE+g0OCEsE7KOjmLexUYnBz2Ph3X3Fcf6INM64+thWTiip73EPtX3pw8DrRlKlGm3OAxNinDJT/6JiRFgPvF39RQiGQv/DGLoPPGSeYT6gA+UAxE8RZNWNKgPlAFsgPO7dQHAXPtPltwFsD9dxdgLbE6Ea4XvDHJWoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BhKS/4lLyXfG6Rv82ykgWtFexa+df/Sc4TyqD/nUtG4=;
 b=qmh8FafROoqjHhmu9nsHo7RME9KLUxpNqS903SL/UrHUOq01KKNmSH6RtzHo2KAETUKbC15w49keKcJQs23J7bZRFQvuUSFP5mtrLSMOYUePFc/C/1G+ChJfsHuPFULiBqZ00YYTYvaF5h+7fyBKE/yg5yZk8IPHLbntJs5XCYOo5jE8//53ewBYZg9dxpanoX0TYa/a3Yr/FGvOLXVjIDU7M5fBJK2Xv/QPQCdHEjRsA5ElSgIXwZjbMFMGc8fU68xYtOkAnlgJE6Df5loooNfOznSNiqNBfVg4ZJ5RvMNxKZJsSFZebPZTUe080dtCZmYF7iPFEwBtS5+0nMx2FQ==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by DM4PR19MB7954.namprd19.prod.outlook.com
 (2603:10b6:8:18b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:55:48 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:55:48 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Sun, 29 Nov 2026 21:53:58 +0800
Message-ID:
 <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
Subject: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0 controller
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
X-Microsoft-Original-Message-ID: <20261129-k1-can0-v1-0-liucj1228@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: f518822c-1569-44be-96b7-08df4e20788c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|6090799003|37011999003|15080799012|19110799012|8060799015|4140399003|24021099003|51005399006|25010399006|26104999009|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?zD1SLOmvm0iS62ygAUvPv/mbKE68X51iSUn5z8AkS5421cYzCLwDtit0Gfds?=
 =?us-ascii?Q?THyM/dKdAmmqJWqLeFG/cV+BN9ESotYFbOinpvzxO8ca8u1tG1hbedZpj94Q?=
 =?us-ascii?Q?iuE3JCFXETVHiGrF3ww8M4dF58Ip50PbGtrQx1CgpO5R2KEHI5ZWef0Qo5s4?=
 =?us-ascii?Q?Jd+fNZFlKuGo8rZHtMHyyAyogoBJlW1DFVE/KRgxg+DpTdVKJM1O8VbJM/Vz?=
 =?us-ascii?Q?KQhRZ/ALHG5hKJC7a/ulE9wKu2Q9R66olbIsbBLveTMmDM8+gaHCqZkb10O+?=
 =?us-ascii?Q?ZSsFDg5fEz1hlZQq4g7UEH4hP4+D0jQdZDi6TTD3DkFaTFI0NrVMY/oS4PkC?=
 =?us-ascii?Q?5Fm4aU6SAG/0jbREFL0NFK2Vssb8Izxzt0AwQeQ2LhFq/o4b/cmBslodyVro?=
 =?us-ascii?Q?la6CE+bo03BBeXT8+y5ALPMgQS5hfGFgD10zrsOe89KMar/BjKhNGj3M/+Zb?=
 =?us-ascii?Q?TYNqAUFADlHgMszkAa3B1X5WImt5cIE5kUBnINUkYOHtxuWKKDJYsRPw/GF8?=
 =?us-ascii?Q?nVTZ0lARFk3yYkH5qWsdBHdQt8gWezE4Euaajebnxlf3lgtsDwWehaisfIub?=
 =?us-ascii?Q?nywcxLXr9W9y4dZAjuFhfJTudoqY/CDMwlxsDCPTw316mKgEVU465lMX0rzh?=
 =?us-ascii?Q?SpXH8csNUQdyI6nHmQOPBngEgQQLMXMl7BwlvYwNzcL1K+e4qPnyGAXMg5IP?=
 =?us-ascii?Q?Lm1U5n6TjZOqLHeYgZyhcHWwK1U4AYqrfg53y89i+SXtKmYD9vDvcfVVS2EN?=
 =?us-ascii?Q?rjYgpDEAgmXMdN24MFABapS67AuMOXRkvPlKy2SDZ7EfBtiMCkwBtbHF5acd?=
 =?us-ascii?Q?RWU1h3L+XU+7L02RSD1bYXoGakKRvnXSJZwYfZqoVbpXZKrLG2qAxGq62/qc?=
 =?us-ascii?Q?8+kCDZHmaFqZx+IxmlnIUQEURJDsvwpEexRKIefjb2UkqxSzLvmek/J7CfwW?=
 =?us-ascii?Q?lIvEIQ0kDnrShff1wMQ4O8u3yP9LuaiGFnVakefQNN6XkK7LzEanhrPzXFpY?=
 =?us-ascii?Q?3erT?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?do1xXBImTzWJ8X28yePi8awAw6nkQBh0XIrmHvbJcPSO7n3FnKTIuhWrSxSe?=
 =?us-ascii?Q?Em9M0n0y1Ct5C4lUKlV36B83Y/GEudFPlcs/9TF8MUg8bxhLDGSufz600Rmm?=
 =?us-ascii?Q?Br3rRa2sGPMibZNC8A5uOqZnmLnBkK52qPK66HS22CLybLXHVBuk+rWat2eu?=
 =?us-ascii?Q?f3+HsNCkouPPH8UNlyfyj5jYQr3Xdr6xT4gJRcEfXAc+pGhLvZp40nWJXlgK?=
 =?us-ascii?Q?9voE7OMjAYI84IiwDiDnJdfaVqvDEpYhTIht2jxkJ9tgqd/3QVo35MtGL0w8?=
 =?us-ascii?Q?NVNIb/suCHCUJVmGySw4vGXFLVIAJevAKkKpZo55hXJkiQtdqILph2p3EeDz?=
 =?us-ascii?Q?8dnv7BQ7ZTJEy4UywjEWi3kT3U6Aua4pupu7doCNr9R2MGoUdOlvG1aBQd47?=
 =?us-ascii?Q?dDhM6muIyVFOlbjUJce5FaWh3Py0suPEwpOqA6tw2hhEqG6/xpOd4IiJsWIt?=
 =?us-ascii?Q?7lWL67LQMpuk3yM7Ayio4nipu/t3eZhdglQhF92bzFgUIhFIJBZuSkIXt/FG?=
 =?us-ascii?Q?APMTQpAiqG0+kMJXfllZ6XBg9kjBaIACnqpn80KcKAWgnDdzy0GaZLB0EkWO?=
 =?us-ascii?Q?huqJnFSWT5S7hcJP5SFQiCVvPU1Rr9R3uqw+hU8KrUEaL8N3iSSuYjSKBbZ6?=
 =?us-ascii?Q?4DJUncN1arZcFwUc/omauuLAOVGA2qymTTMGphPsCcfFHQTeOUvjN0xlIlt9?=
 =?us-ascii?Q?j4ebZP7Olte6YdKxn9w3Pk3kvt4RwU750CVYhLjJRAvgdbp0FbSIJcqq3hYi?=
 =?us-ascii?Q?CdoTHZ1WU6SVbx77uGl/EGGxTWPXJDQZAbrgr8V+gH1im4dtsYzk8ATDcpmt?=
 =?us-ascii?Q?1e/K1YHdVJpsjTd8klmfn85DMCtf1GHSaDDPF9iInW01i79osv+FrO1MW9Xg?=
 =?us-ascii?Q?AucfLuN1ti92NzDMiGINMKRiRQKoKM5DSarapLMS32RKTtY1W08a6bH+srNj?=
 =?us-ascii?Q?frCmNpSPh7lLnF/Bjb3ENJ2hwcBFCqY9zx5IulO4PrNGsUu/uHkmuXMnEgrJ?=
 =?us-ascii?Q?f1ANZyREl4gmq4Fo72fdyUmZhb3OtVphquZBUto0MkeZMrjFybM/KOts/2Sl?=
 =?us-ascii?Q?E18ii57FIWdJmkQ33Yl0dZxjL/OD+5EvFKMigtKXlvOWoB94eqeu2BN0K6vf?=
 =?us-ascii?Q?6i/GiVbpPEPEIGL98KHUSGPOWKGDnjnnovf3zuRz8eflyRlgaiiOuFfhdIqr?=
 =?us-ascii?Q?cDoOpua8tvXgWg6txR0MSIove/XyC4bMAhd4OkIopOzvfQlbFFRCqgwKaXfp?=
 =?us-ascii?Q?vf7SuwuarF/NltypQAVjSJU4xk1FYdOMOzcnBneKkaZ0xDD7BuJYzVoSaoOK?=
 =?us-ascii?Q?+TfXLNm5YTVZncS8rW4/4FiL6YyXoSlanO46lYtqkTSh8JpSLhiaqnvSlCgy?=
 =?us-ascii?Q?/paqbZ8NM3kEFuflQtK4zqSbxJKhbn0+jpvz53teeGMdr/TVAg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f518822c-1569-44be-96b7-08df4e20788c
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:55:47.9341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB7954

This series adds the interrupt-driven application processor CAN0 on
SpacemiT K1. The binding describes its clocks and reset. The driver
initializes the ECC RAM with 32-bit writes and uses FlexCAN's existing
CAN FD mailbox and interrupt paths. The SoC DTS change is separate.

An earlier version of the CAN0 path on Orange Pi RV2 received
4,617,536 of 4,617,536 frames from a ZLG USBCANFD-200U during a
900-second run at 1 Mbit/s arbitration and 5 Mbit/s data rate with
64-byte BRS frames. This measurement predates the present can-next
rebase and the change making reset acquisition mandatory for K1.

Codex assisted with the changes, commit messages and local validation.
Gemini Carbon High reviewed an earlier implementation.

Liu Changjie (3):
  dt-bindings: can: flexcan: document the SpacemiT K1 controller
  can: flexcan: support 32-bit writes when initializing ECC RAM
  can: flexcan: add support for SpacemiT K1 CAN0

 .../bindings/net/can/fsl,flexcan.yaml         | 21 ++++++++++-
 drivers/net/can/flexcan/flexcan-core.c        | 36 +++++++++++++++++--
 drivers/net/can/flexcan/flexcan.h             |  3 ++
 3 files changed, 57 insertions(+), 3 deletions(-)


base-commit: 573af801552999954caa8347e4490b04cf4763f0
