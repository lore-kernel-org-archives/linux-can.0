Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798596638;
	b=tv4nsP4C3YSZqsiqmT1yDXwDRpLgtL5ddscFlxbnGk/jA/G1glGwFMLwe+io3VMuhD6X
	 2zp/3Vh8yGDzKycXw18KjQ+ZVypAnW3HbM/x88VbxmvT9pA+kxCNLUQrX2Rd1aIRkG3E0
	 rMDH3AEsnTh45fuffp0xA8C7ZKrsb524Lc+UdMJXjJ634phf31MYoh1NYwNWZ984TGG0W
	 /6hVYEmDjm1pRhdOLQKR3iewjy0Crg6NJvokY6fu9prkd3iI9sv9HStyxZwNsjevoq+Om
	 SWQj3Eo1z/1Pky8YZ1SiSdu/Tc0ea9J6YqIISZYJwiY281uqcz9I1khIntk8EJFn81A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596638;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+8BbzO4wiaCAE2QAzGvIt+pu0U/XMQWHiHpw6UdyMzw=;
	b=0kXy1iziw+QDiJUa7WcuWDSB0K4nEakZXzksb8Bls+8NdekElcvW+1Oq+L0YHl7eFFjN
	 R089M/g2T3kuDmlDWGd/sf5PXtTqOCP/NW51cpWADZsS+Qvj4I6U5f1Amcvgu1E9jvfnq
	 jclp4leaYaC9+ROxgxNAIr2Dg6O79Tb3jSqsQIvGlQAqBdoYHvmQLA7RDzxXcEXt1fC1z
	 F94e9rhmlbYbHSgs/DC0aDO2jnF7MjQkmAzwh4mVDyPM4/QNQ7LguKdKCGh+mEizXfZjF
	 Qs/9oJKBEvBL4D4JFQyGTCuGTJC8H//3aKoca58RgKRh4E3m87hhIeJatTbgV4p2rkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2126.outbound.protection.partner.outlook.cn [139.219.146.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69E0606A684;
	Wed, 30 Dec 2026 02:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C69E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QLIhiboOOoXL5STeePH/djiNeAGbHqy37N2R3M5vMNNzkd1Qrs27vHEXvCQdFAJ2tVFvSGLAbxqZD+OIebVHSxA3qGT6a2OeaFCImfE/gJm1lG3zBVLlTzA73VqY95d2EEfNJYc8YPh5yeGliHdiyHFAtmcEmiiJTAZajOhvNwkiiiAEFE5hnDP0GgZw4uINulP3BvhnjQtQmC3m1AnXgIHvZ/aaiNyvETR/7t8RdUz2hVwYYP7a20nkii2trE6S9KBo+fLXTeffiexrWV1fUhc9xdn/+oJjd1IzyB42edqn6uDCWbeU8SBG0pEZ7c0hShM8mPrzGYk5Rw2eqi8knw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+8BbzO4wiaCAE2QAzGvIt+pu0U/XMQWHiHpw6UdyMzw=;
 b=RXMjfbjZ5yg9dDpeivGLvY56//NyoHWpwHmdK5JJPWC/UqXzEUeOqo1pjBVukOcgP862BEbvkKFlsfYB87V1q+PP4C49E7CYNsof+1bPO4ne5i9BRCCCmnaJ5x6dmS5C0kcdhwlF4b/v1SnSaibSg/e6IZK0vmIMhxasaDabWp77qHA8yPqnA9VIKYm9okIPFvzWgcNiuhCUsS5lGmbAj6rYn2sNC6G5K9wad8C8iyXtJTBe+fnrPOj9ADmTFWNbrxpFUam9OU2UKO3VnwFrS8ptvmo3ipcMmrCzFVTvgZmmPj9E77JGi1kLhT+6rm0f4DXCkYVYzjpKirbxroytLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13) by ZQ0PR01MB1126.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 30 Dec
 2026 02:10:26 +0000
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b]) by ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 02:10:26 +0000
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
Subject: [PATCH v1 1/3] dt-bindings: vendor-prefixes: Add Fraunhofer IPMS
Date: Tue, 29 Dec 2026 18:10:12 -0800
Message-Id: <20261230021014.449129-2-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 86ee92a9-d0ea-48a5-796f-08df661a119d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|7416014|261223233116899003|18002099003|22082099003|38350700014|10067099003|261022113327099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	cRK6ZOykSgqp6uXoD8EAR0Frje6RhxIBj1MhCiCfK9LyXGG3GJHbrTjpk5oAT79sw98h+lWXPxMwzrwNY6YZ/hLXR5FgWIzZaM5X/Ekhb6OSCG6Y7i/z38omvg9yqNlGEfaVEoKJXFwyJ3+ZDZVDip/KJ1y9VX7qhoMEXMRY84f2V/LjnhWfJ+TCSSek3ITmTsTJlKTHbg0jm9MKMGNzhf3yECDi33kaudp5P0g5puVwdZdxd2pMB4i3k7O8F7YzadS58dvtscgMajc4HYGakVephSPktrDp4NWvC7B6v9uj2m8q13lE6Mvlg3lZptZnnpbMWOt/og9NLcPpqPQ0435Y3UfihmMgn2Gf2pU9cfKiiZwoTUKnWzbVVgNiGfKtO1+YFRv3I3BELcyw/y2jRE2ORbaAtNWke102hHPQTmKQrqBbKuk+s8YqpEAH13WGCxbtSeAD57+qayuglh2HEvGCvPHf2syxCcb0g7auYQ9Fo3aFIt0bXUh7DDsMZ/xwE2yZGwW5QXBn+3+wQxmdfZlSdaeJoVTDLVCixqoy3DJ0qiIYaNkmTMvF7m9Tqws5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(38350700014)(10067099003)(261022113327099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6tUtCxXOSZ+BrahTRWsAIjCQX04QbqTa6RYOE557Vjs5Yofp2kwb6CYRwrwg?=
 =?us-ascii?Q?xa2DviISwDIjNBQR1FgvJPHgMFzoymXij/cz7G5mBjTx0JLQryfCmrDT/7ZJ?=
 =?us-ascii?Q?7yEFetusZr+Q88SsD48/HK29APoLPa5t5AuvBIPlyUDll5lPhDVz7j0nmDxR?=
 =?us-ascii?Q?/RrbXo5EXakkGkc/8fMrifHchqwXKBFfhVSPuaRhbAFCYZCCkl8ux6IKknkn?=
 =?us-ascii?Q?s2e8hSWvy6WMJjjm3MCzD+EFZNfPTLp8cv0+Qquqc5hGc8ZS0JVLwVcBx/we?=
 =?us-ascii?Q?ECOYNBEpxNpiv7Og/9xHK7aApx+BjHHpgU1JiUibSiaFI7Nu35TtAKWIlbqk?=
 =?us-ascii?Q?6M7LbgyVc7hsmrwB2RgN8MH3INBQAjw9MMGj0E4LT4Uw3CBVZZHxqb2f++ei?=
 =?us-ascii?Q?XzzrZyYEKGBzUkQqKkHCtTAQ20BlHyQ7qCY4/fwVhgSdFoggWBKJMzGu341/?=
 =?us-ascii?Q?h8VBpRoKHGRqj8i/jTOaeJquYekqBYTSYjgSOFrF+fNHhYN7xIMuqphH17rw?=
 =?us-ascii?Q?2smvzQn4ZhdvD8ukBTcwsY9B/O3ZibJ2LdQDoxxLMsT2+DE05LVOSSjjQn0N?=
 =?us-ascii?Q?J1JkWyv6iM4qtEieFe3738+Kf6Fyk87pppzW0Dt9QD2ODegIS7l8yCuEK9Xy?=
 =?us-ascii?Q?V/BdzbJIWNKHkl+ydlnngmQ7eA72Wk2zuIpNvOiN0wVOeLCRXq6BRxbaFlds?=
 =?us-ascii?Q?hex4qiShYOl7qMknUHzjsQz13ok7/Z3WB00bk4gYhiKWravvb/R97MLglO5a?=
 =?us-ascii?Q?boidtn1/yHey9OCvB7sn6hbDWM8QDo8goG254u9LcCftoEBbVz8tCYOZWt2S?=
 =?us-ascii?Q?ZpPkV/78g1HaBwhzUb78sN5I0A0WDwGc6vTbiq7jSA2Ymnw081ZerMi/lcHN?=
 =?us-ascii?Q?FKHSW9OOhocBK/3+yR5/AG5WYaU2Kvzyb4/wrfMQGPLGjsF7UiHL7odzrvA4?=
 =?us-ascii?Q?ZhkuLOhR8uZI65D4/mAy1likD/PMh4AWlJrMheJ83m4BJPYb4SMl6+OziUuG?=
 =?us-ascii?Q?HOKvvfG4hqSZqmKjszwkwlEQmYFSqtB4sw4H16rjYM6NVK0osYo8Pd/2l8bA?=
 =?us-ascii?Q?xQUNbOfDgdMG7H3uyvfgZvPIlsukg5U/IoaQ7hxpTSdJRzg+KspJjZMapqzD?=
 =?us-ascii?Q?r4xG9g66NYpWuf4Iv7MfKlAD+Lwtt9WJMc+PNaAdm1hWA0ZywCSwLU0UDunQ?=
 =?us-ascii?Q?27q5Rq0WLCNRpSw4+fe6uzn0pH4dp6gUDeIT8j2/kG9Dtcy9pojOPe4vglnY?=
 =?us-ascii?Q?QHlPn6kcc8pqCttWibDJzhMwJEpw2nQCPphMmy/BdXWvZN9GcPJrA0TY4vba?=
 =?us-ascii?Q?ELgd5a429b3I+I1JXdKDqGuY+d2+85wMeE1sxNor6MCu4WdwUdvRLeQZYAIx?=
 =?us-ascii?Q?2i2mcAFIYa/KUxWMnCpH5T+adLELRtYkqhgZZ0uonPf+K19bmFB+14yUl74x?=
 =?us-ascii?Q?VCrVMKNmhwq7AaQYNARyyCTNeAp5KDcYu4OriINDzauM0FSqRrk8PMsON3YE?=
 =?us-ascii?Q?f5PmQb43nC2ymoKfHvYyvr7IN9lhrseiml55xIxr5D5DL57/q9+7bRktEDso?=
 =?us-ascii?Q?FZH9IYWN4MuvNwEf1ZD1ZuGtz6fZMDda7utTUzpPU7fzvBKTYJhgFFTY1b3y?=
 =?us-ascii?Q?yCD1/ZjbKukD/u+A8OOB/Dv3CD6s+hA4BGCvZlc0OiGbwFXXrtdeniTtt1bU?=
 =?us-ascii?Q?O9wzY7mtxVedICLi2vn643Rt//ENQc9gIVqhlUJhJekubjB7C9uUbogtDHOM?=
 =?us-ascii?Q?DLC4H8Xxoy4o6Prh26G1DoqW/DSow3SQHdBM+nPn7U9PqtdpXR11?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86ee92a9-d0ea-48a5-796f-08df661a119d
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:10:26.1687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CLCwvtYn+cLAE8hvf/XeZ5JG1Pz4up8v4Q0T1POYN0bL8mqyLiLB/NiANu3As0jx/nCO5Ut6/3sxt8QQqZoCwpqIGSV0WL3r9hJeg0HUNnoV/9DMXJGmJoA4AB6zCsJr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1126

Add the vendor prefix for the Fraunhofer Institute for Photonic
Microsystems (IPMS), whose CAN-CTRL IP core is used by the StarFive
JHB100 SoC.

Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..f40124f17e59 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -881,6 +881,8 @@ patternProperties:
     description: Inverse Path
   "^iom,.*":
     description: Iomega Corporation
+  "^ipms,.*":
+    description: Fraunhofer Institute for Photonic Microsystems
   "^irondevice,.*":
     description: Iron Device Corporation
   "^isee,.*":
-- 
2.25.1

