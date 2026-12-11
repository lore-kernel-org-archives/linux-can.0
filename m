Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974067;
	b=J3/clr7G9itfJRQbRbCTsIQSVlurnxecfEIRUjsi5dz/J8NBVFvAesS/B1Bf7HBRDVvW
	 Q2/cYF2TN0pXCTRrCFjON9jnlx69t0FH5gk7IBSU99nx3nAt4idyaRqYbZwVp+sUo+tSX
	 kmFzWYOb7eqPUfGK74G2g+jU4Ui5BV4oCPnrqXgJTMXnCMSXHjD3aZNhzghk4XiHq9CEn
	 PJ3Nxn0Q6gc1CsIk3Ji1+uI12qxQYtKF/73puHxeLL2rSIwMn4k5GuW8WfjIUP1/GmJrY
	 sCaxDY7ZSpAIz/SFDi4heD+9dooGRNTCwaH62i603t0DUFfHB1TPnyc7STadakU1UCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974067;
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
	bh=+Qt3yRyJ8Z3TcntPeFZJ0TtAvzNRwcyAL4Lg+qeDqyk=;
	b=z+VsvaHNe03F77QzYkzEdE94IHOoF9K3YYLdEUMYzTM6OsHLEDYwmAJ2CV7ZH2KVmh/3
	 oYe/PJ3Y1OOR3apULRpBwyd3JQCfRagnRS4nurHNGc6sVfsP1dAQXQyhgdFzyMEnqnI23
	 KahIiz+ib+pztiYPIlZWOKOgCznJ59Yhum1zqhf+3/lhYXYurr/Vzw0XSwjsQbbhEB8nR
	 QxisJ3wn2G0wvVjhQszmVP3rlZgut+scCjxgW7zZ9ftTuTRBKoOWU9XCpWkxHIz71vEpR
	 mfqgJ8mlXI8LubB2Cfp2lXbP00Abp0okZTD+xMpob1uHXZf0CCEN3Wn8KD8jZFNojJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=gYIeybdN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.126
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023126.outbound.protection.outlook.com [52.101.127.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67758606A31A;
	Fri, 11 Dec 2026 07:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67758606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=gYIeybdN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nglX8t7MJcdOwfw1gwaeO8QCoeXD+oEmZ1Bu4VHgBuMEPPERGrI/mViOav/lFD//gAV8i+RbZoMmHSJLqXpgEm+tepyy/EGzjEd9kHXPa+kQ5WdfOQMcE/sjRgM0gEuySyS6hYpZHxCblwucdEZLnegpmKqPJLj1jb+B6KXB/wwxRxJLW8+o8L6JmjSFdGsDtCSLmDxIENRw59dDf3IWpUfhnJhUmVtvRtfdV9VHtUpQ4e1/m8K2Ie9D2MzXPgmXj3hf0/6KBpheqZcs0obKezQUUIMwztBlj5J9wxZhLFHNANt1Cxtf0GYpVCldba5bZxxtUDeHsVWvqrdzIv7hxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Qt3yRyJ8Z3TcntPeFZJ0TtAvzNRwcyAL4Lg+qeDqyk=;
 b=VB77iRNT/G0/b8eLygtr76WRzv9BJmmqh8hLebDs5aZzfcWOM9eCWXozcFSvLslsK77RmEJzgL7qT1Q/SVF7qILW2gTJeQYm2ow5QmYgNWr6abVvrsmVEfIlLQyaaIKj6SX7rQoOSlomZFPtnqh0CbmsDpQqt6mR7emtNP11+aRZP2ul6cVfTrV4b2E7/04KdzSvsYnIQ+D6Au5EqE4EMb33GRHnDGTbLvch2vL616JUZvwJsNYnygyF81LxkeFWqIYx6pYLuuuwq6kz5sc23v5vFG0tAEJov4RZxVa6jJ4I7ajyOQQGM4/tNubQXtBxL3BHMAHMB7mhK6U8MUYQQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Qt3yRyJ8Z3TcntPeFZJ0TtAvzNRwcyAL4Lg+qeDqyk=;
 b=gYIeybdN1jk9FUkcZcxgIUdDuj65Mf8cMw1mAOq5BicTjgU9FLkIIq/6hg6JUAIQk9l70y3rijeLEuPrRDR9j6zv+oJNjAchdF71fHBw71Drh/a54LJ1yqgoQZd1rJ8VA1LWvKHFI6j6IoQDolTzlWWXaby64tugxoQ8Zo3TxOpkIwYXrzxwibWz9w3ah+oMYoxBQg7UU0C5/siNdQEN0TcL+QQjgvnp2P+mujl2ae6tvuawD5cA+MrC+svtAgdL1hSzByG/MdPYtuuSGh7tWzkAPpXNwFNBrHOx69jYWI/dZeX+Czo6FxsMaQKYfV3E7q227rmWCfY1RYgI0BOWKQ==
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com (2603:1096:d10:5b::12)
 by TYSPR03MB7330.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 07:27:43 +0000
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12]) by KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 07:27:42 +0000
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
 AQHdht/DG8QuAGUweEi60Qj00apqZLdTkCSAgAD0egCAAAGGgIAABvWAgAAHlgCAAQAlgIAAjXGAgAFSAAA=
Date: Fri, 11 Dec 2026 07:27:42 +0000
Message-ID: <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
 <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
In-Reply-To: <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KUXPR03MB9689:EE_|TYSPR03MB7330:EE_
x-ms-publictraffictype: Email
client-request-id: 72e86ba3-0d80-4e4d-a6b2-39bbaa658104
request-id: b7fa2891-80c1-47e1-9387-08df57583e5c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261026121527099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 b8gNG/MIwadwkf4x62mzVLTm6vm4EyAKghYgZj71Jxe5WE/7Kd1N+w4w2LxoyCXz7l1RbeneFKhkYccfrqZ+oHZqhT6QnZUpWoi4+SzC+LkJ3cmR/d/hrjyRuagMHd4KOVWoLoYXJ3hOtw8eSsr0y+HK1J+9rtKY7CR0Oxvt+TQqhiEgh7QVmIvYnY3s5rYal14pImbmbFoiHWCSQQrk6SscUE/cuRQlJUaS/SxWkmuOZhpb6LpEOKTi3uV43P+BVGti67xBArouGjRfazNsxhrsSXtVwc/EAhB0u5WB3CUlNfhwcBVAfX59SLwGRNDmHM1KbQ/cJn8DwVUB8h2JqqMWJEkeK4sGVsBT1iMLz2aY7cmzblpUXXOHq7gR1dYG14ntBlzqv3kcSOVFiypFhacl+TbmTBJnxOXTz5iG4lFMc89GcdEMP1w4Rp5lm6x9KZ66zcudlIe6FDX48e+WszewKTHTfda0R/lBnNMQJ2hbwKR0useaO5rriOV/Hf3fMWDZuaMoRNaXYoBIP1D4oZBgh66zsBxr0/CUHIoO9lrWPmiQfnXVGj+Cl+op3JHu5DA8sWD+sHJP+W13gFvNl8+j8ECoXrvvP3CSbQlStbN5zI/QdJe0QpWrf2Pl2VtnuUn1ZK9QQWC5yNV9jFLLn+lh+gt1GBDeq1zIE2JVWAI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YktVLzFORFA4SmJEb3RSUTg2UEdteGkwdmdJck4zSlZiRDlQcG1qdjdrZmRU?=
 =?utf-8?B?VEYvanpiR3c5aENSU1ZqTFlaZTczMmdqeW05dk8xb1l6RG5MM01FNTIrVDlT?=
 =?utf-8?B?Ty9rbEI0Ym5NUnh2MGRxQWxienBlR2ZSdDZNNWU2aEw2eVVWSUNtZEZBUEs4?=
 =?utf-8?B?UnVMLzBiejBycDE1TGZyc1haeGp4eWxYcFZxUG1KTWVZQndqTE9VUmlIbndR?=
 =?utf-8?B?YktsQlA0Vy9XakxpODJVTTVSY0ZSUk1OTGdyR3Q0NEIxYnBka1M4bnpPRDZm?=
 =?utf-8?B?WUF6eFJrdkg3M1doM3l4bi9ObnJmWTlMVk91MGo2ck1tK0Z4bDhRR1BWVlhh?=
 =?utf-8?B?RmFiOWRCcmtFektnVmJ6RGFaRi9oYW82Q1RhZlFxWjVrR0V3QW4rcGlCMTBk?=
 =?utf-8?B?UzFQQlROM3EvZU4zZXFDczVlYnpmMFJ1K09qcXh2VHZjS0RnL3MvUmhyZDBJ?=
 =?utf-8?B?RDZOYkZ6bFo1NVZKWEF6SmNvMG9TTkphODBVOCsrM0NINkVKOFhzN3FhT1Nj?=
 =?utf-8?B?UENrQnN3WjFBYzZNc1RxOHE5bGc0bjl1QlUzMGxwbkxQb2Q2dVlLeFYzbHZD?=
 =?utf-8?B?ZEtwdmtYRnF0dHQ2YWk0MXk4anFhampld2ZlK01TRXc3MERjMGE1dmdBY3kv?=
 =?utf-8?B?ZHRqRU1ZR0NyY2VKcE8yQ1J1VzBpdlo0eGZJTjZrLzZhN1RjT3MreXNRYlNx?=
 =?utf-8?B?SzJ1eTVHeHg5VFFLcEU5dEdjZkxlcjh2N0VmRkF0TS9aMGpEcUZieFIwZlRv?=
 =?utf-8?B?N0dvYWFISGpUMy9LeUd2Z3ZYcUVaNU5Fc3lRQ3phd2Z2SkUyNW9FSDU2eVZT?=
 =?utf-8?B?OWJsN1o1d0p6SWlsQ1ZWa0E0NE1KSkVoaFFPaHl3UW4xaWNWMDllZVhwWjRN?=
 =?utf-8?B?bFNqaDJqYzY5STBDajl3bDc3RlFiN2drTnN3R09IUmE1enU5U2oxQTRGNEdF?=
 =?utf-8?B?TWJvSmFOV3g4NUR3dStHaVNTU21iWkM5czJJTzN4UGZIelZFUTd2VnlKSUhY?=
 =?utf-8?B?MjRBa081cWNOcHFEblRzOWxQak16VlJ0ZTRvdlduNjFOZUNYWGZDYkdJNUlU?=
 =?utf-8?B?RmJLZW9xUFBiQkpPd1Y4Zk9qSFliR29BOWswbmlCQjhkNlRxOE90OXpVZEVT?=
 =?utf-8?B?S2Z6VExHSEZjdE9keHpCWmdXWDY2QW9iV3pFWkJqZUNXSTNPT1YxV013d1Iv?=
 =?utf-8?B?YXErQjNsd1dRMmVnQnNhN2YxVFB5TEQ2TWs0RzZvZVhPZlFaeVFKOHNFYWgy?=
 =?utf-8?B?WitvLy8rYU9GUEhDckw3V2VhZ05tVmgwbE11R3BLOGpNSngzZ3M3RXZuTTAw?=
 =?utf-8?B?SExHeDRWbi9nc09BYWVXTGFQNDBaNTc0TU04ei9ab2t4bzZtZE03RGtVbk84?=
 =?utf-8?B?QzgyMHpvN1lTcnFiYkFqaUswclMvMXZBWnZmMEFwRlJkVGFpRWZncnZLM0dG?=
 =?utf-8?B?ZERKeXdoUGtOMmF5ejNmV0tHSUZoL0E0ekJ0NVB2SHVVQ1M0YW1mNklPa1JZ?=
 =?utf-8?B?YnF0VEk1eU9hZStIdmJiWHhYeG9Wd2VUTFhkaXl1S1o4MlRGa0NlR2kxWkhu?=
 =?utf-8?B?QVlMRlZ4b0cxVnBWRGRDREkwK29NQlNGbW1yWTJwQ3ZCZmpORnNqN2twN2NQ?=
 =?utf-8?B?bTc4MEJRN2pJb3UxUTJYZXMzQ1BKNGQ1NDIzL2dEVnBXY1hvTGhkbDZCcUNZ?=
 =?utf-8?B?UkptM1p3ZGVPdDBTVGZVS2hSZ2F5SFpRVDduRHE5Y2RMalpXbUFFM0l5VTZC?=
 =?utf-8?B?ZnRjYUphV0kzNkpLMEZQWHNNcEpDVVBBbFp4TmJ2NU4xckVYaTRaTXJwQTBY?=
 =?utf-8?B?TlFZbStRRDd6bGNkejhGNDN5MTFITk9OQUs4MnNIaVluYVZSS1NCbmprZjcv?=
 =?utf-8?B?QWZBNDlqYUorQXJHSiswd3BlbFQ3VmoweUl2NWdzc1dQY0dQNTlMYkhMSWc3?=
 =?utf-8?B?WTkrK1N5S1lta2RsTHFaRkFueS8rTjdLekQwVm5NZDNrNzhnUW8ybk5YeCto?=
 =?utf-8?B?ZGVMZFZjVHZIWEw2UmlFUm1Ia1ZaWXR3RjVUdlpKY2dySmtVTnM4T0xjYlIv?=
 =?utf-8?B?dmhxUkR3eW8yTzFmdXBLZndER0tvaWZSRlpFRVFjSTRnV1IrQWlZWkpyaVA2?=
 =?utf-8?B?K1B5YUdPb2g1RCtVWUdJQUlYTnV5TURTNWJvQnpBbDFESGR4amtwaHpBN1Br?=
 =?utf-8?B?UHBYWlQzZU9HTllNNU5DWXdWdTdDRzdLaHEyOXFodE9ZYXNQaHM3NEdoK0Nz?=
 =?utf-8?B?TUx6VDRGZk5FRllmbHNSOE1iV1Ftb0RObmkvNXJNcStGbTgwbytKM3dDRC9H?=
 =?utf-8?B?ejJMYVk1bzgzdUlKeFhrY2IxbkRoMDNhRGhxa1BXMWRDandMbnhMUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A6B06C5CFD1B304CA47A1586416B65D4@apcprd03.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b7fa2891-80c1-47e1-9387-08df57583e5c
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:27:42.4539
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /5egY6TZuewdPSCRcaQOn2F/ZIitj0FS3CzdfLZ+vs3rSaCX6OJjQmIeWI3BSfZ/YJXsw1QTZOqpIavqJWz2XQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR03MB7330

5ZyoIDIwMjYvMTIvMTAgMTk6MTcsIE1hcmMgS2xlaW5lLUJ1ZGRlIOWGmemBkzoNCj4gT24gMTAu
MTIuMjAyNiAwMjo1MTo0MSwgWmVsb25nIERvbmcgd3JvdGU6DQo+Pj4+Pj4+IFBsZWFzZSBkZWZp
bmUgYSBjb25zdGFudCBmb3IgdGhlICIyIg0KPj4+Pj4+IHNvcnJ5LCB0aGlzIGlzIGEgYml0IG1p
c2xlYWRpbmcsIGl0IHNob3VsZCBtZWFuIGEgY291bnQgZm9yIGdsaXRjaCwNCj4+Pj4+PiB3aGlj
aCBpcyBhIHB1bHNlIHdpZHRoIHdoaWNoIHdpbGwgYmUgZmlsdGVyZWQuDQo+Pj4+Pj4gc28gSSB1
cGRhdGUgdGhpcyBtYWNybyBuYW1lIHRvIEZMRVhDQU5fVE9QX0NUUkxfR0xJVENIX0ZJTFRFUl9D
TlQuDQo+Pj4+PiBUaGF0IG1ha2VzIHNlbnNlLiBIb3cgZGlkIHlvdSBjb21lIHVwIHdpdGggdGhl
IHZhbHVlIDIgaGVyZT8NCj4+Pj4gICAgwqBjb3VudCA9IDwzbiAqIGZpbHRlcl9jbGtfcGVyaW9k
Pg0KPj4+Pg0KPj4+PiBGb3IgZXhhbXBsZSwgZmlsdGVyIGNsb2NrIGlzIDgwTWh6LCBmaWx0ZXJf
Y2xrX3BlcmlvZCA9IDEyLjVucywgY291bnQgPQ0KPj4+PiAyKjMqMTIuNW5zID0gNzVucy4NCj4+
Pj4NCj4+Pj4gdmFsdWUgMiBpcyBhIHR5cGljYWwgdmFsdWUuDQo+Pj4gU28gdGhlIHZhbHVlIGRl
cGVuZHMgb24gdGhlIGZpbHRlciBjbG9jayByYXRlPw0KPj4geWVzLg0KPiBUaGVuIHlvdSBzaG91
bGQgY2FsY3VsYXRlIHRoZSBjb3JyZWN0IHZhbHVlIGRlcGVuZGluZyBvbiB0aGUgZmlsdGVyDQo+
IGNsb2NrIHJhdGUuDQo+DQo+Pj4gQXQgOG1iaXQvcyBhIDc1bnMgZ2xpdGNoIGZpbHRlciB3b3Vs
ZCBiZSBoYWxmIHRoZSBiaXQgdGltZSwgcmlnaHQ/DQo+Pj4gU2hvdWxkIGl0IG9uIHRoZSBiaXQg
cmF0ZSwgdG9vPw0KPj4geWVzLCBhdCA4bSBiaXQvcywgdGhlIGhhbGYgb2YgYml0IHRpbWUgaXMg
NjIuNW5zICgxMjVucyAvIDIpLCB0aGV5IGFyZQ0KPj4gY2xvc2UuDQo+IEknbSBub3QgYW4gZXhw
ZXJ0LCB3aGVuIGl0IGNvbWVzIHRvIGdsaXRjaCBmaWx0ZXJpbmcsIGJ1dCBJIHRoaW5rIGENCj4g
Z2xpdGNoIGZpbHRlciA+PSBoYWxmIG9mIHRoZSBiaXQgdGltZSBpcyB0byBiaWcuDQo+DQo+IFNv
IHNob3VsZCB0aGUgZmlsdGVyIHdpZHRoIGFsc28gZGVwZW5kIG9uIHRoZSAoZGF0YSkgYml0IHJh
dGU/DQoNClRoZSBmaWx0ZXIgd2lkdGggb25seSBkZXBlbmQgb24gZmlsdGVyIGNsb2NrLg0KDQpz
bywgc2hvdWxkIEkgdXBkYXRlIHRoZSB2YWx1ZSB0byAxICgzNy41bnMpID8gb3IgY2xvc2UgaXQ/
DQoNCj4NCj4gTWFyYw0KPg0KDQo=
