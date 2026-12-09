Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814470;
	b=YFwulcGaxrp2V++HNVcNUs6FY3wx+UpzLgPMIEYpN3D99/Sdpfai9UmZE0juOivamzcW
	 imNZskbEEofunxkK7loBHTAT8dEAXEGc2QxPawO3tKaJt3WON0MTHBv/YWJQxoV3T1P6p
	 2Qvli+VbPUsqiRdwFSQPvW/vbGbW6Rt5sfjvtqu/9KhqFN84UGnwc3if3U6vBqc+pc5EH
	 EDq327dnshYZ5n07t5WR2Qzkc8T9DojJSMdlfoVG77WB5efa3UQFw2cs+tAjs3XQDGwez
	 TUhIRAEYegTYhFKXpMS3KxagB6AE04h9xwEU+YJkqBs7k3QRPJU2hYJVoLM6Y7MTo+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814470;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8EtYZ8YPBYlsoIgEgu/T2I/sYPrgzq1e9wBDNtkRm+8=;
	b=0Iw89kdJg8udz3ev+gCJ9ZIW1nhN7CQMrHWC0ywNyzqiq93eVuqYy1i3mB8BGyBsRwzk
	 lWQVHLftZ2mBa6hULe5/SY3nMmIgOwompXGjtLf+AYgb3icbIjIyvUXKgZPmrfwjRAoUM
	 /hk+jdFWfu8c0tFq+ZMvIhbJoJJ95qGEwqzvvTXncA2jqSVXIe/yJ1BfueC4cFwRa/HtC
	 wqn+GYx876usdo5flq6G2IcEoC7jjgvscdsteW+fVLeVJGD81Jaz2dSEbqnAMlwPe4UKI
	 VQ9Gyh+LOocC/OFBU1lY5q1OMhrLB5Q+cMhdwTFvBmOba/igbYxSvU+FeHe5SXsuEgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ZT52K+qo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.112
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022112.outbound.protection.outlook.com [40.107.75.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02917606A31D;
	Wed,  9 Dec 2026 11:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02917606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ZT52K+qo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AZrLds5Ezj0B6lErw7Mcf3u2wY+Oqt1avIO+Zmzc/3Aire05m23BzHzkE7SjriZkEF3evbI1rBPORhn61x2Kkx9qpaiuW7XDm0zbOcWQNwqxfTrosxfixcCxLTbCV90TQYh/aQOxBmh9L2FS/0YaA7p7NztPuhgyDt4HHJ0v8/UIzcd/BEyRy1prVucDxS6RB4ijFYyheGRdCSCPrwCs2fTXCot6VL6lUqURyuutlHLYIg//khO5wEKn2abDRvxmTOJEh5qAO6gLAKxvCIwnUWIG8lqjuo7hG8u967VZarnmJACCYp/8X45qjUn96Fi1+3p8TTb1eijoxECbGVUrxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8EtYZ8YPBYlsoIgEgu/T2I/sYPrgzq1e9wBDNtkRm+8=;
 b=HeWv2iDEmKRdz+zkQRqgwaHfS7lzJOFfup7ndqYD2pPVS7bbW4d+1B8xBOAtmo5fxYsPyIi1nk6VoYfoRnYi/1PJXe9wl31o5BuzwDAmAJgdVz+HYvYU9C2wFWjpHc36g9TWbDKhG30fNkR8ZzSh8ogD8NTMmUy3h9U5qAzxf14iayFOaKI+NBGm4mIwbggRRJn8BBDn+4NLpoAXE/stGo2i9wov5GNac85o6kHf3iY89Fylbq3R4zopiSwKE6u/p1I65nVrTJW985+hEGdu5Sk+chuor7FjHTkdJjWMPq1bn7Axj8TvI+zjT8pRXmDSfkxH4IAqVlW5jYXzJgZ/vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8EtYZ8YPBYlsoIgEgu/T2I/sYPrgzq1e9wBDNtkRm+8=;
 b=ZT52K+qoHawSDPjE7t1yepTd88DWMTt93HCtzqELCIZTRy7SAQXZHWPY4ptdxNHTFwkLkJE98H3YVrj5iaIVUnM9PemDV7PdzR7nivZxytA7M49KFDFgdj78yFGFSKpUL3vZuhBp5ftJHlUDXbsKDT6Ji8bKXKyQKicthc4ZI1gR5T7ceD2YOvqz2pcQfGMnU74JEZJpYUPyvPJBVYaWOC2lq3m5L3iddT9vtSwnPiR3b/loa/RQnRrDjoQSj3uXo7v5PE+JF4rMssap3sVPt2FmsYJ21/6ylNTIJoJ5iATLWpIEGBFdH5N1D5IaxmBujpMTaJ/GLuMCBMjOs1PjDg==
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com (2603:1096:d10:5b::12)
 by SETPR03MB10641.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 11:07:45 +0000
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12]) by KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:07:45 +0000
From: Zelong Dong <Zelong.Dong@amlogic.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
CC: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-amlogic@lists.infradead.org"
	<linux-amlogic@lists.infradead.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-can@vger.kernel.org"
	<linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Thread-Topic: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Thread-Index: AQHdht/DG8QuAGUweEi60Qj00apqZLdTkCSAgAD0egCAAAGGgIAABvWA
Date: Wed, 9 Dec 2026 11:07:45 +0000
Message-ID: <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
In-Reply-To:
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KUXPR03MB9689:EE_|SETPR03MB10641:EE_
x-ms-publictraffictype: Email
client-request-id: 2a54cd13-db5f-440f-b176-5c70c5776d1e
request-id: 32665e3f-7fb9-4eca-4566-08df55e4a734
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 biPXQtaEiggITEtwn+N7TStj/0c6CLP3WddZeiIcEGQqP7yKz+qMAruTq8kt2/hL0bPVtSd7riAUL1PBrUZNBF1ZpOEqV3/O8/6NdkZsgd1N8+DH4fZ1mYWzJy7hUZaM1CrGO6//D+UEZNwqDohsgd++Yd8wulA/xaKmOFmiQzRIEImSzTMufSl/HZqkjN9En9tRF6JvwrSq9emre8sfNqxD4nth43sfxlgaSpxcZHBHiu5eptl4m5IMcMo3icvyaiPtrBs5SGvhgGBpvHaTJceTsn6jg4MA0HSSaFC8PWsp/dpPXtAJR/1PyYwbi8kBlhc+vEoCNHGumzXP3o6fkgoBe2duqOnkEuhuKsgTb8QKE/bqbzRruCGjTPq+FqGcr3ymEKwxmCUaVIYxF5xCn2UQyOB31MFFKFhWzGl5fcd2Hna91qD8Xcs0f146+Gx/8ELimBERISSm+7o0H+C7NI56Pn11QiOZhGNWGeRzXYKjjOJWrrmS7bFN/p0GamI1NJrasopgWkwUDTVbYsRsNjviwzo58pb5bh9JbpZoYOj9KadW0W3O5KzQE8LRCxr/KCKaRHbD+opy53O4oHkVHdTKlTyEPIewxCxrxqrZWXM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZTBMeUZHWStUeVhpcXpQMGhZNVNJK2ZQOE9Cdk1jQ0JOdUVsb1lHYjA5MkIx?=
 =?utf-8?B?NThQZER0RlEzaE8xY2RlZXVOK1N4Vng4UGhmM2ZJMGVMYldOZmxMZmFHeEhX?=
 =?utf-8?B?RllpbjR0OGpPZVdGSE8vbngvUU1aNlNJUG9zdTV5b1k5cmp6TXVDRnh5YXhm?=
 =?utf-8?B?bUhxeDRMU2dNWkVWbXRtNkhDRU9mcFBTVWFNTkMvbXEwMURBYkZtcEUwSXlN?=
 =?utf-8?B?UVJiRURyN1lrMFk5NlN3VFZYbmU0aXNIMUpEMmNGaTVCRTgzd0MwVXNGY21M?=
 =?utf-8?B?aGgvRnI1SnZ1SW9tMW56eGtTQ2RVemZNUE9BSFlTT2dBbnp2MDgxdnRhT0VI?=
 =?utf-8?B?ZlYveXFrR1ZyaHpQNmg2WnM2SllPYUVvbm1hQTNzNlBNZjJGNnVKbHlxTGdy?=
 =?utf-8?B?c1RnWlI1TEV0OEFnaWpVSytlbzMxQUVIcXRUUmFaRHRLbDVEWnBteUFkbkIr?=
 =?utf-8?B?bWR5U0sxbmdTRlErYXMwQnZ2dTZLR0RucHRwVFd0VHBpRkp1cW5BdnNva29u?=
 =?utf-8?B?SDFBRnVXcVZCS2N5NC9jaHFUcllHSzNIbXJQR0p5ZHk5MERDVWM5aEtlYTFl?=
 =?utf-8?B?d0hsVlBOREdNd09Ed1lQRVF2NHFCdWIrTjR2b0FEcERQdUI4YzR6bVNBU0NB?=
 =?utf-8?B?OGczckRQNWlHaW56KzJLVWEzOVdET2I3VGNFTjIyalZkQmQ5RldHSGUyMmtY?=
 =?utf-8?B?blF1VWJsMjNrZ2ptQkpieXJvQ1VXT2pvd2R4dDY4OGpxYlJWWGNSV2lqaGFC?=
 =?utf-8?B?cG90T2xzMGVzODFBSG9yWVVXaFR4NWcvMGwyUldiVEtMYjFhMW1OVWFpNmtR?=
 =?utf-8?B?QUgvMXgvZkZXaVZvVU1ZL1Z5bXdBRm55TUZrMU9FcEhhWURpOXh6L0FxSDd3?=
 =?utf-8?B?WlFsbS81T2lHUUpleXhDR3dQcXU1N2oyTC9mWlBrc3pyWktHYTRRWHFuMmdC?=
 =?utf-8?B?bWZEeTNRdExvWjhDUVZocjBRVU1ZbDJkSkJzblNZbGZIOE9YUjBOWXVhazhi?=
 =?utf-8?B?TkZvWlg4VXIvdGdYYk9OdVlQTXdIN1VCT2lsNkN0bDhrMkZ3aDg5NXN2Wkc4?=
 =?utf-8?B?M3dZa2tpTE4vNmUvOGZmT2R5SzdaT1V2S3BMbnNENHIzNG1jSldkZGRNQ25n?=
 =?utf-8?B?UFRrcUpaSk1XT0RzNllMSEtkWStvcnZGaEdPbHlZOEJTSHNtUlp0L0FaUEF0?=
 =?utf-8?B?cERuSjlFMDUrQWR1cXQ0REpRRU9qTEJxc0p5VkdkdlFMemhHNmx6YS9icURT?=
 =?utf-8?B?eTdjWDhaU293U1hpVllhL1ZwTVlzNFpSaWRGcDRLVk83QXJLSFB3S09CdXB3?=
 =?utf-8?B?U2NpeFlkUVdSN29ENVNCZGtwYk9TRm5SbW9ScUVCRW52VW04WE5DWXhrT0NJ?=
 =?utf-8?B?My9CYWR6K3JBc0pzdVF1ZUVTZitHc0hyVjFCa0dkQ0JRRUdDYXA0L1ExT245?=
 =?utf-8?B?cnhpZ2V3RE9yY2Y5QWV1K0JjLzE4Y3RQVVNMTHpPU3FyYXROY3pyMTNOZERp?=
 =?utf-8?B?bjQ0VE83M0xJdVE1UzZteDF5d3dGMUhIbEVOUWNXMmhBK1k2ejg3dm52Ukk3?=
 =?utf-8?B?SWlqYnRQdStRZmdQY0VQZDlwZENybGhUM3plQyt1ejJZaDQ2WDRwb1Rvczla?=
 =?utf-8?B?MDMyZS9udTRTM0FRQXZIMnRmMnBaNEpIc01PUXhodXBTemlmeTR1TjNyUWYz?=
 =?utf-8?B?SlNkRjhpV1Nyb0RYQmJIV1JjWERoc3NKM3RCdWZNYnd1eVJmay9kMkdjQlln?=
 =?utf-8?B?QjRvNmdiWXhMbktNSzhNdVJ6Sm0xYjlxeUkrR2NyeVR5allKTlBWME8zd2xG?=
 =?utf-8?B?U3dLazFnVUxYYjR5dytZM2JEaW5HZmcxSXZ2YWo1dkNTRGNGOGVub3RxbTFI?=
 =?utf-8?B?Q0FMR1V2N2QxMTdjeERWczU5Q3VNblpVd3Vtc3RWbG9yaEwxTUF0V2Q5bE9V?=
 =?utf-8?B?TVNYN0RZbFEzL003OXloYTBzd1lDenFLVWdJTGZKdjZHUXkyWnJrLy9lYmFU?=
 =?utf-8?B?RVlZd0dMNG9ic1lkRGI0M1RES2ZjS01aTjRydTJrdzFzekY0WnJQVk8xdXVw?=
 =?utf-8?B?aDBkaWdBRFNmYmVqaHdybzZ6cjJ4ZDErNWJES1FlQkVLMGZjYVBjeWhnOWpX?=
 =?utf-8?B?Q1g0TlVwRTc5U2xleU5QeHpJRVdlZndUVTFQWGhZaStEUUFjeWJwTm9hVEpE?=
 =?utf-8?B?SFhHeW1BR0lRYjlBbHozalR3K2EybDhINjgrd1F3ODdPSmg2aVNxV0p5MFJa?=
 =?utf-8?B?dXdWKzFRZ1dsWnZQaXFvZ0JYaGhkSENhMWxBajQrMkpTak4yZXlINkNYK1hB?=
 =?utf-8?B?Y2t2UTM5ZkZkMG5QK3UvblFsNU0rclMwYzkyQnQ5MzZUMUZ6dHRKZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7C162D8C5CDC9143821A94A68C816AFF@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUXPR03MB9689.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32665e3f-7fb9-4eca-4566-08df55e4a734
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:07:45.5233
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uGwkUqJ/nV25TSIzyD2GI+XSiixqFH8nty3sfpYVzgFXPiLKNGrKrFMHSWGy4pen/5HVN2oEhgznkj1+ZFJJnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SETPR03MB10641

5ZyoIDIwMjYvMTIvOSAxODo0MiwgTWFyYyBLbGVpbmUtQnVkZGUg5YaZ6YGTOg0KPiBPbiAwOS4x
Mi4yMDI2IDEwOjM3OjI0LCBaZWxvbmcgRG9uZyB3cm90ZToNCj4+Pj4gK3N0YXRpYyB2b2lkIGZs
ZXhjYW5fdG9wX2xldmVsX2luaXQoc3RydWN0IGZsZXhjYW5fcHJpdiAqcHJpdikNCj4+Pj4gK3sN
Cj4+Pj4gKwl1MzIgcmVnOw0KPj4+PiArCXN0cnVjdCBmbGV4Y2FuX3RvcF9yZWdzIF9faW9tZW0g
KnRvcF9yZWdzID0gcHJpdi0+dG9wX3JlZ3M7DQo+Pj4+ICsNCj4+Pj4gKwlyZWcgPSBGTEVYQ0FO
X1RPUF9UU19FTiB8IEZMRVhDQU5fVE9QX1RTX0VYVF9USUNLX0VOIHwNCj4+Pj4gKwkgICAgICBG
SUVMRF9QUkVQKEZMRVhDQU5fVE9QX1RTX1RJQ0tfVkFMLCAxMCk7DQo+Pj4+ICsJcHJpdi0+d3Jp
dGUocmVnLCAmdG9wX3JlZ3MtPnRzKTsNCj4+Pj4gKw0KPj4+PiArCXJlZyA9IHByaXYtPnJlYWQo
JnRvcF9yZWdzLT5jdHJsKTsNCj4+Pj4gKwlyZWcgJj0gfkZJRUxEX1BSRVAoRkxFWENBTl9UT1Bf
Q1RSTF9HTElUQ0hfRklMVEVSX1NFTCwgMHg3KTsNCj4+Pj4gKwlyZWcgfD0gRkxFWENBTl9UT1Bf
Q1RSTF9HTElUQ0hfRklMVEVSX0VOIHwNCj4+Pj4gKwkgICAgICAgRklFTERfUFJFUChGTEVYQ0FO
X1RPUF9DVFJMX0dMSVRDSF9GSUxURVJfU0VMLCAyKTsNCj4+PiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXg0KPj4+IFBsZWFz
ZSBkZWZpbmUgYSBjb25zdGFudCBmb3IgdGhlICIyIg0KPj4gc29ycnksIHRoaXMgaXMgYSBiaXQg
bWlzbGVhZGluZywgaXQgc2hvdWxkIG1lYW4gYSBjb3VudCBmb3IgZ2xpdGNoLA0KPj4gd2hpY2gg
aXMgYSBwdWxzZSB3aWR0aCB3aGljaCB3aWxsIGJlIGZpbHRlcmVkLg0KPj4gc28gSSB1cGRhdGUg
dGhpcyBtYWNybyBuYW1lIHRvIEZMRVhDQU5fVE9QX0NUUkxfR0xJVENIX0ZJTFRFUl9DTlQuDQo+
IFRoYXQgbWFrZXMgc2Vuc2UuIEhvdyBkaWQgeW91IGNvbWUgdXAgd2l0aCB0aGUgdmFsdWUgMiBo
ZXJlPw0KIMKgY291bnQgPSA8M24gKiBmaWx0ZXJfY2xrX3BlcmlvZD4NCg0KRm9yIGV4YW1wbGUs
IGZpbHRlciBjbG9jayBpcyA4ME1oeiwgZmlsdGVyX2Nsa19wZXJpb2QgPSAxMi41bnMsIGNvdW50
ID0gDQoyKjMqMTIuNW5zID0gNzVucy4NCg0KdmFsdWUgMiBpcyBhIHR5cGljYWwgdmFsdWUuDQoN
Cj4NCj4gWy4uLl0NCj4NCj4+Pj4gICAgCQljbGtfaXBnID0gZGV2bV9jbGtfZ2V0KCZwZGV2LT5k
ZXYsICJpcGciKTsNCj4+Pj4gICAgCQlpZiAoSVNfRVJSKGNsa19pcGcpKSB7DQo+Pj4+ICAgIAkJ
CWRldl9lcnIoJnBkZXYtPmRldiwgIm5vIGlwZyBjbG9jayBkZWZpbmVkXG4iKTsNCj4+Pj4gQEAg
LTIxNDUsNiArMjIxMCwxMiBAQCBzdGF0aWMgaW50IGZsZXhjYW5fcHJvYmUoc3RydWN0IHBsYXRm
b3JtX2RldmljZSAqcGRldikNCj4+Pj4gICAgCXJlZ3MgPSBkZXZtX3BsYXRmb3JtX2lvcmVtYXBf
cmVzb3VyY2UocGRldiwgMCk7DQo+Pj4+ICAgIAlpZiAoSVNfRVJSKHJlZ3MpKQ0KPj4+PiAgICAJ
CXJldHVybiBQVFJfRVJSKHJlZ3MpOw0KPj4+PiArCXRvcF9yZWdzID0gZGV2bV9wbGF0Zm9ybV9p
b3JlbWFwX3Jlc291cmNlKHBkZXYsIDEpOw0KPj4+IEFkZCBhIHF1aXJrIHRvIGluZGljYXRlIHRo
YXQgeW91IG5lZWQgdGhlIHRvcCByZWdpc3RlcnMuIFVzZQ0KPj4+IGRldm1fcGxhdGZvcm1faW9y
ZW1hcF9yZXNvdXJjZV9ieW5hbWUoKSwgYWRqdXN0IHRoZSBiaW5kaW5ncyBkdHMsIHRvby4NCj4+
IG9rLg0KPj4+IElzIHRoZXJlIGEgbW9yZSBkZXNjcmlwdGl2ZSBuYW1lIHRoYW4gdG9wIGF2YWls
YWJsZSBmcm9tIHRoZSBkYXRhIHNoZWV0Pw0KPj4gInRvcC1sZXZlbCIgaXMgZm9ybSA8RmxleENB
TiBDb250cm9sbGVyIEludGVncmF0aW9uIEd1aWRlPi4NCj4gVGhhbmtzLCBpcyB0aGlzIGRvY3Vt
ZW50IG9wZW5seSBhdmFpbGFibGU/IElmIHNvLCBwbGVhc2UgYWRkIGEgbGluayB0bw0KPiB0aGUg
Y29tbWl0IG1lc3NhZ2UuDQpzb3JyeSwgdGhpcyBkb2MgaXMgY29uZmlkZW50aWFsLCBhbmQgSSBk
aWRuJ3QgZmluZCB0aGlzIGRvYyBpbiBOWFAgYW5kIA0Kc2lsdmFjbyBvZmZpY2lhbCB3ZWJzaXRl
Lg0KPg0KPiByZWdhcmRzLA0KPiBNYXJjDQo+DQo+IC0tDQo+IFBlbmd1dHJvbml4IGUuSy4gICAg
ICAgICAgICAgICAgIHwgTWFyYyBLbGVpbmUtQnVkZGUgICAgICAgICAgfA0KPiBFbWJlZGRlZCBM
aW51eCAgICAgICAgICAgICAgICAgICB8IGh0dHBzOi8vd3d3LnBlbmd1dHJvbml4LmRlIHwNCj4g
VmVydHJldHVuZyBOw7xybmJlcmcgICAgICAgICAgICAgIHwgUGhvbmU6ICs0OS01MTIxLTIwNjkx
Ny0xMjkgfA0KPiBBbXRzZ2VyaWNodCBIaWxkZXNoZWltLCBIUkEgMjY4NiB8IEZheDogICArNDkt
NTEyMS0yMDY5MTctOSAgIHwNCg0KDQo=
