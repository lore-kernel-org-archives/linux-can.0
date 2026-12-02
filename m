Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223460;
	b=fWtyQF5mrf/xsd2ZzQjJP6gLNafLD8WIkbTb7njUHzTK8cD9zQFHFVnY7HGP8i7zdMTZ
	 /+1dkgyWvHa5CODJGuwDvLx0uYwv5iIaqQZW11Wgue0VlqPwogMgKMPiitQXosSAX1mac
	 GTr9gfWpktGwX0e0OgPa8gsFhtAbZYHELVdzsLbAFJ/2eOZOPIXLFzbXqcGFjGRo5yCUp
	 ven+kpR5S6hQ+THKBGXdTNpxe19oILBuqSK/9IO5vDJtIH9OCQMApnzF9F2/XNkuPxeHQ
	 z0uEMeqBdNFebPdbr6v6wggytGnsEPY5+5T7pPJ96bU6tUk5GENO/+KEx4o3d2Mw6yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:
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
	bh=xPxcw0JAHcW3s6OzTdP0JKTnexxnGcrZPqivjTkPscQ=;
	b=v9T15B4a86ktdJtvnZK/vlyWrFP/zybi94L/FwBdH6m2m/sYTWEYqTA1bCsnYNNa8xAd
	 AZ6z6Sh+mtF25Gtss2G6c/ljyQxhXpWi8VFLQc6dDMolvJm1SzPw6HPkpMSJfG1mSczKL
	 RrDzOjJIpWPiVq6PYs565Pi4WPGerQNAeVr0DSowSpX9V02vwkuYLJTPtbjwayLKYPzd9
	 O8CNLf4kWoszUv69Q8oAxkbDueLwgodCo8sANkItl/38xhi/52W2wDm8KjPl1DBRGzfuq
	 z0eS9Xjsiroalm8QSq08F+evruMWxN7QFUQwMimKTXvMBaxZcJ+4MgTKMXAVKGgmDqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=f9E9z7cJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.6
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011006.outbound.protection.outlook.com [52.103.1.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83656606A327;
	Wed,  2 Dec 2026 14:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83656606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=f9E9z7cJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x+qDea7ZyF0M7dSrw7smWRSolRCLjXF/lud9gQj1oEDeDpxA53wIzcrk8RqiqG6kY0zY7dfLgWNiiC+7NxLs6+omMfw3F1TUOlwl3s7ADEFOeRC+RicB5csxpzaG4Ezxj0Erbcf+S3u4LIsw39g8ZrYW1EJB91oRQ/nYFbrdwwzvBmczY9NsyQpoxvz0YJ8lZCICTY58VXYqBSzWC2FOoqg45YNeuq2813ymaTXXo8aGAKpgIKDfvPu9B0eXUMVukan3iJ5Nc7Y6r0MSqfOTfM1dUnokCVQgIBZeL9sHmzp6VBccHkcOPflnR8kJYzuMckoS94FEDHbsalCTmLvPJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPxcw0JAHcW3s6OzTdP0JKTnexxnGcrZPqivjTkPscQ=;
 b=hg41k5BDVOjiY1ooE9lDUgpixjsgMR9D02ZG2dXQAOeK4RTPO5knjfQj8T5WmeXQBvWOiC9CfQDOc+Dts/TxXdLNqNFBk4EbdELFPWH4Wtc5sbmhUNLqcY9rt0wWZekpH6aQiysGnWswYiphYXPpguYtGCDbLdQEXH9FC1cDyUhlr3p4cKchHaiQv13ogQZGnHSCE/mzgON4JaUllFIIa61A/CVuowouRBcjCWKruffAakbouKs9mFCx/EF/P2sUu9ctmm3pXxomggJhOAJwMBdcd5ZpuOekGYA+GmxEjsVclEczS6vefFs6s8rlbcF/xNygt6yDGb5RMKJwSnjwDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xPxcw0JAHcW3s6OzTdP0JKTnexxnGcrZPqivjTkPscQ=;
 b=f9E9z7cJtGDDNm4pEYzkrJ5MvLAbsYgHAhDXCbQeIZzHBFr8SFqMIPm+7VkdTUIlio6n4BaBwsQetbb9xyHji9a6ALpBM6aXV4uxoBpc3U1HcgoaHOiz/vCORpgiGToHNgDQ7oHzJFWVJgLkjPvioIjntdjrbc5y0PSKWSxUHH8C/Rsvov+d3yiL/wVRssdwDotyj8qIRoz7ODMkogRYDintTx1w/lp+YGOjfDe+HnyOxMBw57EexKSv2psb11Y67Ba49NuuPojNvzYOJ534OFTnUfIdtTvSML9MmjDwQeCHBnA8ET1sFgw/Gl6UKgSUxcf/SbR3gg8PRg2oKW+fqg==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by MW4PR19MB6933.namprd19.prod.outlook.com
 (2603:10b6:303:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:57:34 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:57:34 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Wed, 02 Dec 2026 22:57:29 +0800
Subject: [PATCH can-next v2 3/4] can: flexcan: add support for SpacemiT K1
 CAN0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <CH5PR19MB997156B56002BD8BFD3AA70031AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
References: =?utf-8?q?=3CCH5PR19MB997156F41FAD95AC9CE2D38588AC4C2=40CH5PR19M?=
 =?utf-8?q?B997156=2Enamprd19=2Eprod=2Eoutlook=2Ecom=3E?=
In-Reply-To: =?utf-8?q?=3CCH5PR19MB997156F41FAD95AC9CE2D38588AC4C2=40CH5PR19?=
 =?utf-8?q?MB997156=2Enamprd19=2Eprod=2Eoutlook=2Ecom=3E?=
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, 
 Yixun Lan <dlan@kernel.org>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Liu Changjie <liucj1228@outlook.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SL2P216CA0107.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:3::22) To CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23)
X-Microsoft-Original-Message-ID:
 <20261202-can0-v2-v2-3-07ca7f8b58a9@outlook.com>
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
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|MW4PR19MB6933:EE_
X-MS-Office365-Filtering-Correlation-Id: fe8a82c5-ac2f-4485-d603-08df508498e8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5072599009|51005399006|6090799003|15080799012|37011999003|23021999003|24021099003|19110799012|8060799015|25010399006|260925184616899003|26104999009|3412199025|440099028|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WURyL2NyYk5GS3JCRHJTbElEenRCdlhQMzcySDNtVmZDK2ZhbERCanhTaUNa?=
 =?utf-8?B?LzE2RHZzTHRmREdxeVlTQzBnQUVwMzF6QzYvOEc4SEVFcFZtK05aVTlCVFIx?=
 =?utf-8?B?VHFmVURObk5WNUIwMXgzcVNna3hxN20yS2JWUUI5VWEwamdmL1EySWVsQXRY?=
 =?utf-8?B?VWY4bUxQU2l1Tk9hRTFTQXRoSDVQaWZSMEZEOTVYWmdSVXl0cEtwOW4xTGtH?=
 =?utf-8?B?MlZuVERmQ0ZKL21GS3VOUUJEMkt4Y2F2RjE3UDh4OXVhbGh1OHFMa2VaZEp5?=
 =?utf-8?B?WFpQNFZDbUJxczl6THdXQXhWbUVPQmZWQ3pucU0vNlRueXFETWlPWmpFakJL?=
 =?utf-8?B?aVQ2OWpnRDVXSm0xYXE5bDVzVXZDbFpGOEFEMEVQVDlPckIySHhXbUMvSDUv?=
 =?utf-8?B?T0x2djNSK2MvSkxHbUpCcUYyRjBPZjJGS09IRkVDVlpmZENFelgvZnVVZmtu?=
 =?utf-8?B?YnZvUGZKTURmdk9RUXN5R0djaHRBbEw0RWtNTEQxeXVIcllyeWZKUnlRTEtm?=
 =?utf-8?B?Z0g1dWpiOE11SEFrcEJsRU5wRFRLdysvOVVSTDJWb3FSWHFCNWc1T2RuWkZ1?=
 =?utf-8?B?UU9UQ00zS2M2a20vOTZicndDZkt5VndCc3B0eGV1NWNQckpqK3BmZ2NtT09X?=
 =?utf-8?B?bVFvYzU3WFd2VnBSL2NacUIzcjNJQ3RmdG4wK2Z3aktWaU41bUJVdnhEamV6?=
 =?utf-8?B?Kzk5dXBRQ2Z5WUhEUE5Kd0I4aURsZXFMdDJSMGFCMTIyQzloUzNobjhualc0?=
 =?utf-8?B?SjcrOEtxb2pvOElXS1hXNzNzdE9CZlJSUXEwZWRhdU52T3A0aWtneTAvUUlU?=
 =?utf-8?B?VVp4bHNRTm5PUEFlL2g0ZkhlOGk5bU96UnNTVlJUOGkzNWZoRkNlTEZBR0t5?=
 =?utf-8?B?UjF0amR3cmozUkJSbVJxWUNDeHBZQ0dvMzZoaTZBdFk1ZWcwSlFPOHRVSXJI?=
 =?utf-8?B?cnZuek1OcnhqeHhNSk11ZTJCd2o0WC9QVmx5SGc5OTJIRGlkUEowdkpXY3ZM?=
 =?utf-8?B?cW9zYXN1UURKeEZWczYvcVNrWEhQOEhwRC9vQzNXVmwvSlFEV20rR0RrY0N3?=
 =?utf-8?B?RThoa2FnT0ptL0JHSXpGZ2ZOVGNvN21ERzgyUmpzdk5lQ2twZTB0alRVK2ZO?=
 =?utf-8?B?YlppVElvYnNSTEd5NDZPeTMzdE4va3RncXNaampSTVg3OUY5OSthN2VXN0dq?=
 =?utf-8?B?ejdqSHFLbFVSTXB4YnJaaXp0aDJ5TSt4OUZvbzJXZDQ3RFdqajR2TnUrVnFG?=
 =?utf-8?B?K2dDQ05UR2dzSDZvU2pwV09UUjFiWHprRHRQdHpjcjM1eXdNanBYZkt2TVMw?=
 =?utf-8?B?aTk2YnVHMXp6ajRYQXR3TUtVL1JBdmJxbWl6TmIydjVVclpqaVRNOEZKY0Zx?=
 =?utf-8?B?aUZCN0FOUHRaV1d0RGtJczYwRUJ6TWpDUjVsWmRVem92MFY0VGhZS3g0UVpm?=
 =?utf-8?B?bTlTTDFYZHE5ekFBTU1NWEdPT3oxOGdOWERMcmt3PT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nlp2QXJLRFEvb2p1bnFDZlBGWFFhcFBnUmIyZytOZW1nNkRZcTlGMjIwRG5m?=
 =?utf-8?B?VFJKbXNCNGZERU1ndTc2QmhrVEwwcmhtSHk3dC82aTJ3WHZlRHh2VlN0T05v?=
 =?utf-8?B?WS9haE1ObzY3bmwzMTV1cHMxalkzNjZiK3FIMFV1cVVMUnhuVXlXTDFyWVkz?=
 =?utf-8?B?WUFlTlFocXZraHI4Y01ZRUEwc1N6eUx1a3VxZWVNam1mNmk0Rjlsa1JZUWEw?=
 =?utf-8?B?YlFENGl4YkF2cjJVMkJjZ0V1ZHorVVRyR3FSRnNlTkM5V0NKZWYvUHhiWHQ2?=
 =?utf-8?B?aUVISzJXOGFQTUdTWitXcGI1cVV4UU5lRmhVRUNRUXVYVW5DVG1Yb3VrR1Jh?=
 =?utf-8?B?QXNTd09LUjl0Z1orWFpTcW03S21LVGxOY3RPOS9nOGtreEluM1kzOTd0SU1H?=
 =?utf-8?B?T2FpaXZudkt3UlRDYnNORkg5WENqcE5jYXF4RW9XK2hVdEVxRjYxTXhKNng3?=
 =?utf-8?B?eTN1Q2JrM2pUdzI5VVp6d2JDYkRUcU9vcXdFeGpBY3E0bnFpSmtITnZvRWJn?=
 =?utf-8?B?bzAyMkRMTStwQ2lVQXdKTmZyS3g5Y0RJSnZCUUxQdmFyelZvQklhR0RLZW1J?=
 =?utf-8?B?Mys1ZXJMYnVoWWZ2ZUsrcHJIZmsxNnF6N0hOdHE4NDFTTXIzSXRIdEEyMms2?=
 =?utf-8?B?eVFjd3VnU2I0TDN2Q3VSYnRTc1lKQnAzRWt0VXRlZ0ZOandXUjd1dzg3aEZ3?=
 =?utf-8?B?bjJoRUtCbm5PYjdYUXVQWjRnT3FMMTlsdnllV0FvblJxZGNDOGU1M04rU3R2?=
 =?utf-8?B?VStkaTFQZzk3eWdoZ1QycFBsSXBjZkVuTXUzWk1vSVN5c29iV24yeVc5N2hW?=
 =?utf-8?B?Q3dFUjJ0dmhnMUpaZzhNWFBnM0hmdm5SN3MxWEFoWTNOQU9OTHJVRjBGdDRM?=
 =?utf-8?B?U2prK1RZd0JLT0dCZFFadXg5bUYzcTlla3dtNERFdFJ4a1JPL3kxREZDOWtp?=
 =?utf-8?B?bktXNlBkUkNKck1DMGNaRlErenpBZWllSU1Dc2hMZjV1Zzd5bkZaQnlobERm?=
 =?utf-8?B?SGdhKzMvWmxSdERHNzhxL0c1aFlleTBESjgxd1pwTnU1NGlZemI3a0hEanVM?=
 =?utf-8?B?WkwrMUZXakk3M0JoVWR5aTFjQW50NFJncWJzQ0tRcFVzMkV4ejZabldrR1Z5?=
 =?utf-8?B?Sk5CZlRxMXBhcTJsMlN1bXR1dkc2c1JKbE5yenZEcUluK0lpbzdIMkVVdWxH?=
 =?utf-8?B?dU1hQlJackFOSlNHclVGMWtaendFeDdpTUYzT1c4dUdocVhsdWczbmQrU2N0?=
 =?utf-8?B?S3p5U2t2dWgwUHEzY2Vya1FVbFpISUMyVlhSYXd1SDcxNEVlbmpOenpFbkVs?=
 =?utf-8?B?c3lpendaREo5SGNTSC9rVU1NaC9iMFE4SzlEbmZHait6cC94ZE1oaDNMV3Bq?=
 =?utf-8?B?Q3JoMXBtd3h6dCtYY2xuRG9Pa0YvemVEbmNRUElSNUZSZnZHSEVGRjc2bFZZ?=
 =?utf-8?B?TnFiT016ZEhTUmljblRJTnRiK1NxQ2pTUit5eE5MSWhsU3hpWjNQeTRmZDhL?=
 =?utf-8?B?Vjd2U2FscVFUeHExd285WHVBM1JjYmpMdnhLL1NRZXByTWprM3hEbkJkNnFZ?=
 =?utf-8?B?Y3pUQXpQQTQ4UlM5MzMyaThrdVp4YWtwS3Y2d1RHTWEwQ25wRDJ2NTl6RGoz?=
 =?utf-8?B?bi83WFp3R2dBajdtSnZ6NGxldGkyUjRDR3ZEUk5VODArc0Zpd2loK1BvbWRq?=
 =?utf-8?B?enhsNGJQK1pZSTlhbG9HcmtoWUtGS2ExWkRGby9GQ1FpbHdtZEZ0dTZpN1JJ?=
 =?utf-8?B?Ym02Y2w4NEZRTkNsVWxjRmpVTkpxa0lVdk9lM2kxeTlvdnBpNUhadDMzQ0lv?=
 =?utf-8?B?ZzhSMm40dkZ2NTFnTXdLTVBZZi9hNDFjTWxHZkVwaWFscGR4ZkYxcXBPOGVQ?=
 =?utf-8?B?MkNKTmxkMmpMbHU3OU4rT2lmeFNKQXAvMm1FaTRTT0w0SFE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe8a82c5-ac2f-4485-d603-08df508498e8
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:57:34.2306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR19MB6933

On K1, the RST bit in APBC_CAN_CLK_RST holds both the register interface
and the CAN protocol engine in reset at power-on. Enabling the two clocks
alone leaves the controller in reset.

Match the K1 controller and deassert the reset before register access.
Request the line as optional so existing platforms without a reset line
can continue to probe. The K1 binding requires a reset specifier.

Signed-off-by: Liu Changjie <liucj1228@outlook.com>
---
 drivers/net/can/flexcan/flexcan-core.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 6febf0c08..84727ff45 100644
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
+		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
+		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR,
+};
+
 static const struct can_bittiming_const flexcan_bittiming_const = {
 	.name = DRV_NAME,
 	.tseg1_min = 4,
@@ -2079,6 +2088,7 @@ static const struct of_device_id flexcan_of_match[] = {
 	{ .compatible = "fsl,ls1021ar2-flexcan", .data = &fsl_ls1021a_r2_devtype_data, },
 	{ .compatible = "fsl,lx2160ar1-flexcan", .data = &fsl_lx2160a_r1_devtype_data, },
 	{ .compatible = "nxp,s32g2-flexcan", .data = &nxp_s32g2_devtype_data, },
+	{ .compatible = "spacemit,k1-flexcan", .data = &spacemit_k1_devtype_data, },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, flexcan_of_match);
@@ -2099,6 +2109,7 @@ static int flexcan_probe(struct platform_device *pdev)
 	struct net_device *dev;
 	struct flexcan_priv *priv;
 	struct regulator *reg_xceiver;
+	struct reset_control *rst;
 	struct phy *transceiver;
 	struct clk *clk_ipg = NULL, *clk_per = NULL;
 	struct flexcan_regs __iomem *regs;
@@ -2156,6 +2167,10 @@ static int flexcan_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
+	rst = devm_reset_control_get_optional_exclusive_deasserted(&pdev->dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(&pdev->dev, PTR_ERR(rst), "failed to deassert reset\n");
+
 	devtype_data = device_get_match_data(&pdev->dev);
 
 	if ((devtype_data->quirks & FLEXCAN_QUIRK_SUPPORT_FD) &&

-- 
2.56.1

