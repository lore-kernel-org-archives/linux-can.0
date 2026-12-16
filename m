Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797461451;
	b=Z+N/6pbLnolE3A3BYvxfMEOogEOnFY3I/cZMjzh/ljZl+LJd21W3geDHmMLgHQfhMQ2I
	 ZH0T+oM8enJf5v4s8Mi+H5Dzyx3dGuuDvlRRVshH7eaUrovKRrBYiV5oBE1M/398H/bq0
	 dWdYZFHW+ZWindXdtQqQNMzXR61aMqtbI8WRasaUH70azYOx9SFW/F9JFysVhb/mEyX0H
	 itcGc07SuUyLuI3dimSYbJ0yLPevIuvZyMIhf69XSFa7EgO7dKrSV0tO4LYqfqjpW01Ss
	 ulslxhCyOZs9rk6Vw03xVIwz+5oDsZt+3Tob/LUKgF2/rAwsEkXQhMH2tqCN1TiQQUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QsTcq7pZ6P8hxwHUYwuimwrmKI0zr+c0tWSpbEbRLVw=;
	b=ezkvIWd611/EiEQsMZIku6ZTpOPkS+Bc4R1lZaEVWxYlkFZ/K9+QFb05hgElSlcM16U+
	 zA8xT0Wgn7OrH0gJk5ETaFMyoziCOgnRgz/lo2plVWlE3WTFqpnn5QhsK8O1MMwIxa2DO
	 UwEbriFo3qPa7mZcedF2tPPF/GvueC4mQlEMJudlF/ukuD7KDBE/aLv4XV2W166CZnBtO
	 Hv0mC/npyCIQXxM+3OlFzSdCtleJbP9QdDh2zGARRRZZ5cQsR2SKfeDpj6b5CL7N4JZxI
	 jTAzIP8XNExdX86KCm7j4O+XgIO6uv0nz+TPk7GKvE6iOgBJ/G7NZR0ACZjtPkkTAqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iVmeV9yY;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nKaV8Un2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F052D606A31D;
	Wed, 16 Dec 2026 22:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F052D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iVmeV9yY;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nKaV8Un2
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGMFPAT464563;
	Wed, 16 Dec 2026 16:50:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=QsTcq7pZ6P8hxwHUYwuimwrmKI0zr+c0tWSpbEbRL
	Vw=; b=iVmeV9yYshnwnW588jncKLJTgG4Ws7aW6mPF8/9Wejebvtdxreo3Tbsl5
	MHlzRM+1JK1esF68fQ79VLTMLsT95/CbYA8WtC8P16gVtRKPMgGYCDg5xqM9Lhgo
	hO7ADcMEyMUra1yBQn8kCR7Omh4vGA0T9LXdtKf15u9RIuZzlEWEAX3v1AfIV/A7
	SepHN1Q2kJo6r6VC5DmvqsmRF+yteiVppOziYcxP8DXiGQ0y/WjO9u9aI9Wr7Dwv
	jKdk80qT3NFmU8YZcvEnt9+r7IthjarzvcUkvQF/ArPHbJ4SgopIgkAy7yJM2SgA
	u/rqWZ2Nd81t743Urk3rrTz2eZQrA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012022.outbound.protection.outlook.com [40.93.195.22])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpmdmb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:50:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xk1Suvv8lCjppTiof5e+G1KKhECXFwtIz/zcoqD6Oc/0VhHI2xO1subEHCqAmJlfhmLYjwy0p1O0iGtpGPXEWXDDDVTAo4sWPFmMNwHc+DXbL2bfy4yJTXyZ6MIYIolX0rbfgZp3pHhYCYHsDh0kqoL58CRRccWY3jVLRdhFL5AjCjkSxrfAyUWxo/4ZPPz3oA8N0Yr1VpE4Ax39gXVzNcLMtHj4B4rg69vt+4R/QROt5Hp0Zzhtq3epDzFA75kJ+3uZzw374YIw/mVMmCfQ8Mu/1xZWCKcgOnbvxmq3H/OycRp4QuW0KgrlB9gm+gxAylTS4oNbK/gklt2RKq2WNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QsTcq7pZ6P8hxwHUYwuimwrmKI0zr+c0tWSpbEbRLVw=;
 b=zTXqFd08nksR7c3KqAJd4X5D6+WXxNWeKc9+ttg01e8CIfsfHjCs4WW6W5ehD7Jn26Slr3vllBZJwAC32p5BhjFA1qAG0/vstlf9YIXJ5hHT0ZeqpIF2sgy/KYz1w827YD/mml72PlTx3FUyOq9RPzf5yk5oU6tIV38/NxZ7nntHnrQqxZN2Mj7B4h4uca/Ogc8xdHLXURKBK/cVGTXaX1q5HetdZzEda8DYYX8S1/5aMai9xmro5yJLlXfCpnZB95eUlRjgijiNBexK+3MZrD1GEAHVLoZKvOeXVnD82x6JQwbm1obryJqfpu8DhAP48QaILjkOIzl7v4Tipu7c9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QsTcq7pZ6P8hxwHUYwuimwrmKI0zr+c0tWSpbEbRLVw=;
 b=nKaV8Un2CGvfdx07yQxuLl5KDkf7p4OmZ6jeJwGpEi1qRncrUFRf/fD4ZxLlIFGkX5yfWIbLU6bkuPiblX75R07Fsf5Rw/1E/qKf35fa2wLezF7G7usG0K+IWQZYqmHFJomEgYCY98H/iZ6VXwUwI+Vx7r3HoZBbkUP9C3xnbKU=
Received: from PH8P221CA0017.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::13)
 by DS0PR10MB997554.namprd10.prod.outlook.com (2603:10b6:8:30d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 22:50:31 +0000
Received: from PH1PEPF00062F30.namprd03.prod.outlook.com
 (2603:10b6:510:2d8:cafe::1a) by PH8P221CA0017.outlook.office365.com
 (2603:10b6:510:2d8::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 22:50:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH1PEPF00062F30.mail.protection.outlook.com (10.167.243.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 22:50:29 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 16:49:57 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 16:49:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 16:49:57 -0600
Received: from [128.247.81.196] (uda0506412.dhcp.ti.com [128.247.81.196])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGMnuOM1154419;
	Wed, 16 Dec 2026 16:49:56 -0600
Message-ID: <f7cec76c-3bb9-48d1-9860-191d11ee7284@ti.com>
Date: Wed, 16 Dec 2026 16:49:56 -0600
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/2] can: m_can: introduce ti,am62-mcan compatible for
 out-of-band wakeup
To: Marc Kleine-Budde <mkl@pengutronix.de>
CC: Markus Schneider-Pargmann <msp@baylibre.com>,
        Vincent Mailhol
	<mailhol@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Chandrasekar
 Ramakrishnan" <rcsekar@samsung.com>,
        <s-kochidanadu@ti.com>, <a-kaur@ti.com>, <s-tripathi1@ti.com>,
        <vishalm@ti.com>, <linux-can@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        "Krzysztof
 Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261117-temp-v9-0-1d094ff918c6@ti.com>
 <20261124-maroon-taipan-of-cookies-2d9113-mkl@pengutronix.de>
Content-Language: en-US
From: Kendall Willis <k-willis@ti.com>
In-Reply-To: <20261124-maroon-taipan-of-cookies-2d9113-mkl@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F30:EE_|DS0PR10MB997554:EE_
X-MS-Office365-Filtering-Correlation-Id: fa26fcb0-84a4-4bd1-5ecb-08df5bc6fbe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|7416014|1800799024|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261022113327099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|56012099006|261009223027099003|4143699003|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info:
	sTi2A6e40gsovnMEw0GPXUhMGtuXxD3zQPIueuDL3AZr0CZopcMkBosrIc8r1rw0Okif9Kodd8sObtmQdTMGaWJt1F3YQkNwZ26QR+8LLwlfDdytU6IFX/l99pQ9nd0Nl1ZgmswvnfvkKPWyhfZdqvvyYMshJPKKs/fHFjfUYSNM9xK6sjB3abIlafaF7Mf9TwRKWqQ6sKbWe8YAWUcIGv45oehQQ3lLumfNNIck3CxaQGU4FDpdhYQa6Jj3LvzMZAoBmH4j3qFqEbaATkilaUD+Th0DhjH3frzuGGgLWqYHIQ3YfOHlY5eWSK26Y3tqONl6JOJiD4Q27IhcoBSe0kB/+ukR1KxU3v41NvO3PUtkjT9Uq6DQBZf62IhoM14BQJihlN3k3iP/lBvHi69bndJZwttvTnHcA3k3VetOi5UMAq2r15PHphoZGrOQJSC79zVtSBpDpbNXKyYAj2DiOBv5LopePa5mqejHV+9DcAug0hujrdy08LxrHC8vQBP2df2JWVvoKcMAaClG631ti0oqFLgboeCNOS8guWzdc2KnwH5rRCdpJRJq5nt73NB8QeRsf/1UW9uypNUdRLzoxJX/CFVjurG8RWkf5MQVZqNqYsNAzcyEvl6l2N/pjJvkbO8k/6v73yigspFgWtJLvg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(56012099006)(261009223027099003)(4143699003)(5023799004)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tTPb8ws+h5Kk740QZQ0IfR9FitmcNqCXyQ5bVrUF/2ixqWhxabygMoCdG+4mkeAyn1ex7WsZGzdyhTqvMj12+QgMWNI6qG1TsHrJU8eqAjMxL/0pCZhmPFEnoUC7jKdI4MozZ9kS9qmI0/fMzAyCie21z5tVR0Hh8YCtHH+K5W11BnSycPazghV25ovdREeT37G/tfZhwVE4ZeaWIbDP4agsfKVwZ1Ojd//vRtiimxNVLrqO/nQCleM1FCQd3W1ByP6d8ATVsgw3MlXabHjUumQWiebpu02AV1eKMzVVy3NA3+OKP23KqaUaRWFion93VqZfaUGCJTFCr7yVntpHtzLyVSeNEI0C8tqYZj64arK/xCwxRWvlxXwHhL7NQuDMJzQGu7ggem5zRvZSqvc3FJjAP0M0DpdwPsiGNfRWT6gf++vy/zYX0zbB/RgGspE+
X-Exchange-RoutingPolicyChecked:
	iU5nIk68nUBpp7yAfDb/1U5Q7b2tNlpozSEbO8Boc2NmE5rjvIyXEeNujwpkkiQ5Bz7Xhl+O43jOh7txsTE0egg7E5jJbPh57sH+fxRyPVrsVIptuJ/TRLGcTkhM8oZrlqn5d+rqDpbLf32LoKpvp0aM12Fj3JjJtyz7GOOjfu3aIyXF3LXfU+aB6Z0SfjgKfbTDnjKYM68wPTmgjT4ZWWeAh4f/COoDMO/HE4KyPav3Qipb04vuKFerBT9UZQ0dhhRZaicfUXGARWXdMOqDmb0tBOSZxM8/wjpo3dAI30iRoxeLxfHnq777LediMbsDc0q1lq7CDPaFfQQUFWyk5Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:50:29.6490
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa26fcb0-84a4-4bd1-5ecb-08df5bc6fbe2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F30.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997554
X-Proofpoint-GUID: t9GElZKeLadSdX7GA147QIqW0oCOuNbj
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b2315ba cx=c_pps
 a=YSkC1VwTRJCIXQXpGgeI2Q==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=c92rfblmAAAA:8 a=IpJZQVW2AAAA:8 a=9R54UkLUAAAA:8
 a=tJJ6TxR1W1p8PLeLm2wA:9 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
 a=IawgGOuG5U0WyFbmm1f5:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: t9GElZKeLadSdX7GA147QIqW0oCOuNbj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MSBTYWx0ZWRfX2UwqI8r8bSJL
 3ijvRmoPHeSVw4GGbacMFiml37DWJG3K0mHKNlLVI4GYvrRSBFUHxZTf3zx+Lc6x9FlyNzwz2YJ
 Nx+xUkj+D/XX9OXONWV5OtTYoyIJfIOHtvwc8k7w5+ETK/+geLmJPIgk9ljt8wIetDulWAjVci2
 6TgvTFn+Yd+dz+n3Lt2VSVmW50epzBZtjkSlifH2+Sk6hWKCRGBPuLxK2wxg9ZlZbzwHC9iztV8
 2u1NJytqBb4JwL5LT5MMJ32oRLJs9jE5+wQRHiUJGOVKODJ3wmeuiUFKhQNe1tuo2gVTA973ZqM
 13GuZ3MaAj8o2SwskKXzqHU/gnzUcTPG8bibJEFYtGm0r6aVHCrTCqUF0HfbTGk7wBjkh7ebHq8
 B7gqW1HnyHK9BroPIMcyKzkd6Jg+jFhcAGdWUqYGFRemKvCpu7f1lIGEZFvN7cXpYa1q5NVwpR2
 EHq6h8vBmLTCQ2lCakA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MSBTYWx0ZWRfX1FquQaQXSxGy
 jPNNLIy+Ey0UfVhqlUli+o8JUnes+EyiQFlmQDATngus55fpEZM9la1B46oPyJUtRSnDXFJeNuh
 1gYRnLQRXT3KCB/7m/U56JaShcDaWxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160091

Hi Marc,
On 11/24/26 06:46, Marc Kleine-Budde wrote:
> On 17.11.2026 15:22:13, Kendall Willis wrote:
>> This series introduces the "ti,am62-mcan" compatible which adds support
>> for out-of-band wakeup capability in m_can devices.
>>
>> A corresponding DTS series enabling this feature on TI K3 AM62 family
>> of devices has been submitted separately:
>> "arm64: dts: ti: use ti,am62-mcan compatible for m_can devices" [1]
> This series looks good, but it depends on Markus' work. But LLM based
> review has found some issues ranked medium.
>
> | https://sashiko.dev/#/patchset/20261016-v7-3-topic-mcan-suspend-fix-fix-v2-0-7efa2b172cce@baylibre.com
> | https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261016-v7-3-topic-mcan-suspend-fix-fix-v2-0-7efa2b172cce@baylibre.com
>
> Without any comments by the author, Upstream will not take any patches
> with "medium" open issues.
>
> regards,
> Marc
>
If I rebase this series to not depend on Markus' work, would I be able 
to get these patches upstreamed?


Best,

Kendall

