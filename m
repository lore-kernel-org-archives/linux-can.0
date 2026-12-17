Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549631;
	b=gqk8+aOoOOnKCTPI5PKC56LvVWO4TjT6cinyqFTJN/4gUO1WkuSHHyMg7UkDUbuBcnWY
	 oI/7HRlUaR2bzEvrZVhp1VDGYoLv7AF+swx6t769z0MTH3ObpBO9tRCxDnKEf6cxa5oN2
	 PedQ/fSN7ZlWE3fLAC1dV1zx3u5Lk3AzZqtGgGTrHEwr97q1+vkBrXILKbk1AB/WjxZAP
	 g6d28J43d5GHlgPDrvO/R9q3VD+RrI5TZiemUcEObsA6l3/x+QbqTItkij6zqT7hfPffI
	 78XXs2L20BfS1NMt6n6pPf+DvCS+GNqPRW9WwUabaVKhUpMxkM/dtZRchqsF1eCwogQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rQZ2hIHLJcU9RTRj+YO+Hq1xdmk91aJAQevSxY2Taeg=;
	b=x7CLBBJbXaoe/NWmFkLTfzmJXc4uAZhZDtC2PC3iHemIyuy2ukVoYtyTp6PllpVmcQxr
	 mlKqasfLPs8GWRFjNAw1mFZphlyOvKjqW9B4zrthgZmALDyUzmgVdKPsXfZkoKwec4sAY
	 rWaj7oddI63UwHcYZd5Eu6O/h850jJjJOQz2g5gcChZ2NxXRsX8QsS04YcLEEkHUb0tgQ
	 u6s2zkjgo54HO7dp06IxU1QxfwWZB0xYKacQiduW6Kd4VKVMyw7JMqQedOJXZpuOe7yWS
	 sXz/TTgFPez+tyHUdKIpxOUlXw/3hB06VEc3a3sWNj7PjOQ/bC3zCoRqNwBRJeucDXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YI0KoVmE;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bakJZdeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727AE606A31D;
	Thu, 17 Dec 2026 23:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YI0KoVmE;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bakJZdeQ
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHN2iGc4167862;
	Thu, 17 Dec 2026 17:20:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=rQZ2hIHLJcU9RTRj+YO+Hq1xdmk91aJAQevSxY2Ta
	eg=; b=YI0KoVmETWCdc1OWHv+CoOv4riDAi4Q6jue98uTCUrHPxFetOe77xDHjh
	j80TS4T/dSPg8BZehNbTmzlCkbqsvMnJJ1j/3mvWoIYaGDmymvMclYmgJJpxLeB6
	qh8+vL6uOsx4OATtDmYCwfa/g3qo8idGd739qA6EbxnfINpGP5K1r1IiHOjIMr0L
	1GsbeNCvnHUhxsxMSOuKVVfppSzXsS8rzTtb/zGI/3a5wBr+5Rpzf1K7W3ERzDH+
	CBwp/AWFDO75T00ycFvgPmqORx+jxd7d+RoWuQ7szsSeRO6n/NR4J1DjARvVtT71
	amQQcl0UEPGXJel8rEegvCajCVGrQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011025.outbound.protection.outlook.com [40.93.194.25])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htpb2v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 17:20:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VhBGrbiDVLma2LSh8b5Ybb9R76z5Vns2OVk1ajSnoblSVsKseAELS8Pd9spjaogshQer/ceGnvTxqzZl49xD3N6RJPHct3KgIj+IXtPGcralNQRLFUaBsy4n0vRZiDWHO5zjiqJLmyvnJfkP023BoA9a0LloC9N7/YngmftwjbXqFEkb0nvz0yrCk1/egnuNBHLd4QaTtJt6jfgaK0Qj+yiwlhUG6lGv6wIKppkYgrHgJS1yAAxd8VKyZeptaqJhvCinGtqSYZsmdnP+EO2Tp9u2T6tFs/MPB6vdjBeYuoAMdksE3G/gEXBOin4uO81tmmTcPoQTRAvLMFXzWqJM9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rQZ2hIHLJcU9RTRj+YO+Hq1xdmk91aJAQevSxY2Taeg=;
 b=uKQb1cJcqQskXiuA03mHUoPUrgW72SRGbb7g7kZbHXHsKtLKQYLHThIKXTULt0iRu+KbECwlRyUF7nviyZzUVVLS+tGLXZZlQvfq+Am380ZTBNF8ldpo74EwGkv/GvemMekLD+gG3cfCuictexXu8s1PFsr/bEoFpmp6wfhbmcq5N18ozW6FuqnUOaqbF64heww4WMTJ5qRc/Nyq2QeM8D99QPxrEBJNt7cZBHuyd85VOpohWtaFI5n2RbVa5EPQBAQTC3O/W+42phhkmA67Y/EFgu48QeeNkRCHXSy2DbJB7QeVT4DNnJjxCKv3wW4amOL8+Snu5ChyWf7LyG/oLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rQZ2hIHLJcU9RTRj+YO+Hq1xdmk91aJAQevSxY2Taeg=;
 b=bakJZdeQIKSyIk23JqjHajz8fLOaVjlDYOgDoWFAcHkIa8zThMBF6qwIpj1Eho5jwVCqQ+7vLRI5UhB8z+5l6O8wN3in5ngdQNOAiYfAGV41l2HMFGlVk9hxVn81P4RKusN8dIQDN7o7DvmtlUFtnIUFY5e3PQwtBhaYhk+u5Ls=
Received: from BN9PR03CA0204.namprd03.prod.outlook.com (2603:10b6:408:f9::29)
 by SA9PR10MB808315.namprd10.prod.outlook.com (2603:10b6:806:a5::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 23:20:14 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:f9:cafe::4e) by BN9PR03CA0204.outlook.office365.com
 (2603:10b6:408:f9::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 23:20:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 23:20:13 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 17:19:59 -0600
Received: from [127.0.1.1] (uda0506412.dhcp.ti.com [128.247.81.196])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHNJwHG2399221;
	Thu, 17 Dec 2026 17:19:59 -0600
From: Kendall Willis <k-willis@ti.com>
Date: Thu, 17 Dec 2026 17:19:59 -0600
Subject: [PATCH v10 2/2] can: m_can: add ti,am62-mcan compatible with
 out-of-band wakeup support
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-temp-v10-2-383d4f46339f@ti.com>
References: <20261217-temp-v10-0-383d4f46339f@ti.com>
In-Reply-To: <20261217-temp-v10-0-383d4f46339f@ti.com>
To: Markus Schneider-Pargmann <msp@baylibre.com>,
        Marc Kleine-Budde
	<mkl@pengutronix.de>,
        Vincent Mailhol <mailhol@kernel.org>, Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Chandrasekar Ramakrishnan <rcsekar@samsung.com>
CC: <s-kochidanadu@ti.com>, <a-kaur@ti.com>, <s-tripathi1@ti.com>,
        <vishalm@ti.com>, <k-willis@ti.com>, <linux-can@vger.kernel.org>,
        <devicetree@vger.kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797549598; l=3610;
 i=k-willis@ti.com; s=20251230; h=from:subject:message-id;
 bh=3SVtf02kBllKmyNIr6G5xB38MmMxy4xmEEM2bwm3gpo=;
 b=ViUTnL4a97U3d4846gVGrqXnh5ZoNG6fVAd06KybylmMK4bgnM3sU7bOEmAwUt15hSiwU6vwJ
 7LGduKK793gAShEdG+0yMicHq9hvicJe61miaCp3cpNDZJddVqIpHuV
X-Developer-Key: i=k-willis@ti.com; a=ed25519;
 pk=fQiPVFwmogfDAKdaAKq163RWSfgHZVE/MrsDzp0Xo1k=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|SA9PR10MB808315:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d1c96a3-585a-4f90-1577-08df5c944da8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|18002099003|22082099003|261021121427099003|261026121527099003|261022113327099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UKcoBUi35vDfvry7YXKwrW9VIOJzQorDHEFm8FYA5BRxB3TOz6gd4jARaJKIV+ehZlF7leiw9i+tiEw9QzD8Qam2iDJBBdugmsGOPqFUTi5oI7rECbZwJCINRcZRmvhWz1Ydc1YMGu2tGeXzFN7m2xo6id2nIfjEAJ+4eKHmv+f6pRHDAe5+6SBe7ypNDo2II+EcrdbLSPBSBx/SJaFpoJp62XUQE0t1a9bhxEcPI6jfir5Qei+b7DGqHnKUeLZ6SbArHyldRclJsMrI5PF226I0xGXbjZOaOjIfLdIyNmLQu/OmfGkPr7eT+IuqA3XXeaq2iNAdGyG/88+Lbr5Dwmhilw8yIOHy1jHqU9G9LPhjjibAgR1b/1htabycRkXgC5FP6smLtBiIuVu9dVgrMacq4X+YbL19vyXknCRqSK+XA7UAn+CVOwofoaHuNtiN9U84e2ZDGRuL3tLcAk4NKy4rNd+x2J2an0tz/zgi+fjZKGsMR7f8CcNmeuTEll4izs/rJRdGxYbxwUxXBpHrtsMD5J1QIxaSrBwtoe6Jg0kllOCC0CVClwuvi2DUapVd6bctltIn2lhoXaBX5AmAclqGjJ7Q/uASICrQPpP1d7BmsIfOfaVSiHOZcZtFufapr3awejUoXoa8/4p0RgQCnflBC34TRUZi3TQ8BiarP9FP6+t7zgmQfmMnGo1J88pzMHh1iGSjpHxRW5cJ2Jq3mw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261022113327099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZASVmnwXp6+TPyKevGsvhbYHMslLmeh1gOCd0cfsrTEgLnqXeckTGSbF9Ij7uyBsqvqN3rX7xmFhcy31ReuLxVHcZsdRoMX2hxNfIPyAhm3GIrk14mNc0/DXqqpcY6TkznGBA0p9Lovm6ItbJihi7GgD9MARx2PnBOdmH388PAys8egx557RW34vbikbmfq1b61bdrQ4nTPyNimLjre0eUhbGWv2392t7AuGuW8mAIAecGGog2mO1/aVYboWML5F4pXn85YVs3gw556fzcPfOLahsWpfo7aKX+86hyrZqICyHD8GIVNohSsL3SEFEsYLUoznI+gzCG6PgSe4NHBHKpmegClcz7yKGf+odlmJgNUuYOonTVLFdxWfiq5gaF6SFjFJz9T3zMAtLLHUi5fCRfrUIa3TWFtrKC5af0udarc8TRMW0+VFSRLXZ2CrAFgV
X-Exchange-RoutingPolicyChecked:
	FUaU4IoPPTUKkqyIGkBZmeaMd8mBUa3FeHxdAgIRLd7hAv5rrXP21/vKbvkkgidtctxU0dI+moJcQE5VWTY6+apghP3TUAq+SP4dDzCCPvNRjr5gLDLMzMAnQpzBhdUemV+epS0Hq3/93Pj3rP+Z7mS3gDp0dFc2lmW7G8yZTdOpNORmZekoIgigNBE7LMzJB3OnkWFsMCDmPtdOZouDhR5cz8KXwpxE0Mnwo0o0sw8jV6HPZ0mX+wi4guHHhLhQXjvRsXj6fB//JMAUWRGpCqpvVf6mHmuxqWYAa3RjzYQUs0SnUNaluOarpDs9YdwrLoK8Is8Cb3MZHdXvsgdsAA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:20:13.6431
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d1c96a3-585a-4f90-1577-08df5c944da8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR10MB808315
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX4uuFMxoVUzUb
 8CI3qmPhNMykFh/32l1KpavFeNFTCOw9RKyWBdYTKScByF4uvW3PZH/DlOQnsOfYKGuCnBmN9HC
 ZxwwJP5G16tFmzt6CtbJCnrBkJHjnr4=
X-Proofpoint-ORIG-GUID: cp-BpkmLvvFWL6-DPu3y0eQBpsDpDuTr
X-Proofpoint-GUID: cp-BpkmLvvFWL6-DPu3y0eQBpsDpDuTr
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b246e31 cx=c_pps
 a=YlG5uxA/pALHGIum7WOvew==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8
 a=q7fBzAs-YHYjZ8l8ll0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfXyBnQfLyLFDGb
 p8Od7xNlcsWpeaHJpqxoxl8FTsUg+l9W6d3TNZr81M685TGbcsGXm93eVxGGO3Oly7jvt6aMCpV
 5gTHEI/Fx2d8iDei7tkxqK+nxjqw4ZByTiXT4uubqeLUQYKEv7dT2TJde1SK9N6JyiH5Hz472Rq
 qF+T0ZeGDCTk4sPW9vTaXY0zGsa25sDBaNQUR3hzP4aGs/Ji1NQlOEvgfPEit1Ibdi2wCi5H9wz
 4zlACVGJJ5Po5AnBcU4odrTCPYrkUfKL2/aEf+6Su8gjK4OsLQm+2eHOmQV9xf40she5RlcNDTH
 fnSruvd+AGBSA5DqjPqZ5pHSyjiaZHO/X2Da9Bv7WMOqWm0jl53j2Yrz2mKjpH79OL0oTCNIynB
 tbZ/Slh2aEFaIiYZITHdsKNgcRJom/oT/QuKo5qUAGBKj7unlszMjSagL79JWP4OMMa5ZnLa4Dh
 y6WJ5ZLW6K8QOHU0S5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170093

In TI K3 AM62 SoCs, the M_CAN controllers are in power domains which are
OFF in the deepest low power states. However, the m_can pins are able to
wakeup the system from states where the power domain is OFF through its
out-of-band wakeup functionality.

Introduce the ti,am62-mcan compatible with match data to identify the
out-of-band wakeup capability for TI AM62 SoCs. During suspend, set the
out-of-band wakeup flag when the device is configured as a wakeup
source, the "wakeup" pinctrl state is present, and the match data
indicates out-of-band wakeup support.

Signed-off-by: Kendall Willis <k-willis@ti.com>
---
 drivers/net/can/m_can/m_can.c          |  6 +++++-
 drivers/net/can/m_can/m_can.h          |  2 ++
 drivers/net/can/m_can/m_can_platform.c | 13 +++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/m_can/m_can.c b/drivers/net/can/m_can/m_can.c
index 16f80607e150e2ca2950616ff2c39b7aa13710b4..8943d83ff19c124840607adfbef66f1f843c5050 100644
--- a/drivers/net/can/m_can/m_can.c
+++ b/drivers/net/can/m_can/m_can.c
@@ -2622,8 +2622,12 @@ int m_can_class_suspend(struct device *dev)
 		cdev->can.state = CAN_STATE_SLEEPING;
 	}
 
-	if (!m_can_class_wakeup_pinctrl_enabled(cdev))
+	if (m_can_class_wakeup_pinctrl_enabled(cdev)) {
+		if (cdev->out_band_wakeup)
+			device_set_out_band_wakeup(dev);
+	} else {
 		pinctrl_pm_select_sleep_state(dev);
+	}
 
 	return ret;
 }
diff --git a/drivers/net/can/m_can/m_can.h b/drivers/net/can/m_can/m_can.h
index 4743342b2fba3823819b9e2bc5b085cc0fe6d1e2..7b5466b02666a4e1d327e3c8d8a4b57efd0c6eaf 100644
--- a/drivers/net/can/m_can/m_can.h
+++ b/drivers/net/can/m_can/m_can.h
@@ -132,6 +132,8 @@ struct m_can_classdev {
 
 	struct pinctrl *pinctrl;
 	struct pinctrl_state *pinctrl_state_wakeup;
+
+	bool out_band_wakeup;
 };
 
 struct m_can_classdev *m_can_class_allocate_dev(struct device *dev, int sizeof_priv);
diff --git a/drivers/net/can/m_can/m_can_platform.c b/drivers/net/can/m_can/m_can_platform.c
index 51dd41dbf2c9a971295994946e190ec0187addd5..eaa76c98ad0c603ef9b9dc2b78863217d9c62d99 100644
--- a/drivers/net/can/m_can/m_can_platform.c
+++ b/drivers/net/can/m_can/m_can_platform.c
@@ -18,6 +18,10 @@ struct m_can_plat_priv {
 	void __iomem *mram_base;
 };
 
+struct m_can_of_data {
+	bool out_band_wakeup;
+};
+
 static inline struct m_can_plat_priv *cdev_to_priv(struct m_can_classdev *cdev)
 {
 	return container_of(cdev, struct m_can_plat_priv, cdev);
@@ -83,6 +87,7 @@ static int m_can_plat_probe(struct platform_device *pdev)
 	void __iomem *addr;
 	void __iomem *mram_addr;
 	struct phy *transceiver;
+	const struct m_can_of_data *of_data;
 	int irq = 0, ret = 0;
 
 	mcan_class = m_can_class_allocate_dev(&pdev->dev,
@@ -148,6 +153,9 @@ static int m_can_plat_probe(struct platform_device *pdev)
 
 	mcan_class->is_peripheral = false;
 
+	of_data = of_device_get_match_data(&pdev->dev);
+	mcan_class->out_band_wakeup = of_data && of_data->out_band_wakeup;
+
 	platform_set_drvdata(pdev, mcan_class);
 
 	pm_runtime_enable(mcan_class->dev);
@@ -218,8 +226,13 @@ static const struct dev_pm_ops m_can_pmops = {
 	SET_SYSTEM_SLEEP_PM_OPS(m_can_suspend, m_can_resume)
 };
 
+static const struct m_can_of_data m_can_plat_am62 = {
+	.out_band_wakeup = true,
+};
+
 static const struct of_device_id m_can_of_table[] = {
 	{ .compatible = "bosch,m_can", .data = NULL },
+	{ .compatible = "ti,am62-mcan", .data = &m_can_plat_am62 },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, m_can_of_table);

-- 
2.34.1

