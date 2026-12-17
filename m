Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549638;
	b=0j6noPS3PL3hj+3FwEdgmD/a4q3T62Alli8tfh8yN4MbWpCLUtdlOnbyLZ/QcwMsQ7PR
	 HF/Ab0drTvZk/PdAPLQaMBFF5TdBhSq8l8QUrLNn2X1vX/aLXCPamUQpLH8gHI272ghDy
	 G4EEYDkGWn8kgWH1TT9hWS0B6xh4PwKI9OGRm4/dJB1m2znwYucY2LsiA1YQrxeivOWn8
	 0YTaQ/vsNX7UXIGCcY4lYKVros1aJm3eJApPsYy8t6X+1go5+bMYJRmvfbl5E5bdnPEGj
	 eVPcCbBgDX8CqhGfbCpthA8kpTWr9GD+EEMINSCE66s/dKrd5uhYCzCeQB2ZJ7ihImw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q0ckMdRzsd4Q+p5Qjtrq8j5H5BHNCViDUhpkTq9vFD4=;
	b=0aYPRGgpTE5fv/J+J9CsJPoGmSvopW3caQ6OEmt4zORTdH0s9Y0pVM3x0ttbTzhx0+nc
	 uBiD0S4xe3fn+O6qxDBAIci65M5TfSlD7wM22YuAo7CY8B3OYkiVv94nsRcANatl42iGH
	 j9W0K3v8JGAtFzVjJ9Z0txeEeVTFfWdR0jNuSh0qorIq7+w+auos/OT1kNz4r1VVpPKed
	 Q/fkKky3kbZNNakNdFDuXOI4Qt5m4PQBUqpPM9x1cDTDhEt581pkg5hd+FgFiND4zbQ+I
	 pEkX6f9maXqzlOZ94RWDIJNNo0yI3xDqvLUChFHwLYAAjJ9D7byzbaEIHqSlDWZtIlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ksJxU2MK;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQv7P9nA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A00606A31D;
	Thu, 17 Dec 2026 23:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ksJxU2MK;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQv7P9nA
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHN2eOC3766982;
	Thu, 17 Dec 2026 17:20:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Q0ckMdRzsd4Q+
	p5Qjtrq8j5H5BHNCViDUhpkTq9vFD4=; b=ksJxU2MKSMS9Zoc0+ScTgcBZDWI6D
	5TIQ5+ZAqQQq1kidoTA+GMVsGaKBAZ/ewxE4DN1oOwSyVkko3q0XBZIh8DAcqUft
	RABVOCF9Gu3pG58nojyawmWI7tKKVQ3Z75+xpcTKxU6NnWrPrc/RR3IS2FjAL05q
	10PfhWqVLuo8HCdahe8pvuL4FzUNARBefpgG/lsStDyBcuMgdLZQ3LROeC1jCaMx
	EwjKJFDniEY/XL4ruazuirk+2yUQxXn9GLsC1f3FOGBl9M2Z7P4fRRbQj6sPl7Ez
	JZkUJkkalO8mCApsskJLRa1TWtGXV+2zif6AdpHCs7Iq/y2oXFcKKjkZQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010018.outbound.protection.outlook.com [52.101.46.18])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jmpuw0nge-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 17:20:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OdyuUvy2x480R6MqOjsGWuMg8jQupPfWGWbwfTZ5aSFnndCJXRBHB1uAbV687Hh4h9doigeCEynh2k+b2yGaza4Udj4k20DQ+4K/9jh7XCqpbgLAheB+zkAY9DJP5SVYq10fPRmFauXzfooWuwh0+5Gx5rfnv0uCkFkUQdn35wCVNymVh3cwHVpBZnRb1Plh+yCVIKC3+ua6wcOivHDstPBHcl3hLYvcgsCC4ODdJW9wLdAn57mKQXQitz9Chmi+c64E3YKxr+DRxq17LN5+8nsuXqZhbVG7AwxIKrgG5S85lk9KHUqx0fXLlu920CQIyd5w1n6rSHp2f7XbJ4HLvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q0ckMdRzsd4Q+p5Qjtrq8j5H5BHNCViDUhpkTq9vFD4=;
 b=OI0NVJpMhijwskHxALoTcBEjw/AJTtA2ic60iikkJW2wZzytRtGsYF8Y0lPDWmeaUlvYcsQEMq/Hm4JxlMzFJvR0ge1WUzUlZtjuvxtSt8qiSeaH1Qc09Ndkwporhh6An9OeNoPpJx04cvI69aueIvs5J56c4QZ9ezi6XoG4qz4xiKC5qti8xmvc1DuGCR80/z0oTFPJOrO337WUmvS59f0+BBpLiA6blxILCpQwvcrBmA22yvCjFEjFz1YH93b8Q8XScjx7F9JMW2peuTuWYT81615R50d30bV3Z8d1fEpAdMw0hPvLVjPINMopCp/xGyel+m4Zr2RnHp8lt7WlBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0ckMdRzsd4Q+p5Qjtrq8j5H5BHNCViDUhpkTq9vFD4=;
 b=eQv7P9nAIjRaMxJp7oh/8QrNFoB9rcdmYkrHiOy8gj0bhnP33giMGfJ4sol2DgmF924unXIpOB3L8S4qfVYSvroEQGxuAlK/qZ/snMVR8VzRiqvDDAlDY67dJo7jcgHxIxPlq6VX8bAUBkrun2AsbOLxDJAIgzy+C3aFn3NoKio=
Received: from CH0PR03CA0067.namprd03.prod.outlook.com (2603:10b6:610:cc::12)
 by PH8PR10MB6455.namprd10.prod.outlook.com (2603:10b6:510:22d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 23:20:17 +0000
Received: from LV8PEPF00000060.namprd02.prod.outlook.com
 (2603:10b6:610:cc:cafe::7) by CH0PR03CA0067.outlook.office365.com
 (2603:10b6:610:cc::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 23:20:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 LV8PEPF00000060.mail.protection.outlook.com (10.167.245.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 23:20:16 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 17:19:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 17:19:59 -0600
Received: from [127.0.1.1] (uda0506412.dhcp.ti.com [128.247.81.196])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHNJwHE2399221;
	Thu, 17 Dec 2026 17:19:58 -0600
From: Kendall Willis <k-willis@ti.com>
Subject: [PATCH v10 0/2] can: m_can: introduce ti,am62-mcan compatible for
 out-of-band wakeup
Date: Thu, 17 Dec 2026 17:19:57 -0600
Message-ID: <20261217-temp-v10-0-383d4f46339f@ti.com>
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
X-B4-Tracking: v=1; b=H4sIAB1uJGsC/1XRzU7DMAwH8FeZciYozrc58R6IQ+s4LIe1o+0q0
 LR3J9vK1h5t+fe3LJ/FyEPhUbztzmLguYyl72oB6mUnaN90XyxLqg2hlfYqAsqJD0eJRiO2zDq
 0QdTR48C5/NxyPj5rvS/j1A+/t9gZrt17gAYjD9R0sj9Nss+ybbokZ5Agm+xjsuSCas37VF6pP
 4hr0qyfOmp1Xz9rqWRKJkdqiMDxRpi1gEWYKrAhyDEqjxo3wj4FKr0IW4WJ6HNI4InjRriVgH/
 hqtBstAKql6rtDr8WbhH+dkcGC5C8IdqIsBLaLiJUka1KnNmhC3kj8CEAICwCq4Ck0OaMEMk/x
 OX+uIG/T/Xv0/K9y+UPHvXC6RUCAAA=
X-Change-ID: 20260819-temp-93299bee27b7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797549598; l=3773;
 i=k-willis@ti.com; s=20251230; h=from:subject:message-id;
 bh=yghmEiqpmyOAOyLTqVlVvhIkAbC3ktYHZsAHl7LVJ7M=;
 b=sOjB/1PemozNhDewITk+yPMJxHS/e87KDjjaiD/Te3FrdCAKVNp9yIlpmcScI+DzD3DQVYKNO
 Var0LeQjA37CTHykk52KgO8NE4Wx/Ckl99AOCeDj/iftKylppNeW7ow
X-Developer-Key: i=k-willis@ti.com; a=ed25519;
 pk=fQiPVFwmogfDAKdaAKq163RWSfgHZVE/MrsDzp0Xo1k=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000060:EE_|PH8PR10MB6455:EE_
X-MS-Office365-Filtering-Correlation-Id: 02252709-d1c7-4b7a-175c-08df5c944f47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|261028144727099003|261026121527099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	aZvJ7Dq4VwM6QPL+ZTyUsd4EKy1V6Ugx9FpymSwhePFU8zLa8mr7QrZpzjPf7DHF6zRFXgkRZr0OFICJ5gc8kzpJNCVNmfEaBRI8G8TsHdsSQuBf9ZCzb3V3y6VZTzMj7W5c99BhHPG4xbURq0Q7bB7x32XXcf61vnAuLUHEqkFlyJCXgfTgwsgdv+bgn7/1Qd49kOBdx1eNfJHqzkqU4VDDtBepfm0/BeCg5LPbAQrXdYppiqwbi6BbOIElkrTR42sem6S47jEWpE+1AtXf+wOAPskeb6loATNKaqD/Rm08NaxrVtKJqwzDve56QbLCDRU549uz7MzlTmQ8iVbbQLikPs9JjMUEFn1ofdUad3BopdoDRX33qD0NCUh+57CzIZ8yuX/LzK51SeN64t4wCAiW78N85Vxj2XipIxspoqimzMJaps0RxwLpkfVMgkwy630mOzdTiEyeAdlVmAXc8g6lD3CcOMc/fGJNSALvH2RFkHA+MygojjzDLCGd4GS856oKuhQn8R8maGSBYVrT/oUMHPDnDK6F9v+SiN1zVnmLrAhtkfofKsZvy8E/9YYD6czFhHltORxxttRX1G37D/6Rh7ak9Li8GvlOrgOTR1kbcLxDK6D5Kt2ONnI7nmVbliYRvS9hUaI4VDUVNoeriA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yVQzLGvpTyh0HCGf5/ahRTn85YcZQEMXlEOmYdF//LAay2ZSsNRKMbQUzAbO9XygzNNER/gDHAsLKqKA9wMSF2pAdJ5WllQ7BuuMNMmKO03qGphihmnozXzql0kzLypifOGSULLmtK63nEnAAD5bmaRjV2o7tQMg11o8YCgGLluFegNoyiK2y4I6m+B5cGJLBHRBGmN9/hEuHAEml50rqBjq42vQMfdYNmAEnmk/GUTIfS6Nb97dTzb/v55u7lZeypm9K82I1Fvt85lnECNyb51lkRjqt9Qc7Btn/DFPzme7WDmu2ZzoKlMDud1VORsBVV/yGcOZ/GnMNef62xTl8/DZeD35VB8VAYSt8IscXncHuYzUEw1TtM/BnrEZ1fVqQ9Cfrw4K44K26WZku1KCWM7eVlSjhCa8+zLuaDUf8gn+QufgRZJsBiCFbMh98j42
X-Exchange-RoutingPolicyChecked:
	GT9jAr1edCAZfHrT7gl/8NrewW48EANrLiJLeRvspP8QCx8D3grp0SFkoqBFh3wv4jn2l+2mDEoazdMbo8DXsTf4YNQUUVzt0s2LZBSkusrrwdCFQ0WQWyTFy2Jg718VfRxDiHGislJWlKZxtRgLChMRooTwtLNhsCbSH112JAMeE31ew8UBM0Au/fS9xTIAJCSVCxfIhtf57OJvHiVPKxg5BE3FpoF5LYQydUfCIP18onBHmJOICPNOeWqK3hR2jB3WHClLtaKodbrx9mtVWNzgpvhx8N/dKQ/1eDny4wHo/u4gkl6QrKpTmF02xeE80bVH3b29odLc0sBPLkBy9g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:20:16.3623
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02252709-d1c7-4b7a-175c-08df5c944f47
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000060.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6455
X-Authority-Analysis: v=2.4 cv=XeccX455 c=1 sm=1 tr=0 ts=6b246e39 cx=c_pps
 a=xtX6lszn+wSwJ/mzueWfcw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=IOcPGU-4WoNUi0UXtpYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: R9h0_h0tvBw2nc1lttvueCIJiON8FG6l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX+KtYHKJJtgFB
 106EJW4oPX1MnecaSd3+YR3fFFfBVbd+29K7A9RmQ1LhTaZqK5I8OUHKhfS4On47SVqwaoBqLuW
 ryomokZR4S7KNpQQ/0A5KClMGkebdpw=
X-Proofpoint-GUID: R9h0_h0tvBw2nc1lttvueCIJiON8FG6l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX7tnXWgqkNvNU
 gDSEHHvgNfbpcEAH4U3V5XZhlhGCa/NBDYpCMPfEC63z+ixO6HzTiB5htP/RhL46ZGmICkYPtlK
 CjXlVos3Uaxm+6N9/W9vHNAitw1MP4NxU/AdtSGXfZD8yuzxsD2UA8Ok4qdTBLKP0dL1j2gMUc0
 Wxw/HjpKL0H/1Rm1IZyFTutupfWndc/i8g7oGzcRjcjXoxnElAyJVAPOIoTo7ZSKbdRv3owb0UQ
 BbY91vgaErLTpL8X87DE2tIVM+q8Qq5bizLdFk0ptOtqcYwVP3Ox2CuJHJlxonO8zYx5zUMwHon
 TF7icZz6WztJaGAQae1Xm+iW5I8DKh6t0g1yAJBC4DV4xy+P9Xy/1a0y5kV3vTRLA2rlb0firhL
 7fhkL4jQ3+kBH9YYI1uVoAff5ml7+KJvf9S+daErJ30EJPYTSpGap2C1olD/hYg6QGyS9WeqAa3
 RedaFpX77qWpiNckiaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0
 impostorscore=0 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170093

This series introduces the "ti,am62-mcan" compatible which adds support
for out-of-band wakeup capability in m_can devices.

A corresponding DTS series enabling this feature on TI K3 AM62 family
of devices has been submitted separately:
"arm64: dts: ti: use ti,am62-mcan compatible for m_can devices" [1]

Testing
-------
Tested suspend/resume with CAN wakeup on AM62P SK EVM.

[1] https://lore.kernel.org/all/20260912-smth-v3-0-6fa661ae5a4c@ti.com/

Signed-off-by: Kendall Willis <k-willis@ti.com>
---
Changes in v10:
- Rebase to v7.4-rc7
- Remove dependency on Markus' patches for "can: m_can: Fix suspend
  deinit() error path".
- Link to v9: https://lore.kernel.org/r/20261117-temp-v9-0-1d094ff918c6@ti.com

Changes in v9:
- Rebase to v7.4-rc3.
- Link to v8: https://lore.kernel.org/all/20261001-temp-v8-0-489dd82e4b50@ti.com/

Changes in v8:
- Remove redundant error check before the logic to set out-of-band
  wakeup.
- Move m_can_of_data definition from m_can.h to m_can_platform.c since
  the struct is only used in that file.
- Link to v7: https://lore.kernel.org/r/20260924-temp-v7-0-f40defe5957f@ti.com

Changes in v7:
- Rebased on top of "can: m_can: Fix suspend deinit() error path" and 6c507ab36a83
  ("can: m_can: Remove comma after sentinel-entry in match-table").
- Link to v6: https://lore.kernel.org/r/20260915-temp-v6-0-ddf1411d63cc@ti.com

Changes in v6:
- Fix indentation for items under the compatible property in DT
  bindings.
- Link to v5: https://lore.kernel.org/r/20260912-temp-v5-0-2e3201c02109@ti.com

Changes in v5:
- Rename compatible string from "ti,am62-m_can" to "ti,am62-mcan".
- Update dt binding to use "oneOf" with a fallback compatible chain instead of a flat "enum".
- Rename "struct m_can_pdata" to "struct m_can_of_data".
- Read match data at probe time and cache it in "m_can_classdev" instead of fetching it in suspend.
- Add "out_band_wakeup" flag to "struct m_can_classdev".
- Guard wakeup/sleep pinctrl selection in suspend with a return value check.
- Link to v4: https://lore.kernel.org/r/20260902-temp-v4-0-3896f7d16ce8@ti.com

Changes in v4:
- Remove patch for "out-band-wakeup" property in dt binding.
- Create "ti,am62-m_can" compatible in the dt binding and m_can driver.
- Add "struct m_can_of_data" for compatible-specific data which keeps track
  of "out_band_wakeup" flag.
- Replace check "out-band-wakeup" dt property in the device driver upon
  suspend with check for "out_band_wakeup" variable from the
  "m_can_of_data".
- Link to v3: https://lore.kernel.org/r/20260821-temp-v3-0-9ac1f8806929@ti.com

Changes in v3:
- Remove definition of "out-band-wakeup" property in dt binding.
- Allow "out-band-wakeup" property in dt binding.
- Link to v2: https://lore.kernel.org/r/20260820-temp-v2-0-dd3f8cacc15e@ti.com

Changes in v2:
- Create "out-band-wakeup" property in dt bindings.
- Use "out-band-wakeup" property to set the out_band_wakeup flag upon
  suspend.
- Rebase to v7.2
- Link to v1: https://lore.kernel.org/r/20260213-mcan-out-of-band-v1-1-af68d4c570b3@ti.com

---
Kendall Willis (2):
      dt-bindings: can: m_can: add ti,am62-mcan compatible
      can: m_can: add ti,am62-mcan compatible with out-of-band wakeup support

 Documentation/devicetree/bindings/net/can/bosch,m_can.yaml |  6 +++++-
 drivers/net/can/m_can/m_can.c                              |  6 +++++-
 drivers/net/can/m_can/m_can.h                              |  2 ++
 drivers/net/can/m_can/m_can_platform.c                     | 13 +++++++++++++
 4 files changed, 25 insertions(+), 2 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20260819-temp-93299bee27b7

Best regards,
-- 
Kendall Willis <k-willis@ti.com>

