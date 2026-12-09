Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815025;
	b=Il9luuZYkwe48MP5MJkHtuNpEu4zDHwxti5sYus2xnFElLLHdkuRQziZCzvZ/q97PweU
	 ZBtWacgfYPgc0Zm/yFVmEFSZax18Ln9xAeBLRM1mdZ1yMJtZmbUgSPUI3DtsAIq4FvToS
	 c0TNtcMFQbLAHZWSUFI3rO+fJPkxtMVEz2e+Ph7uJWpvJcykY7Ko/RJ+KYQzHz1PVRqmt
	 ixJE89gA+8bAm0Q1kGlDmeMycCfMx8wf5pCruPKxSMyAnE7Ko9mQnQ/RE/NH8CCy0ik7Y
	 vADC292s8p0AjiTIhI8r89G2wW8grirJ4ZB/wu92Y+kp0hV4jQZYICTlibg0bW97OwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815025;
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
	bh=FG0a6g4cxxZL0uAWUqz46IC+PWYQA7kgTsVoiLQRugs=;
	b=iU0nRJOk8qYM9QnjNrjlwOAN4qPeXkUUnn16weVq9YSs0eGeB0vy31E99wOAmvzuReKo
	 /Xz8bdA+IMQ1KDSfMQ90MDc+FojCwgJllJNzO7wywuWO+9LodHy/AHik5KQzMSxWC9HsB
	 MTPN9HAC6jINen6kdeRsNZnHsnJcgXuFDOE5iYInaorHWQF1lbmNrp7/SbLV34yNoaCBJ
	 zPIjuvgYvBbqJ3pGW+PMoFtcgyYWyKuz/dU6EjJqaIOaucTGi5gY6y6+WoWgSscunZ/Xy
	 XnTNdSw42idUe88W4HRBgzObIENLYtOZCbUko79KtBOYst7s8bbme2HsQsXrPNok+9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=B42kJa1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.90
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022090.outbound.protection.outlook.com [52.101.126.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4ED606A31D;
	Wed,  9 Dec 2026 11:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=B42kJa1k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZnojQPfYS52SbQu4rGgJ1dBDBqq7iWTfCI3DdOsUFKnkjhBplqssxq1tNA930SO7hYABoZDWURCGfBS5nETDY+MNTocFojvwViLvQ/KC3osrpXPYQMyAkS7QX6tAcG9N3u0AVBhThcHtDT0FDe9rKgV5XfkpK4Sw91D9oDeit+erUZIheejEBQZ+iFRakvx9rLLuDk6sVC+K92BDtvBRZJs50w7hGrWfmYEfOzqFkPdFgbdAlOBPjxFpZmVZ/y4bDQrVSs5LOOE3Wv+2W64Mh7+4lw5TalgoVb3cmkjZk/V9yqizuoV1CuTHI86Qk3Da9hY+KYYqgY6qjd2hoUXlWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FG0a6g4cxxZL0uAWUqz46IC+PWYQA7kgTsVoiLQRugs=;
 b=ETb+0v8sDbg64f07vN7r3ToHhOcQ0BY7hxAiATdSeM0smvH61eklGzDaTqMiFxt3OF9Ws9cMm2PEfPJjQmFLM5hrYCVS+g+0iOhDdyymFzuw2Ta7jLtmhQ4VTqTePS4DLThlZ+L/0V9erelQHzSGPBWx215VAIr++nQ7vSi4YqvilCwcVBXCq3CIXSObCd3z3R42Wh6DRALoo04gaJvSXd8sz/ZsmVpPvrhkwONpEW3PqIkf0KUplhRvN+geH96uUjeakjE+duaQ46++7DAo1mKTvStt9dWDulGRV9jr8ZLan4sS1nv2kaaea8nuqZ6+XHqaKTyPplvBkLfOmpBmCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FG0a6g4cxxZL0uAWUqz46IC+PWYQA7kgTsVoiLQRugs=;
 b=B42kJa1kuNRd1UkL/E18trG75wDSDwVrB4xJj6KK+uQkt2V3sZXTII3GllpakiZ8V4QVn+JdKLZxBXf+zXx8QiqR2SX87Pw0mfsQhIxosjpLDDShCZ6jbyQOMc0yNev+Pe6yhQrzcWdzviJYzv3ZPUOaPSY+Db+vF7P1A3DC2LTppL9N50TbbpPzGriaz++Lfvw3I9YqRPpIVe7kZrDdkOuVIwwkCJGZtbSgCCFdhwDJs18dYYbeO3BHs+2aZfXwHV442Wf68Fulzu5fIF9F6B7QfcrdO/NdBoCA3+8ZRjRnWAD3cgKWK9E5ImS6ppV0m3NMa7IIRuXDAXMSD1HkFw==
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com (2603:1096:d10:5b::12)
 by SEZPR03MB6522.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 11:16:59 +0000
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12]) by KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:16:59 +0000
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
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Thread-Topic: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Thread-Index: AQHdht+536jXHRzYUEG7AXQNtVY/9rdThoGAgAEJLYA=
Date: Wed, 9 Dec 2026 11:16:59 +0000
Message-ID: <20ea5705-88a4-4eb3-9fb6-ec7c8b2c3acb@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208-enlightened-stalwart-trout-9a49e9-mkl@pengutronix.de>
In-Reply-To: <20261208-enlightened-stalwart-trout-9a49e9-mkl@pengutronix.de>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KUXPR03MB9689:EE_|SEZPR03MB6522:EE_
x-ms-publictraffictype: Email
client-request-id: 6879425c-a1c7-4e30-84eb-58b77fe4ea50
request-id: 398ed39a-00b9-4f04-6345-08df55e5f13c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|4143699003|11063799006|6133799003|22082099003|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003;
x-microsoft-antispam-message-info:
 k84tbCu3mB+eU5c7kMyq4S+TlZ+uqiiouA+vK3EUStPolfw44jbtU2bhMkA7QoesAwpPUQrYeBWIfM+DJqY4WxPLUl2ilz39OOvNeCv33R0arvfb8rKS+Tf0v59NMxrTQUZj3ryDOu2P4x+FazAL2Dmu85sFGbzw71125UcKbqg242sPyEYW672F5KJxFGaoWTxUKGPKD2MSWARjmx/q63nYhsleu5BJNXGsXwO4ZTnjN1eyboySIzjyAJAwnUNg53chapR8u+k+87rupcaKezxQ9jk6WQpl4lKGGto6EX/ZvtXxLxHUr4HER1/1OughnWoN1lNnD4JfgEn/t7+5xM7QvqhMcVc3cDJ5RKUqEASRA15tD8EqX69unh8b2TXGdMpD8cPeb/XObRgkc9WZSd1qwxt3tHCdIo8kMzRLzqbRqEvMio53mmTZjivfJ7uBo/qJ4Ck9m8OEl3knsJXVIHdg6fAHfajWMaAn6TdfWsCD2E3dgSUykZr6Ql888flBEn+rh+5lPjOK0caI+lpBjRmxgahCPIrA62cxIsz9nL30ye034F108RnmTNdvwYUmuy1fl9wLw94H7ROh8uzJhMh+Of7Qiy4IQ8kwXoKxOTHvGXGn7ye1cL+lr3lySQsj8S0/gR4D7FZmxq9UpYa+QTZLSziK76ZGdwn7qshL93E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(22082099003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RkhjYmpFaUlHSURja1pYSkF4U1EwL255cnZ2RWdxRFVhYTRjUGZvVXBVa1VO?=
 =?utf-8?B?RVlpcDByUGNlaHhvNndoNUxkVjk4MDZmZHVyVGlPTFQ0Q1h3YzhvWlJPSEpU?=
 =?utf-8?B?Y1VMN3RteSt5QlF2V2NKMTgrSDVWaUNhWEFjbnY1V2dZU3o5R0sySUVVYUhz?=
 =?utf-8?B?RWxWY3hlcGZQbHpVejhHZkJPb3pnbHl6Uy9kQi82UFZUc3lUZ3FpOXNlQXd6?=
 =?utf-8?B?bHQ5dXg3OG1qVEtBUUV0TUxaZHkwZ0dHUFRic3JJMGhSNVJoRk52alJtZWhv?=
 =?utf-8?B?WU9YL1hBclpyRnNrQU5zaGdEeFpDUWh5SFR3NW45VlRMdDBlMnFXT2ZtTlhu?=
 =?utf-8?B?VWhWa0o1ZGNaRmcyRGtSUnp5Q1htanpONTF4aG1jaXYvSjZLK2hEZEYvZ3dJ?=
 =?utf-8?B?V0Myb1N4a3Z1WDA0M2FnREJqRS9aMnBCemgxMVZieW9BdmpPWmNhaGZHZm1I?=
 =?utf-8?B?S05IcXZLbFVhNFEydFkwajRqOWpWbWloZmpqdFd2Y0dCOHo4VDkrNFl2a2xZ?=
 =?utf-8?B?MDY3bENVd0pEYXR2dmNJN0FCRGZBSHlpbytDL3ZGNERDUkVKWFlHSDRqaGRM?=
 =?utf-8?B?NitaS2tyWFpyb0Z5dHRRVFlLM3hDM0RDRDRmYVRwdVlIUWtiYlQ5NkNjY1dw?=
 =?utf-8?B?UnI4TGJ1WDVQTUZtVjVoWkRxUmVBMVgyQlIzMjFaZEQwQ0JZU1ROVWVaK2NZ?=
 =?utf-8?B?aENJNnRFMStMVzhjMzBNOTNtbHZ3RXp6MFpqaE9mUmY3b2xUT3ZkSndaeGpH?=
 =?utf-8?B?K293eFQ0d0h2OGpZUTYxUXpZT294MjVrbjFBRDVHR1luSFV1TnhhTDVaRVNa?=
 =?utf-8?B?bVdzMytEZGJqY1B2REYzM211MmhPMVdHaHdzUXdIUzJuZU9qbGJNUkZoRU9u?=
 =?utf-8?B?TGtRYmw2b1RJdVkwb1VNNmFveEwyb2JCQ0dnakpsdnJOYlNNUTZjc3ZCUTVU?=
 =?utf-8?B?N2pjN3dhYU9lUDRWUC91dENMTzhlUlQ4SUtpRlE4UWZ1NGFKRVdiUUdnZjdG?=
 =?utf-8?B?NUorbzEydXllam55a24vSXo2VkRmeThmUUU0VjJVZWR0VlVHZzFNcUcxZlo4?=
 =?utf-8?B?RUNVaEZFajBvTk9NeE9GejF4TExacWZhWlVpNnJ3bkthYjhISVQ5Ny91cTBz?=
 =?utf-8?B?RWNsOXo5U3RhUFloaDFzMHpqWHJQTnRqY2hIaEMyVUY3ajFlaXR2ZHA3ZVEr?=
 =?utf-8?B?dTNXcW5SQWQyMnEyRUpHdks5TlVyYitYM2E2T2o0TGRUbzdHcUFVeU5OMmgy?=
 =?utf-8?B?UjAzOVVJYTF6WnlkQVJ6ZlhqR25xWmNwWDhwTjl6b1NsVUsvdjVabEN0YTdZ?=
 =?utf-8?B?bEdLNGN1ZkdDK1lKQUlsbnVRdkVOK09GRUF2S2h0UjFVbmFqYmE0T01GN21n?=
 =?utf-8?B?UnNhSDdVZVlDNlBwSGRaVVdjWC8rY0VvTHRqdkVFNU5URnRSTTE2dTNNSkM1?=
 =?utf-8?B?eWdvcG9IQjg3aVZXanY3VEpiMWtPTytpbVZIUFBsNVBMT1hkZFN0KzFpcGl4?=
 =?utf-8?B?ZnNhTTI0eStVL2tBODA0ZnhxRk5Rdzk0NCtyL05SUitjTm5VdmRIaDF6Sy9t?=
 =?utf-8?B?NlY5OFJuMmJIVTgxcnA5QWJPVEZBaG1tSGtJQ0Z0aEhrK0UyMmd4YURwQXZI?=
 =?utf-8?B?Z0Y2Yy9xSVkwRnE4cFNGRXBNQ1Mvb3BLcUl5Q2hvK0krMFR0SFNjV25ZZlJY?=
 =?utf-8?B?cmJlL3prMW1FamNmV0JSczlhQUx3UFhOV2dTYlBSdXhzc2ZjOTAzVWx4UFlQ?=
 =?utf-8?B?RzhuVW5HVVhORVhFalhuTHV6UjFFMzlud2l3aVAweHg1Q1Q5d3BoU3ZobXF4?=
 =?utf-8?B?RG5VSzZJOWMvdGU2SjRmMnY2U0Z1WWdUbG1sOEFBMDhibTZPcnVLbzUwZWh2?=
 =?utf-8?B?SjFzVHpIbWxMVTNtamROdmZHMVZJekd1SVVJMW03NmgwQ0Y4YnNtQ3NyRWlk?=
 =?utf-8?B?aXNvemg5UlZTdDJVZ1ZieVAweXlhZE4rVWVuazJnYXdHN1pqSm55TmFDTjR6?=
 =?utf-8?B?RzR4Z0xzNkw4R0RhZ2dDTzJKOFk1Wk5MVnhMZnhzRjl0azZES2NiZDkxaGtJ?=
 =?utf-8?B?dVE1dWJaOTRKbWxmeEoySzBFSEdzQk5saktqTUR1c0FibngwclRMNjg5UEZD?=
 =?utf-8?B?ZTFIcDJMNkQrbGp6TU51bHhZd2NLMG1LU0Q3VVNyMDRRaEwwTEo3d3lKTGdo?=
 =?utf-8?B?WUpnYVRmbWJGbHJEcXozb0FyY2FTWThjbXhsR0V6dTJQYUVlYWFYOGQ5emxB?=
 =?utf-8?B?SDJKVEczNlNCd0owRkk3WGZUT09lNW4xSkQrelVrRWRSaE9RT2RjaVd1VGV1?=
 =?utf-8?B?aDN3WXI0OEdQWUdrM2VQQ0xQMjNESG9KRHlSYTVRclYrRk9nVHRLZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1CFF018BDDF34F408CDCDB5F10E821C8@apcprd03.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 398ed39a-00b9-4f04-6345-08df55e5f13c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:16:59.2895
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uaa0884k8fQM9yfL6hYvBwy2tUv3V4IeKMAz14UGZQFBwmOav151zK4amwuoCa6zbndbdD6fR3KqGkXHT5bt5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB6522

5ZyoIDIwMjYvMTIvOSAzOjI3LCBNYXJjIEtsZWluZS1CdWRkZSDlhpnpgZM6DQo+IE9uIDA4LjEy
LjIwMjYgMTQ6NDU6MTAsIHplbG9uZyBkb25nIHdyb3RlOg0KPj4gRnJvbTogWmVsb25nIERvbmcg
PHplbG9uZy5kb25nQGFtbG9naWMuY29tPg0KPj4NCj4+IFRoZSBBbWxvZ2ljIEE5IFNvQyBpbnRl
Z3JhdGVzIGEgRmxleENBTiBjb250cm9sbGVyLiBCZXNpZGVzIHRoZSBzdGFuZGFyZA0KPj4gRmxl
eENBTiByZWdpc3RlciBzZXQgaXQgaGFzIGEgc2Vjb25kIHJlZ2lzdGVyIGJsb2NrIGhvbGRpbmcg
dGhlIHRvcC1sZXZlbA0KPj4gY29udHJvbHMgKHZlcnNpb24sIERNQSBjb25maWd1cmF0aW9uLCB0
aW1lc3RhbXAgYW5kIGdsaXRjaCBmaWx0ZXIpLCBhbmQgaXQNCj4+IG5lZWRzIGEgZGVkaWNhdGVk
ICJjb3JlIiBjbG9jayBpbiBhZGRpdGlvbiB0byB0aGUgImlwZyIgYW5kICJwZXIiIGNsb2Nrcy4N
Cj4+DQo+PiBDaGFuZ2VzIGluIHYxOg0KPj4gLSB1cGRhdGUgRmxleENBTiBkcml2ZXIgcmF0aGVy
IHRoYW4gYSBuZXcgZHJpdmVyDQo+IFBsZWFzZSByZWJhc2UgeW91ciBzZXJpZXMgb24gdG9wIG9m
DQo+DQo+IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L21r
bC9saW51eC1jYW4tbmV4dC5naXQvbG9nLz9oPWZsZXhjYW4tc3BhY2VtaXQNCg0KTmVpdGhlciBs
aW51eC1jYW4tbmV4dCBvciBuZXQtbmV4dC9tYWluIGluY2x1ZGUgQTkgY2xvY2sgJiBwb3dlciBw
YXRjaC1zZXQuDQpidXQgZmxleGNhbiBkcml2ZXIgcmVseSBvbiB0aGVtLg0KY2FuIEkgcmVtb3Zl
IERUQiBwYXRjaCBmcm9tIGZsZXhjYW4gcGF0Y2gtc2V0LCB1bnRpbCBjbG9jayAmIHBvd2VyIGRy
aXZlciBpcyByZWFkeT8NCg0KPiBwci1ib3Q6IGNyDQo+DQo+IHJlZ2FyZHMsDQo+IE1hcmMNCj4N
Cg0K
