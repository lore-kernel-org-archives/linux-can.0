Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796871107;
	b=ytMvM40X3qak31h+r34p7HoKnmKxoIKH5SsgBZtoNgv7N9uohQRy0cO5JrTGngf3jBsq
	 0lgchYYdpALfnNF+TTZVe6m3Tq5UExKwlct0GxQ8SaTZJCn6lcyIEOOz/v2H1A9rP66d8
	 CUo1g93k/bw/uYkpZtMAdN14j/4NQJEdI0GpzyxgB54UfhFJpAXkbmkUHhbUGd80tlyio
	 eHwEXXA2IRLishzjksJIplFnYsAuM8GuLQxrzEn+RWuGagzWRg0slRA6QSGGAMxkBtnR0
	 /M2SUSJwhjDu9I4t6NrAP0LuzAdtd++d/BU17EvrCMKKzDstigQnZYBkVOsLv4noJAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871107;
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
	bh=XLJZy2xvcKj/JTLcssogykSxMr80zXNT7i7MvscP3A0=;
	b=bhVm4yVJtileHiIE6oFEO5ndJJVK6xia6BSRkWU9Cbg1x1BMyMyQf/mzTWyeCBQBEF9O
	 bhgAjsYFbCXHBjri6zFZu5nMkYw4Nzq7Oj+wBH+TlA9blJxG88nXt7jiO51JYEgG4Blbd
	 fuoslnOg4ReCYd5xO+PWjcrey+DTpSDRjxVEKbdaFMOyRz1SMOgeCb2fsJbGjAj+0RSQM
	 CVzvMAjpmfW4SLjhyqjoHrIMJh9CsWChnQf45hqP4gfxn3DxJTKa3xSNuR6Dh7R4W7xuQ
	 dzQtJJQaqRurZouYuGjBhct1/2rrVWHmnq06tWARZ1swTxOvN/Amv5IaVLhpbWQu9KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=BpOrJokq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.127
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023127.outbound.protection.outlook.com [52.101.127.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A39C606A31A;
	Thu, 10 Dec 2026 02:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A39C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=BpOrJokq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRNXvVfUWALinM7a+yPL1/6ZzESENv3Fzi14YVt4ppGRQ3Mrw5Wkj+t8WlikW0sje/K7At5Z59FeV2yWY0RqcZG18eYEf4uEF2qFBXn55PrBFcDUjggbAn2tXC4C6V0MctzqTiNPKqzNqni2X7Wzclttq5BrleG3093qEaq6AWWwZK2ODrr6nTaw8WL3h6pEHP74jRjfkpyPdywjduoFM4qLPW6kMoCgc+IrwOwV/wplzC5ZCW4+5QRbHbuqI9KZrvS2F3R7pN8dDkxKU9j+oAepikjPpujUr0LyjK4+Q6ckzpHTDFNhg0eTSg5y7GrraBafxouTX+v7dk/7lkAYhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLJZy2xvcKj/JTLcssogykSxMr80zXNT7i7MvscP3A0=;
 b=gvCk2YSqcqLd0LWd/E19DWngUSzvF/VFZDcyka48B7Mxu/uQPOQhn8yAYAlRwlOU5Zg89lYqWrtwkpYygA6E30wtooKdEtuUIlzG8hXbAqvHLAol2KwqB65XRYlgF6YD78vcqs6vN5TkJtBZG/Jtlkp8vrypWNz9rDDnW7xklU5JR4FbgmFQvIHKSwjJRFuhDUeL5hS79yzA4vJ27W+zvFsZKxvjofA8Nmopo7CtVRh6+RjmY18SKCMb0XJs7MOZ9u8GxWroV2bSKZpk+xXqBRpxF0jnxDZoo4Sp3o0hDwAzMtNvsbt/83CkoHIpz5sAXLnQfrdMvubclCSsK2Z2PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLJZy2xvcKj/JTLcssogykSxMr80zXNT7i7MvscP3A0=;
 b=BpOrJokqUnp+zURJApU3nfMHoRJBsrx8RguvY9qmFg8WYHJChyubY/E8kAn1/2A+lovbX1Tvkrz8E58PZYAPi51E520YKQPU/yjDvLTx5h8lwwNF68G145HEXOCPzC0FcXDBUkYvVb+EqExEL+Jg0uRlmmaO5CsXfU2DME0z96pgOKfbYuK5GOXvtKjc56Rw+9W67mlkn+xX/fKMxNv0Ch00Tvj8nMXibl83UFvVtq+2eK+mBGvtQjIN1bTfLvek0w58siEkGHdX46RxeLq2KQmdkm5KD3iDoRjKeH/Qv6EvwoG+eS5LqeujuJKm1D8PfhgmgYk83ZTIM/24dAe8Lg==
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com (2603:1096:d10:5b::12)
 by KL1PR03MB8822.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:51:42 +0000
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12]) by KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:51:41 +0000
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
Thread-Index:
 AQHdht/DG8QuAGUweEi60Qj00apqZLdTkCSAgAD0egCAAAGGgIAABvWAgAAHlgCAAQAlgA==
Date: Thu, 10 Dec 2026 02:51:41 +0000
Message-ID: <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
In-Reply-To: <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KUXPR03MB9689:EE_|KL1PR03MB8822:EE_
x-ms-publictraffictype: Email
client-request-id: 7aa89513-1a8f-437d-b835-9a510cd1eb81
request-id: 05a41e56-cc66-469a-a230-08df566884f8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|261009223027099003|261026121527099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 H2GLJk0WuKHpJjUcHqNiH2VovDaCl+OBkdsdbTnvpWKRZYMGVBZeao1Zd9GKYSf3RYcv0ZaLgC7dUB3Um4FA4lniq282ACcQVf1uHXI/OkfzM0HS3DHVsm/ExtIuQjRAuQLF+oe7xv3QZ7S7pTQRx8YhUX7h01jqiwjdx4Kq26mHnt/XtdQl65KIKOKrZw9GmlGbeSP4VzjDA9zY9KRyeMnw4GHbJJJvMeDd8wY+diQJ13zcVsgyUh/Oo/ByhkJ70u2v99jlLNuMw3eMPSCguZGdHkQU20J9RpXAJSa9HGH07lp2d+MbTmM8XKnpO0Ae8uzpXR6AimRykg93gR4xPXdTTn7ZMFmdH2aPcYvTKs9yMIc1KYYrCw+5j7tZmRuYkOzkPoDXt5D0yVE62ScvRRk2lBV3G4ccQbEQfD8tEhtw1BS9MPjYamFRPWwifJYTNpQYcluCdA3AdlVN4x8xbUXycarYBoph6zyThqxPjpmNJf1YqTVLKGJZDOzED7dO6tYjRNymRIirDX6vDvJYm6FQ3+g+Rl71B39o61XnzICEf9YUAekj+VcUMZXZHpycbzUBIr9NH7RYsKgw8HPiZIS2bvHp5NXdkI63gncNjY3aFo5d8qacInaZPDuHvxtRX5r83IzLdHIhUWrVNNb6kunpFBbK82nYaJ09i4l7sh4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UnN3bnR2UWdNZklRUWZEK3lWTDJsdytaKzUrODk4dFY4bFMvSWlTb2p6UG52?=
 =?utf-8?B?KzhFR0RuTWVNWjhlWFMvUWlNeVhwbVk3RUk4aWNLZ0pHUk1RZ2ZyelJGQmVh?=
 =?utf-8?B?U0NZenlHMGh5S1FrY3E4WVozUHM0U3BDTHhINFVpNFFLTmFIUFQ3UzQ4K0lJ?=
 =?utf-8?B?MmhkM1BOVHM2WWRIM1FncUlkdjFoVDAxUElkdEw4Y2FaVjc3SlRVRkxRUElZ?=
 =?utf-8?B?c1dEeFkxM3k0UHFzOU5hN0dLblNzMWQ1WGFkSmpDaVJnZDcxbG8yMkpxYVJO?=
 =?utf-8?B?MTN3RDNHYXQ1KytOT0ZzS3NPcmVhMWhOZ1hPalV6MmhFMWEvVGlSb2NMeFZk?=
 =?utf-8?B?M1ZXYjFjd0t5UDVXaHNORUh3dXVoSnNZOVh5cVZ1eXhlbm4wLzNFTUc4NC9a?=
 =?utf-8?B?NTFDOTB4ZXNudllkZWoyZWRZMzFFWUcwSUxicmJ4Unl5aEN5K1BoYmg5VS9o?=
 =?utf-8?B?MmFuYVBtcHFGSGZOK0htU2pSUm5RMWNPSDBtbmFsd2w3UHlmWGJJVjh0YTJK?=
 =?utf-8?B?STRDdVN6Q01TS2lEV3pmNUdtRUx0cDRwU1dtWTBvM1lwREJIVi81dUlFMlNG?=
 =?utf-8?B?elRqUkVpSWJBSURkODcrcnNrTlB6SWpaVDNZVnFYTjJocnB6bW4wazBrOGsv?=
 =?utf-8?B?cFc2UWVkVnVNa05xd2xkMVdQa2RmbGllM3Q0eTZoWE9MTkdaa21mR3prd0Z1?=
 =?utf-8?B?b0J4Sm1Xb0ZweEtYVFAzdGFBdi9XcDZJU2VmMi9FSFFqK0J3WHZ6K0xsNG1t?=
 =?utf-8?B?WTlvdXVmeUlzUHg0bnNrQ0V3OTdnZFp6WWN0b2tXcGVHODNaWU1CTTdjb2ZG?=
 =?utf-8?B?MzI1cFo3WmlBcHljcTVpeVBFNnJJbUpSUFJEZDc1ZDNwS0c4LzJpeHRYVDBS?=
 =?utf-8?B?dXp2YWg4aVllTVZNM3IzVnNWb01TaksxTW1QdDMrYXBYekRBTkZyN2lBek1x?=
 =?utf-8?B?OUl1cVZKQVhTUWpoeGhjL3g0czUzT014VU5URTRaL3l4SzhjYkdDTlN2ekMr?=
 =?utf-8?B?SWg5bFkxZ21sMlVlTGJxVWxCeHoxMHU1djk5SnVlczlSc1d6SG85NGtSc0pQ?=
 =?utf-8?B?WnR6UmJkWWdSV0ZhU3pWeEIzUll6NnlKcVAyTXRGRlV4TkpWYWVrdHFleVBX?=
 =?utf-8?B?TzVreUlGSkQ4ZXAvZTZEVXYzOWhqQk43UEtsbkpUTTBOc0VydmRkWW1mWlBS?=
 =?utf-8?B?ditDNmplY284ZlczS1RkeXc3K2owSFd5c0hnZWJ0WFhFWXNURVl5WFJVUlBU?=
 =?utf-8?B?WDRvNXlGZDRzbkJOZXZzNURVb2xFWXd3UGRNK3Npb1hQSVkvdEl0dzNSQk1Q?=
 =?utf-8?B?RXY5Y2E4K2kvUHFmc21sTUNlRGt4TGM4M2FHYnFMOThKZWU2dnFSTDEvZGJk?=
 =?utf-8?B?Zm11eTZrQWtJZVAwb2NKcEJCK0VZUlZndWxWOXpsSVBXM2JWemZkbGpnM1h6?=
 =?utf-8?B?YWVCbHhXYlJnbFBEQUpCc2xxbHoxNTJMc0ZVUVJqY2VVeG5nQ2FHQVh0WXo4?=
 =?utf-8?B?MjNrb1lpWWxYY1JJZ0tLcWUrdmV6aU5FZVljMnBQZFVqMWpRK0RIc0Nyb1RG?=
 =?utf-8?B?ZExETllUbVh2QVA1RFUzV1BlUW5NT1hLanJob3pVQWJ3UnA0Slg5c24ySDhS?=
 =?utf-8?B?eml4alpDWHNsY0tabzVVeksvMmE0bll2ZTZzRGtxeEJzTm5lKzR1MzRZb1lj?=
 =?utf-8?B?Q1dOSXdqNk9UM2xhSDFndlU4RTZBbzE3SE1uQTJONzlpa0VxN3ZBVlRhWEk4?=
 =?utf-8?B?Z2VTS1JDdHBzb2hRanNiTEdrNThxZUtZSFBOTmZJbWVyYmIyWUZ0b1VZbStK?=
 =?utf-8?B?UmlvaHpaNi9NcDBIUW9DVzlvd2tmYkYrS0M0K3R2TVlYSmpMcDJoOUZ1d2lH?=
 =?utf-8?B?RnNBQ1lRQVQyREVzbjEvcFdaaHc1U3NXN2VxTHJXUzN6aXF6U0NZWUpjUU1N?=
 =?utf-8?B?bEM4bFVuemVEZWZ4d1pHaE1rWGE4TFJXYmxDUVRtdnd5Wi8xTHhUN01pbDNm?=
 =?utf-8?B?YTFDVkZhOFE1a3FaQlB5Mzd3am9GRTkvblBwVGRlaDFKNTR4OWNnR1IzVmxq?=
 =?utf-8?B?TDRlT1ovWWgwdzJBN1kweTRST3NVVFJuQ25CcnZuWFVlbEpSTXZCaUNPU3BT?=
 =?utf-8?B?MjJEYnljUVk2UWFEZERWeXIybmRla3NwUEN3OVNiQ3VIRHNId0NoeWpSVkl5?=
 =?utf-8?B?elNoQ0pHU1lIQTBqa2s1V0x3NHdGTjRNbHJEaVQ4SjRrZ3RGaTdPT05PMU1V?=
 =?utf-8?B?RlpPaGYwZkhMTENnNjNYY3duRjl3cms4RkxZSlRQcVhTbzJuQWU1UmNxZUhW?=
 =?utf-8?B?dDZDNUpGZC9nd1Z1ZmhHcjhaQVhtM2VId2dJcEdPL0FlaCs1UFRMUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8E620832BF291F4DB03767FC29D85FC0@apcprd03.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 05a41e56-cc66-469a-a230-08df566884f8
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:51:41.7189
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nXPaSo/NLGajA7eEGm+xGkHPb1BGTHvCW5u3zlkPOC/hitslBTAZbz8B7s7fY3472IBMNVbRYA/TIiPniAwvsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB8822

5ZyoIDIwMjYvMTIvOSAxOTozNCwgTWFyYyBLbGVpbmUtQnVkZGUg5YaZ6YGTOg0KPiBPbiAwOS4x
Mi4yMDI2IDExOjA3OjQ1LCBaZWxvbmcgRG9uZyB3cm90ZToNCj4+IOWcqCAyMDI2LzEyLzkgMTg6
NDIsIE1hcmMgS2xlaW5lLUJ1ZGRlIOWGmemBkzoNCj4+PiBPbiAwOS4xMi4yMDI2IDEwOjM3OjI0
LCBaZWxvbmcgRG9uZyB3cm90ZToNCj4+Pj4+PiArc3RhdGljIHZvaWQgZmxleGNhbl90b3BfbGV2
ZWxfaW5pdChzdHJ1Y3QgZmxleGNhbl9wcml2ICpwcml2KQ0KPj4+Pj4+ICt7DQo+Pj4+Pj4gKwl1
MzIgcmVnOw0KPj4+Pj4+ICsJc3RydWN0IGZsZXhjYW5fdG9wX3JlZ3MgX19pb21lbSAqdG9wX3Jl
Z3MgPSBwcml2LT50b3BfcmVnczsNCj4+Pj4+PiArDQo+Pj4+Pj4gKwlyZWcgPSBGTEVYQ0FOX1RP
UF9UU19FTiB8IEZMRVhDQU5fVE9QX1RTX0VYVF9USUNLX0VOIHwNCj4+Pj4+PiArCSAgICAgIEZJ
RUxEX1BSRVAoRkxFWENBTl9UT1BfVFNfVElDS19WQUwsIDEwKTsNCj4+Pj4+PiArCXByaXYtPndy
aXRlKHJlZywgJnRvcF9yZWdzLT50cyk7DQo+Pj4+Pj4gKw0KPj4+Pj4+ICsJcmVnID0gcHJpdi0+
cmVhZCgmdG9wX3JlZ3MtPmN0cmwpOw0KPj4+Pj4+ICsJcmVnICY9IH5GSUVMRF9QUkVQKEZMRVhD
QU5fVE9QX0NUUkxfR0xJVENIX0ZJTFRFUl9TRUwsIDB4Nyk7DQo+Pj4+Pj4gKwlyZWcgfD0gRkxF
WENBTl9UT1BfQ1RSTF9HTElUQ0hfRklMVEVSX0VOIHwNCj4+Pj4+PiArCSAgICAgICBGSUVMRF9Q
UkVQKEZMRVhDQU5fVE9QX0NUUkxfR0xJVENIX0ZJTFRFUl9TRUwsIDIpOw0KPj4+Pj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBeDQo+Pj4+PiBQbGVhc2UgZGVmaW5lIGEgY29uc3RhbnQgZm9yIHRoZSAiMiINCj4+Pj4gc29y
cnksIHRoaXMgaXMgYSBiaXQgbWlzbGVhZGluZywgaXQgc2hvdWxkIG1lYW4gYSBjb3VudCBmb3Ig
Z2xpdGNoLA0KPj4+PiB3aGljaCBpcyBhIHB1bHNlIHdpZHRoIHdoaWNoIHdpbGwgYmUgZmlsdGVy
ZWQuDQo+Pj4+IHNvIEkgdXBkYXRlIHRoaXMgbWFjcm8gbmFtZSB0byBGTEVYQ0FOX1RPUF9DVFJM
X0dMSVRDSF9GSUxURVJfQ05ULg0KPj4+IFRoYXQgbWFrZXMgc2Vuc2UuIEhvdyBkaWQgeW91IGNv
bWUgdXAgd2l0aCB0aGUgdmFsdWUgMiBoZXJlPw0KPj4gICDCoGNvdW50ID0gPDNuICogZmlsdGVy
X2Nsa19wZXJpb2Q+DQo+Pg0KPj4gRm9yIGV4YW1wbGUsIGZpbHRlciBjbG9jayBpcyA4ME1oeiwg
ZmlsdGVyX2Nsa19wZXJpb2QgPSAxMi41bnMsIGNvdW50ID0NCj4+IDIqMyoxMi41bnMgPSA3NW5z
Lg0KPj4NCj4+IHZhbHVlIDIgaXMgYSB0eXBpY2FsIHZhbHVlLg0KPiBTbyB0aGUgdmFsdWUgZGVw
ZW5kcyBvbiB0aGUgZmlsdGVyIGNsb2NrIHJhdGU/DQp5ZXMuDQo+DQo+IEF0IDhtYml0L3MgYSA3
NW5zIGdsaXRjaCBmaWx0ZXIgd291bGQgYmUgaGFsZiB0aGUgYml0IHRpbWUsIHJpZ2h0Pw0KPiBT
aG91bGQgaXQgb24gdGhlIGJpdCByYXRlLCB0b28/DQp5ZXMsIGF0IDhtIGJpdC9zLCB0aGUgaGFs
ZiBvZiBiaXQgdGltZSBpcyA2Mi41bnMgKDEyNW5zIC8gMiksIHRoZXkgYXJlIA0KY2xvc2UuDQo+
DQo+IE1hcmMNCj4NCg0K
