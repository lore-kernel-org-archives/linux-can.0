Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223451;
	b=jEpEEMFMi4YylZCmF70LUsUxUkU7h46AQQ2uy90xu4Nr/hGZwDNtjvLvSHmvnhp4m3Uc
	 SEu5+tzYDdhn/LaCMLBRm5ZeOQRqyH9aaCELm09W2i2VBkkl18T/CHF8+zzG826XxWzB5
	 dDCjR31q41NYA9xY/D09w4d9mX3+VKI2h5zyokJtSxUdPdYlngBcjkO10kfSDHhTd8U05
	 sOtAItySHYMXjEffWBPnJC9f5KnrvPT8u4x2jCGFUaOMjRuTeL3+LNGeTCnzKpQgr/dft
	 JbC99kB7VQfRf2Ru5FSRPokeB9TaE5I1i/7I9OVowBorZb8cb/nC5gt1hecfcFIS1LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223451;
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
	bh=VwSXUhWwpTKJLqjpid1mKBk9dNnKhj6hqn2AdokNyDI=;
	b=2M02hCdcBPdgBpBgzJY+o4a4Lcmj4i39hdJcXKOeN0Og00+NNfSrWC9xPs1IBbEm9nTm
	 yXEOd1NSDW21MmPQSJGp/4vxsfFtqpBME6KHruILBs0lDR+ob3pzg7cHrFPibrluEi77s
	 T62LfazPy0sykdjHyEiIBVoDRNJkDkIsXhPOFDvzlz/gi6x7IBGBPM3Z90hC/sb4ammnK
	 GCMzRlMrBO2itGnkS8axJWE6i6pbCMn82+GhmLkmBRGQzN+e0+XN7J2GF9CdxyCkP4cCC
	 k0XOFnZ0zBldvls5LQ2mEwdUxdGFPy9Br7Url6vVWxK8jJ+h7lIRyZANRwV200eviSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=suiwqi7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.39
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010039.outbound.protection.outlook.com [52.103.10.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16F1606A323;
	Wed,  2 Dec 2026 14:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16F1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=suiwqi7c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fbqSruyfxYz0UhxuMd/de7aT2CfOBw4DBNn3BYQuXOFTY1afRaddk5u7gQxncHpZ0qlEnpWA3QvKW5jE9UU1Cg2R1SC987FzLmfWpCZBxeyZmYhuBD1Qay9yqCsqqa0sSmgGI4kMO5IlsCiJgRa64k11Lpb1qMatC6qbMfHjvvoNYGmQbNJLMSoAMKKlCTOAfkdEAtSkbV2iqaZuM6ucIYsl4f+2MNqEKOoDCrleC2wK35rTsQRH4YPpoxyKTb9mrEld2xk9HHa+6gWk6ViBhJO+YybvvpfpmuQYlpskjmNz+h7R0XHthoulVgDpeNvEXDKFklHH0nRCihXd9LNEyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VwSXUhWwpTKJLqjpid1mKBk9dNnKhj6hqn2AdokNyDI=;
 b=wQTFaii5b5Zw3wbM6JPPMJ5STjgHrKertXBAyZaKitt0bAdFcCSkmk1+/uWmm+gk7+wfBDJVrCdnBSCj/qWqSQN+/7MXrSlOAVSEYS8vqIL6C2Zmbxg2MbtoFxCXc46R4+5ddwpLSr9ZUSrg+voXOT4U42q9u+B9kSZ1JPKKVuydeWPMdzHtzwZESDUlqSmeQgxAb1G8/7VWBrZoFMNsjbXYy8NbkCGdFo8ZUDx6BYONjnpB0w/nBo7GDqlmijXGkzjH6N2fPH+6GNwp2pdVUNNjFpyIqJeAOBDX1ITc+TU0NNJQ8SWPnEH50HPSFQOgOljZGJptQhlI3ZwjgYFRDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VwSXUhWwpTKJLqjpid1mKBk9dNnKhj6hqn2AdokNyDI=;
 b=suiwqi7c9NHaJaE+FTHccFkG4P56ZlpEHJWRUDC56RdKwBOAPGSMRrw9o14ya0M1l8EUUHyX1ihmFLh67GzaCDuljhKaeKPTOGd+WiJKYMMU2wT8gVvHiQnP5eRCihuNvCPD9/iWqZ2EaN0FP8/efdVwzQYji3XAl3IgFjMuYAqrNvXCRuffarRc3W6hKFyt9woCE9LAggAN+USV7eFRkKREluJbX5+jBlSOcFd9VJCHp5lESWTK52zHNCNvVbK37ULxTJdSYl4Oyxn8KyxXZEnjv6NRhCbWP9wNvhWB7BBtFSGSZDxtTN5nBB/yIF9SClNtGmqIQgEkcE8D7OcUbA==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by CH2PR19MB3925.namprd19.prod.outlook.com
 (2603:10b6:610:a3::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:57:29 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:57:29 +0000
From: Liu Changjie <liucj1228@outlook.com>
Date: Wed, 02 Dec 2026 22:57:24 +0800
Subject: [PATCH can-next v2 2/4] can: flexcan: use 32-bit writes to
 initialize ECC RAM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <CH5PR19MB997156112D17AF95FBA48512ACAC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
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
 <20261202-can0-v2-v2-2-07ca7f8b58a9@outlook.com>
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
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|CH2PR19MB3925:EE_
X-MS-Office365-Filtering-Correlation-Id: 4939870a-6b35-4deb-56c9-08df5084960e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|24021099003|25010399006|8060799015|19110799012|51005399006|23021999003|37011999003|15080799012|6090799003|5072599009|41001999006|10035399007|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?V0hiQzZ0dVVJdzhBT2ZxK1lPbE5IY08zTW9vcFpYUlVyZEp3Y1JodXlZUjYx?=
 =?utf-8?B?ZGk5M1JkY05ycUM1ekJwUytPT1dybU5vYXdxOW5MaHJJNENubWtUU2lkc0or?=
 =?utf-8?B?ZWVYU0doTDBzZ2JXeWRqYXcweHhoQy9tZ0NFVVZCMm1NanNjcXZjV3VqRHRQ?=
 =?utf-8?B?emlpaXhWb2w1WHNVUFZ3cjl6RlBRU2twTXU4aEswWTdqb1lTbnpHVnFlMnl6?=
 =?utf-8?B?ME14QVlIcWd2SDlRUnNGTlplSzIzbG9sVWw2cFY3UVdoYW03WUE0L2dZSDJF?=
 =?utf-8?B?V2F0aE1EcVc0enpjcHV5cm01OURyWjQ4clVuVVdzZTYrb3g0OThXQXpZb3Br?=
 =?utf-8?B?OVpuR1RDVTU4dVgrNTZselUycVphbzVpMkFoOWVUY2hqeGZHVXZ4RHprNGlD?=
 =?utf-8?B?SkNFRjgxeTlUUG1SS2srK0xRUW8wSzcvL01lV0FBcFA4SEZCaUtYZmVacVFr?=
 =?utf-8?B?TlFteUJiMmxsZkUveUZDbmpRaXFPWjhpbzJsN3E0THJjbjlRdEkyWnhaSWRG?=
 =?utf-8?B?Mml6N1U1UmVzOW1QQjJZS251YTExaWxDcFVKRU11R3NLcVc3NzdMbUZHdllV?=
 =?utf-8?B?RFQwdjBsUmxWUGZqSmZmWHg3Q2hIaGRDR280ZGl2dElmNXBLS001ZHlwbmJy?=
 =?utf-8?B?dTh6d0NKV2oxZlAyNlVjcjVRb0FOMWNnemVtRnAyM0xhUnBXUTMyMHVzQXNn?=
 =?utf-8?B?Vk5RcXlPajhVNloxQXhHdmRuOWtHMm9GUCtsQ3NQUU5SWUhBSHBzbUtvR0JM?=
 =?utf-8?B?NzJYRXVKZjdvZjRuN0lMeGZtYm9vcU9paTNQcG5lRWxwZzhxejNOVVd6d0hF?=
 =?utf-8?B?VkZFb3ZvUzJzVHZwSGdhSGdxL2pkd1ZLcjBJc2NZQm5sZ2ZOVTlFbCt4Mmdq?=
 =?utf-8?B?RHJ2UmNXYS8zMGFESWc4Y28xbExFOERmeDJ2aVZyRWtBNG5wRHZiaDl1cUFo?=
 =?utf-8?B?NGNjMmVFeFNHUEJTc0UrK2d5T0RRcDRXWDVITXZ6U2VHd2o5cmdXV2VVYk9R?=
 =?utf-8?B?dWRFT1d0QjVmbkFZVHBjcUh3M2lVRTh5bWNFMHFWdjlhU1o1UzFJaU9oenVR?=
 =?utf-8?B?NXhnelJGU201aExBM25EZlptb1hleVJqaDQvdGN5Z1V0ZHNCa2NzSEJaMWxm?=
 =?utf-8?B?WlpjNGtwMmtNTEtycGxjbldSd1hHclIwVERjRlNkUCtEczRlWFNYcWJWNTFB?=
 =?utf-8?B?N2JPYS84dDhOaEZWaVc0QWhXeVB1TVpDNWMrNXIrNEZNVWx5SjVSTXhvY1Vt?=
 =?utf-8?B?Sy9nK0tJZGpMcEk3eUl5b0k1dmhHQ0dRTDNpeitaTXRIcGMyOFY4YUZid0F3?=
 =?utf-8?B?R2szdGV5bHg4Y0JHV1FxcVRQWW9IRmtEOFdmWTBZZkJTdFZlSVltS3o2RlpV?=
 =?utf-8?Q?QhacaotjTyta11PQQmVP/GXUlTBQdh5I=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dGlFM3l0V1JGNFN4ekMvN2grRmU5c01EekRtL2lGRE1xVU9NQytlaytVSzBl?=
 =?utf-8?B?a0diSUZXaThWaWxmbnlqR1lUa1c3TkpyUTAwMndhbmVrUnNTNXFseFhWSVNx?=
 =?utf-8?B?OGVYK0pWVHNjN1V4cXdrVHZNWXpLeXgwWHpuV01mTmpKWjNqZ2Q2cTFJVUxF?=
 =?utf-8?B?cHhJSm80ODZIQVpydEtreEpVUzc2MWRHMHZRU1gwNUtKQTJtVFlSWlhPc0U4?=
 =?utf-8?B?QWEraC9QeHBycEVac3YzS0Fpd1RZbGIvcG01NkMzUDM1OU9WVWdMcFFJVzlB?=
 =?utf-8?B?TU1yaVJMMkVFT25mdDhoU2luVlczYnZyUmxlY1l0RFQrTmtLL1V5c0FkZ0lJ?=
 =?utf-8?B?SmoxUWhVQWpKbW1oYld3d2thbVROdmVTUzFKT21kTWZ2YmpJNkYyN3hxeVk2?=
 =?utf-8?B?cEhwR0t0SEZCekViR2FIVFdQZEZJVkdnNmdCYWRpNnpGSzczbDRkZ3BsVXFK?=
 =?utf-8?B?K0ZWZ2haZ1JQTE1DVmNsa2M0Rmh5eFBmbHFvSm5YWGE4QTZLQVlSaC9ES21J?=
 =?utf-8?B?QWdqS3huU3VodE0wRDRvNlJvdTVJM0d5ZGNCajRZQW4wSXJjcFdkSWkwUlR0?=
 =?utf-8?B?dUh4eTZNTGFnRkQrelVhMVNyUmtqMmdNTkZNRzA1VUxvN0xLVk5McUVQNHZE?=
 =?utf-8?B?S0NVVGpoYkg4SVBFT09TUjRhT2pGajVsVHF3WGgxSlpFRDlGZStITFJlejJs?=
 =?utf-8?B?ZEhZOGZZaEo2Z2hYVkxuWHc0dWFNN2VrcGlPWlA1Y0l6YzZtOU1xSFZBRStv?=
 =?utf-8?B?Y08vSmw2eUo1ckV3YnR5UUsxU1hUc2pmcC84SEhINzByUkZDb3hEdUc1L3VC?=
 =?utf-8?B?V3QrbUxzU0lSQnF5VWYxRXNaTmNqb3Z6NThOZnM0b3Y4ZVhYRnZlREVPekhh?=
 =?utf-8?B?QmJFTENYY2JyVW1nRGtTUG1KK1lhWTUwQXBhay9YMVNhSHV2dTZyZWNhYmRu?=
 =?utf-8?B?cXYwbTFQRDIrUUIzTFR0RVJyZWNSUi9Hd0FJNHFrNEdvNE91dmdWSU5XV0RX?=
 =?utf-8?B?bWtMelF3cm8xL3pKZ2Zldzk4ZWlGa0l3T2FCV0VaMi85TXRkZ2M0RjdqaUZB?=
 =?utf-8?B?cU1MNUV0RjAyQU91SDBzKzc3TlVyQzNwQUtlTkVFT3BGMEZlRktYSzUrdWt3?=
 =?utf-8?B?RGtjY284dWdWU2hTNzZIVHNObEVRc2h3emdMdXRvbkN6SU8zT0o5SkFEN1E3?=
 =?utf-8?B?RGpBcnVyUjNzL0dlY0VXMVdjTk00b0dVLzJ4M3dKZUU0MTdYVlZoS3VuR2sw?=
 =?utf-8?B?STJNWFlPRjY5Yk1ESGtvSDlMOFZPL1VaaUE2Q0pCaHlDS0t6TVZuWTk4aE1Y?=
 =?utf-8?B?WVJiVmV4SFE2aEtseEl2Wm1QV1pRdjlHcVpIY3d2UjEvcVZ3MUNOc2k2NG1V?=
 =?utf-8?B?b0VtNUdzSCtxa05SaTJOUVF6Sm1Fb05TaWwvNExkdW9vVU5lT2JlVVJGSy91?=
 =?utf-8?B?N2VLVmpuVWRzRXRBQndLOGlCZ3NJSE94by82d2VEcmlqNHd3Rjhncnd0K0Mz?=
 =?utf-8?B?dDl2dlZEcTNHVlJhWDA3dEg2NlhKZWRTRUFTRWlGUDlQWWt6T0FCMU9TRmpj?=
 =?utf-8?B?TXlkOUluWjdzV0l1YkpOL1J1K1p0Z2Q5R0ZiRXRLVEdpU3JrVXJ6RnVwNjNi?=
 =?utf-8?B?RE5EbExvRTUrczY2QTVMbHFpR0pYS0FGTStObllkMlkxdFVWOVlPVTN0bVA3?=
 =?utf-8?B?MkNuZHNETUJReXZ5VUhPQ05scjB6M2VBWXRmZGp1NGV2VXZFaXg4c2Q4TWEw?=
 =?utf-8?B?bVFKcUhUL3NLYlhDZHpYak5jQjV4VGR6aDBsUzNaUWkxSVdtUVF3cXRnSjJH?=
 =?utf-8?B?L2xHRlZLMlJzRlMyYzBOUlc1cTBDQ2xkTkNXZzFuQmZvSUhGK1gwZy9DTTQ0?=
 =?utf-8?B?bFUyNFgxL1FFZldiL0VtTGQzaVhXbVZSalpteTFRNG0vcUE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4939870a-6b35-4deb-56c9-08df5084960e
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:57:29.4822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR19MB3925

FlexCAN has a 32-bit register interface. On RV64, memset_io() can
issue 64-bit stores to aligned I/O ranges.

Clear the ECC-protected RAM in 32-bit words using the driver's register
accessor. Clear the second RAM window only when CAN FD is enabled.

Link: https://github.com/orangepi-xunlong/linux-orangepi/blob/ae9e974d3e19f460b6397bfe8f0f1417a073ce05/drivers/net/can/flexcan/flexcan-core.c#L1382
Signed-off-by: Liu Changjie <liucj1228@outlook.com>
---
 drivers/net/can/flexcan/flexcan-core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 86b40abe9..6febf0c08 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -292,6 +292,8 @@ struct flexcan_regs {
 };
 
 static_assert(sizeof(struct flexcan_regs) ==  0x4 * 18 + 0xfb8);
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init), sizeof(u32)));
+static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init_fd), sizeof(u32)));
 
 static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data = {
 	.quirks = FLEXCAN_QUIRK_BROKEN_PERR_STATE |
@@ -1354,6 +1356,13 @@ static void flexcan_set_bittiming(struct net_device *dev)
 		return flexcan_set_bittiming_ctrl(dev);
 }
 
+static void flexcan_memset(const struct flexcan_priv *priv, void __iomem *addr,
+			   size_t size)
+{
+	for (size_t offset = 0; offset < size; offset += sizeof(u32))
+		priv->write(0, addr + offset);
+}
+
 static void flexcan_ram_init(struct net_device *dev)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
@@ -1372,10 +1381,10 @@ static void flexcan_ram_init(struct net_device *dev)
 	reg_ctrl2 |= FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);
 
-	memset_io(&regs->init, 0, sizeof(regs->init));
+	flexcan_memset(priv, &regs->init, sizeof(regs->init));
 
 	if (priv->can.ctrlmode & CAN_CTRLMODE_FD)
-		memset_io(&regs->init_fd, 0, sizeof(regs->init_fd));
+		flexcan_memset(priv, &regs->init_fd, sizeof(regs->init_fd));
 
 	reg_ctrl2 &= ~FLEXCAN_CTRL2_WRMFRZ;
 	priv->write(reg_ctrl2, &regs->ctrl2);

-- 
2.56.1

