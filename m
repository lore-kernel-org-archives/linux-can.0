Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549655;
	b=pHKKtNs0ZFLcMasjRiiwjr6Nmoxmb8kVsjTOkQd05QyvZz3oHMv0GQ0//zsJsBAr7NEE
	 LEPQFjKDkgeMmqiU+EIGtqwykj6PWBM8U37+o84zsn+iMvlMIrnyZKYXfT34DVbsuZzal
	 Lw9Kd/soufex/ZUXNaAErBfQTUQOrNtvmkTNXvck0oJKPkp7YTlWGEjtdWakAC6M6MwrN
	 wC/4fDwlwqJSlWgLeCHB3THOoIMkMO1+hp6Ujh7hQVlg45COOaVxeC1q2COaWsuDcE5f3
	 TNJjYKLadNPuqA+pQuX4EhCFfNuRNDNqtu51HWSvVSRgzQ8CXxH6KBXb1Zg9LK64Yaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549655;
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
	bh=TyMWMRgVmuopD23N20wrSP2QWBfFOsn8pGLbQFYzhoQ=;
	b=GxsENTn61gDfjJBrOyJJBY3OYkV4vSn/Q9jMsSBoJIkZqziy7652fLHWicP4cxqhAIpB
	 9tL9qiD6GNHQ/ZSIO3ZtYKeO4x/VgFU7Z/i8QlJSBnuXFzMAMTefdRHhMRIco/SjWL3FY
	 CKQpEeyZ4Ere2iKwDKBn76x+oilc600tdJiHp93D11alC+b7x+e6PWEAtr+CnjBVwRsi1
	 15p6f/fwxETVUIJr7UfUh8qWJyISgG9sKqOeZyjDSVLqN0Hl+5WKfyn7OhtXortKC4jSO
	 n9eiFAt5lNSh9mweciNmb5CTQovAOqEf5dS0BSDeqbwxSxkD44iXfv+7Kgbqx5GbHgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="ahADTc0/";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="pz/FsS7v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9831606A31D;
	Thu, 17 Dec 2026 23:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9831606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ahADTc0/;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=pz/FsS7v
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHN2kPY4167946;
	Thu, 17 Dec 2026 17:20:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=TyMWMRgVmuopD23N20wrSP2QWBfFOsn8pGLbQFYzh
	oQ=; b=ahADTc0/8w9q5tw/kdCi3fjoj74FjxztDU3rmC3HRHrigce3ALXrtH4HA
	oYyP9DR7LgVquOVJih20qcC6xW4zNIn4Xi9kmiZm7uNqTzPqWuMGPXfXJZhpI/fZ
	8VUPKvfb3uNzFD5XF7cpXXOlCPVCjvkFMjnmGqyCOQoEMSEaO3WPyTqDWqkKpRkb
	h9fFx/Pk7R+HcerYL/hM3k5R7rMEVCGuaGd9CQ6aclyblzBk2QeORXZ8puHAozIK
	Q6wBS1imUqH3h/JJ9RI3NlnJ2bsi2v8zFXIRb/2f35fizF//C3wwUhsti6vNfsW7
	6YgKvevncHIwoc+AQT0IBRP/E05xw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htpb4h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 17:20:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rajvbMrd/3oNOAU4pYhDKGBUhScjPk4zJiLOV1p+Dx2eHmwMldBbiSObv/+xE5Yv08vwxZgvez5YX/oMp4N30muCaHCm5Nu+0u57mbCauCKahcPJhDssfOJzlAnYfTNbS14uKtQ+J642lbZT3quochKE+B3Eizzq++9bdeRf0aMyOeutCydFolCWhTGlO1sqU0CDfDvfIc063LFhH7FAEz5tsjEfIN7cFC5bBlLKro182mI7Ip+ekB+kKV7CBOAbB3H6eRcQ9jXshOTlADy4xpOaXG5nCCXZcbvrYmbsSh8kH2Yv1teLALFbT6SPHIYNZTMxH9QXD/gkKHM2LYiBbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TyMWMRgVmuopD23N20wrSP2QWBfFOsn8pGLbQFYzhoQ=;
 b=lSslUHEdoL5A9O/G2cj6eZYK49JSEh4fSuQLC9VKqtKTMC2l2TP7We2TLzR178goQdyG7JoXMC0f4rBdZxrCHiP6mkD0JLNqrfq8FqeFTCkZngFrHFQ6ZwD8Wiim35UEMAplxXXt2cfNHkgPSeIscUpT6NZtmigPTu4PDnSeDRSapgigps5VBWXxPkBflNs+fqJMNhFSeGq7S3avgfU/y0twdSzxLafP4OnMAy77XQ6+VsXI4P4YjkvpircBswP88diAQlL6VFW8P+0lX8w9rM8pRu/8lGDxcXnCtJ2g1x+q2mN2duKBGnHxAHf+L9RyqTPTJb7AwSU1csjGiG08bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TyMWMRgVmuopD23N20wrSP2QWBfFOsn8pGLbQFYzhoQ=;
 b=pz/FsS7vjb1zc5v6OwQlcZnsD2iLUKfEgn/9pUq3/N5xQI70qWoKxZJGoTt29n0OdbxgZFfQ3wbnlsZTddivrZoVt66f+Ed5QqVgXkEtPJtBsREA0guHX2wolyDPihhI7jZ0IP/v0O2BbSuLpUB1bUszX8IQk7fwywpCdV5I/gE=
Received: from CH0PR03CA0349.namprd03.prod.outlook.com (2603:10b6:610:11a::33)
 by PH7PR10MB7010.namprd10.prod.outlook.com (2603:10b6:510:274::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 23:20:36 +0000
Received: from MN1PEPF00079400.namprd05.prod.outlook.com
 (2603:10b6:610:11a:cafe::4f) by CH0PR03CA0349.outlook.office365.com
 (2603:10b6:610:11a::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 23:20:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MN1PEPF00079400.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 23:20:34 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 17:19:59 -0600
Received: from [127.0.1.1] (uda0506412.dhcp.ti.com [128.247.81.196])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHNJwHF2399221;
	Thu, 17 Dec 2026 17:19:59 -0600
From: Kendall Willis <k-willis@ti.com>
Date: Thu, 17 Dec 2026 17:19:58 -0600
Subject: [PATCH v10 1/2] dt-bindings: can: m_can: add ti,am62-mcan
 compatible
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
Message-ID: <20261217-temp-v10-1-383d4f46339f@ti.com>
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
        <devicetree@vger.kernel.org>,
        Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797549598; l=985;
 i=k-willis@ti.com; s=20251230; h=from:subject:message-id;
 bh=9kJNhrnBNSSZr0GNgzQSrJwJfikalNYUCy3igbIupRg=;
 b=o4fubQb+FlMB948JzEPI4ZFKpdo4uYSVppdX4GCud/5WDszpzdL+tUKbo2uKxpfxx2luOEFuv
 jayyzH7bMT4BeaFFNu+wgpzrUgT70boqsA530BjXTtnGJh2PsOGX8Uv
X-Developer-Key: i=k-willis@ti.com; a=ed25519;
 pk=fQiPVFwmogfDAKdaAKq163RWSfgHZVE/MrsDzp0Xo1k=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF00079400:EE_|PH7PR10MB7010:EE_
X-MS-Office365-Filtering-Correlation-Id: f3abc0f7-c44b-4c21-ebf8-08df5c945a13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|82310400026|7416014|376014|22082099003|18002099003|261021123027099003|10067099003|261026121527099003|261009223027099003|261022113327099003|261102123227099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	9/v5/Wm12JlJJ+UEevQCjeCKeYoyoI8lycdVIcDQm/u4qMXc1bbcOSNq4jSgMpiTaeJtuyydDZnEe43yG2HGP8xaOYrXg6bvmNkaKumoW684OCfBGEWIBsjLBEDU2pE0XTTAsyO7hU7H5ttr2eKVQ1/jj5zDGkQtAovIN617zVFgyzbuX2pPfTPVQ5tsMVeDAI54C9wsjcIYpViOWsTrcdD7YIpphEHqu4xTwv2QJIjVqaDxIb6tjc6VsfEaZhHNCfamCJ+NT1JkHIW1bJ2uIP59d82O7vxC+7ryyDS/uUde4jzvK/JVLDReoVkzVbbI07EL/J9kVgDEwyU/peqJ/yeopvs4PR10yycQdG+EcplrglAxCttH6KKdXKYR6UqIVisJ6lyOZZtIMslyn4NWs1fMBOBKU4+R3mO+IYn2XFlfTRKIqZGAfue+XN4swlx/fdPvLb8rWXV+T6PgAUTzgcoa5z1nklZj5YlXnePsB8WuLM+TShqiCHO3q8BlGWTFAcHkeQ6+zbF15Xy9oqnNcMmZB3IuowHejUGXaNYqrnzNMbA467vt6eUh796O/idSMBWXKGohzdnbEjomeMrQphmwJHxLnVkhCe1M9pnBhg3KqgK7dh6NoJG+QgbWnke8wdq81LOxoWo4I5lLMninScOn8uNwmtvuOJ1FA6yll6eL8rmGIRm7ZqBEfotm6u32jbwCCAXjHp+ao3cuQvebXQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(7416014)(376014)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026121527099003)(261009223027099003)(261022113327099003)(261102123227099003)(261021121427099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3013bx8LdCxvF0/YEdA6aCJ1HuYLIM4i29riYZZ4J3PbPa0GPefaBkgjJ/Lz7Ojh6x+3k5EQ5jJfPJa1vVutpLQuER0OtN2oqjOQaAQLJV3Bjdg+xQsjWjtWaJ/ymsWERn/Wmc64+SQ8jGuF55dq/FWfWP4OoEB3GnoPie5eMu3m6QNSN5y3GDHpngKaNt8LKGsV8EClAw/kNRSzigGynBwIcLEyWt4UFwV59P3Yao3sGgPrYCgKtYykx+twEANsu1W8YPVyMw1AE5sHwYx068BOztVrU2LJdbUXwz71dv7Gpqt8JnjMFpec3AZXnjUgT6eUv/zPOmdml8Jh/yR4mIK1hVAznexgf+rSA/RJunBkOxvdlbpjzcvJmVWC/0Hv+yw+Redm0pcQ9NZGLeONgNU6G78abUNTmFmdnyu9enWYAUzY0aX+zfOLL2F7ftvT
X-Exchange-RoutingPolicyChecked:
	OexTjXgKNb50PUwBAsnPczwLn+SwHKWEtWZYTAPndLbVIKBt9tW64Vv7zFcQfy+K+mdjgcTo0OAN5sPECAkXDlQdK15N6PuRT6gpkZq9u92VGvpkXyhhjTtaqLbI42ERtwUSjIZzeoMQIeTj+S2ewBXs2LWTlD874nTV5Chy1pZj4icZM+QfJuH2jWnqz/6jCOH+tF9xvWFyLo7tXAEvCx883+c4y/OerkEIFCQNLSSLUVLZQi2AJqxPWCkAgtOfzEw530VMbP8W9hLPnMSMIq+WA/SrfNcfLIJcxiv3dQl/rfRYgcW2bf+zAgmDFA6dtkUSoBs6m04ZP4vHJvYZuA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:20:34.4844
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3abc0f7-c44b-4c21-ebf8-08df5c945a13
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF00079400.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7010
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfXx/XJx727nUbF
 aCJtCDYG/pC0n/B/5qvYUmEVntOUM0Edq9vgK6Pi4JfrEIM1O4WvjrYMVbG/1JRoLSjRpwjSc2X
 jZF5vxGLwDa867++wysgRfyIgwnDoms=
X-Proofpoint-ORIG-GUID: oCu9s044tlO4ifMvnzf4tbgNCBfHD6wX
X-Proofpoint-GUID: oCu9s044tlO4ifMvnzf4tbgNCBfHD6wX
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b246e4a cx=c_pps
 a=8LlSNZ/L86USH+wcAhsXzg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8
 a=OmYI-GrVpSx3wQj1XFAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX+j0T6Vu50MYq
 iGxtvCBzPfRDWlxl7AzGQ4x5ZA2FuXx3f43EugOWrzMMNq13EwL/N73/8nyDVLnfAo0KFGDHPjv
 8gGG48h2Pn97nLgYOhzxqO+M+dPVG8YKTcltp7/RkkPtdqho2jZGEIk507sh7UIXvy8ZdN6N3L6
 7EpAvkS2jdp7G+c4RRlyDsAr4WVNHdNF46l7oQx9GHoui1kujZ6KAQ69s28cDhDtOWl0j1WFn+X
 JI61ZVcSeKOxkbrPuJ26feQIFc7nR6QNyH1MJi16velh8cXrA2lTc/2iYOoaXcdLBXYcuN8jcYM
 nSxeNLcKPdvQ0yQowUIJSNcSK7n/srIj3CspkKlIPOq13tFKhmth9MnKV4Aqt1JZjXKP9rEyI1n
 BR6M/vBQijGDKH+YcR1swelTBcW5iW1Skvw0oyMzi9jqZImBqHL553O9sjEKA0bgV2WI0j37J5N
 WTan64xaCTFFU5v/cBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170093

Add "ti,am62-mcan" device. Device is fully compatible with Bosch.
The device supports out-of-band wakeup capability.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kendall Willis <k-willis@ti.com>
---
 Documentation/devicetree/bindings/net/can/bosch,m_can.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/can/bosch,m_can.yaml b/Documentation/devicetree/bindings/net/can/bosch,m_can.yaml
index 2c9d37975bedd652b3060ab11ba75c37565edaad..b1d77b57cb75d8c0b48491f2376d8e186a3ad27c 100644
--- a/Documentation/devicetree/bindings/net/can/bosch,m_can.yaml
+++ b/Documentation/devicetree/bindings/net/can/bosch,m_can.yaml
@@ -16,7 +16,11 @@ allOf:
 
 properties:
   compatible:
-    const: bosch,m_can
+    oneOf:
+      - const: bosch,m_can
+      - items:
+          - const: ti,am62-mcan
+          - const: bosch,m_can
 
   reg:
     items:

-- 
2.34.1

