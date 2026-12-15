Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797312083;
	b=1t2bGsf4w5dw/2gyr3OkCCeNUPglvTQxDDOPyFKpxszAwE9sTCPM7HGJtCk/7BYo5iNz
	 pAZ3/XS6wwD3Slq2WLWuvH0rJFFH2L0/1rQWbGGQpxzoRyipeV98iMQx+csU5OHaCK8S6
	 LxGfhISnr66XncsjO49zPcXsHWGKdAxSwWDHWmh8N/VI2WnwFY+KTBDcpq5WjjEe3V8wg
	 YnoSVF6s7ns84pK+XOabgr7z5prSvvo57DHj++XfOKjHsAna/lB11B2Vx9VBEc/6fP+11
	 Pwlj6s3/kj8v6MG+gtrl5MP8g12mjepuEiNbkL1nBIWuPom+TBw0rYKKnTHAuhsEkEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312083;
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
	bh=2R0LkMDyJ1TrUKQRbAmdNZ0Sx1vBCf+2pVgUOl2uxLk=;
	b=yGrHUpwYtF9QrxI1FFrgxcpbXQ1kp3KDVKC5KwGykMOXY6Dr4DKL47WCBwF4siE2SWnw
	 LSPlcayLmyVsq4+BFGpy7gcyYNJdkea7FhW8ZGE5Ei7TvZ6PbSICdnZ6fqwzwH79nG/IE
	 ++v3Gh0qkAD85QQwG+UoBw1H5ItNhH6BLYLfp6qV19hy4z1ou9glZaemeMlABloq8UboW
	 JLN07PX0e+jtsly6c8/Cxv0tAHHDJuLmy7aOHghnqp/5KYbX6YOohQsNsS5aakgnmLi2U
	 z0eaTqSErkYZzyxOOCfLCHKMuXCjGVv3rugR9ixzp7dEaEiWWwyVPrIqRw3N+ETah2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=X0R4eNey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.76
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023076.outbound.protection.outlook.com [40.107.44.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2539606A31D;
	Tue, 15 Dec 2026 05:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2539606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=X0R4eNey
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JV/Kum+2+RHoePxc/9v98uizYyeQKYdURS5mXtzWMm5JfShZ9ldv1T/3Dfrtg9av5r3lmy9r5woEPBsTOvnuiALkTpuxOCAC4nc8782ifIhWXxlu/EE5WGgKxCut4ph3Pu8jxSsxusm3lg53wdDO/d20dD/PyfWezYBwBCSi50ZnaZDVDgovUBsp6a8dENrTCfdodmH/vf140lXnXB7p6VfZg1MR9+ayaecOU61Mlt6h9Q2gjg86AAKIjCvzCQ1qOgNdAG9+ISg+Lt/w5wVGTelzgr+KU6sSfkkk2MgZTSD9M24fY70jBDU48/2n+ziGW8uCsE29dDbOcVWL2i94fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2R0LkMDyJ1TrUKQRbAmdNZ0Sx1vBCf+2pVgUOl2uxLk=;
 b=Orh8nd3Y7YyfTr/mU0pWcLfZi5BF2eiI1RvCmpXLRI9oPZ3TBLIVfWuuo5OM4aAxvPHXbnEWWPwC+S/MoR2tt353N1nBQkLQPBz78wrKeAj1WvPWvnl7ZU6FfiNnk0w/EkM3iodl82/5lz6UrvGyLNVF9GaEnfl33PgSYWSZDNTfWDdHfi/SpNJiYW/PRNhEJf4shQTH7q8EHKQnD7aCt8WIeeyzu0mumoZ7bkhS2pm/CKxM7Imt21SvxMaUV75p74AjPOVPS1OOVCPel8qe/ZAUWO9Q0i+1jU132EKmE5vA1Myy1h+Kpfz4cPmWmaNlXTJ9qi1ly0e/NwgbBPHWcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2R0LkMDyJ1TrUKQRbAmdNZ0Sx1vBCf+2pVgUOl2uxLk=;
 b=X0R4eNeyIcjOGP5/NTzrGz3IlKcLroKRMUK+c0vWEt67BrEK8eMc7Lt7O0/d7XL47dwi37DjmgV4g+XbMWbRCCq6Vbl4vgZgQrTwzw5gw+tw3BxaGtlOU9AuNHJb3HSKOoawkXF0alnemB0x+a90f6rKqopM1NQV91qaPfHIW46SxLJyERYB8u+tlJ9n0W971+gWJza1OQrj3WpAP+buhT7ed4FuUnTAaMAGKRPstq7HN5vx5jChhoL4axCdAAi//pB5nT4F168NTmG7aH0l7Vma8xbGV2lDiAgVYulmvz5C0terx2QWkO+WLNMGa6Rwy7TCopM71SbyKS8jLE38MQ==
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com (2603:1096:d10:5b::12)
 by KU4PR03MB9832.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 05:21:19 +0000
Received: from KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12]) by KUXPR03MB9689.apcprd03.prod.outlook.com
 ([fe80::dd25:455d:8d52:bc12%3]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 05:21:19 +0000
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
 AQHdht/DG8QuAGUweEi60Qj00apqZLdTkCSAgAD0egCAAAGGgIAABvWAgAAHlgCAAQAlgIAAjXGAgAFSAACAAAdfgIAGHqQA
Date: Tue, 15 Dec 2026 05:21:18 +0000
Message-ID: <28c1746b-b57a-4bde-a45c-44e3751ceb08@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
 <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
 <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>
 <20261211-amphibian-giga-bloodhound-2f73c8-mkl@pengutronix.de>
In-Reply-To: <20261211-amphibian-giga-bloodhound-2f73c8-mkl@pengutronix.de>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KUXPR03MB9689:EE_|KU4PR03MB9832:EE_
x-ms-publictraffictype: Email
client-request-id: 8bdbbff9-e8bf-444c-a806-120ecec5b92f
request-id: 9413dbec-3af6-42fa-33ee-08df5a6b3fec
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261028144727099003|261009223027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 K6H3DtUwD/oUGhlAzZIPc/OJrdgD12M6I4lKM07/nNnvRx2Da9jBC/DNbLqL3ppTjdc8Uzs4JZm37rsajeLMXjhUw0X0kKuhzqyGngptAd7VWRrcJBpW2NpqcJgwNX2OXyBGw8vfZmPNgOQeA1fYdf2BVVUlSWQG6rP0Rh1xDzWCMxsxAdfu5mKkxB5+A/PJwofNngxbLrxJlc8Xfvo458u64Al5i0JF1rFjbKCkMYEFW7/RuHefhcBFCMrbpbQrhjav2nNSBRNXvh/bn5zAs4CbC0pOy7ZD7lifPPJvuqazk3HyP+Sls0QUDWWUcZTaUNGPThUfheDUQWltZS8g004Ow+/vMClQneVA+kn8kPDzLVtvODFRXxk5+p0cPg8qbbwcmZKuXtppKHoC3VxZAzKxOokvchfBRFDhurrLWWHt3EsDS1R7UQvlaapdc1cpI8Ts46yZDYYTNIhoy2ujkC3DkNcrFeVBtKwUcARyWKiRuEzZKaZlPo/+OcCnb8UPdSNXG0TzLcTzhMLe8UPuF53FCgYtQftjj5bNYxbjplbF5qjMNAc0MCzB7GQHXUs5CuJVMwFwF5ghE5Gr+A1mBHKfqHJ7bkrWsVLdUYre3DmDHXul0zLDaTTuS5X4MxSkJBvKZRQp/Jkvx0M73hVtqi3XCjvjDulEVn0kH10AKi0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SVNIbkgybFhUMFR3bXNRM2htUUpuSWxzYlRaWUpYVFFaQ0kzeXNnZFZ1N21j?=
 =?utf-8?B?cGZFNEhqVU1yRnhZS1NFT0c1bUlNMkltNXB1M1NSSjI4K05iRExqdVZva1NQ?=
 =?utf-8?B?SGFWV3dLRFJhaksyK1lkaGRGZE9BN0pwWTZwRDdVVFFBZTQ2RDkxc0dQb3Aw?=
 =?utf-8?B?R2I5U2RZd1F4eWZBS0VuRURUSDFHaE5NN3FQYjFzaVR4MWZ4V2RzazRtY29C?=
 =?utf-8?B?TSsxdDh4VUtuQ0NZVG5ES1AxUHhGdmRUTjl2dGdCZ0NVWVc4enE0bGxOY0xw?=
 =?utf-8?B?MTlnUys4RVpkaVNkNlNobXR1L1ZEVVZHdTdWRllwamprcWY0QnRBZ3B2ZWlZ?=
 =?utf-8?B?ZC9IRytlQVIxRldpTU10SmJKTlpiZ2xoZVBXVlgrZG5mZU5NbS9VRzNIa0NX?=
 =?utf-8?B?TzVEaThoMHBvS25YTTQ2c2RNTW5jNkxCeDkxd3h5RHpOTmsxVTFpeTk0Mk9B?=
 =?utf-8?B?SnNJTVh2V2NMcHlCaTducFg5N0crakRINGhMWFdrcVl4N2VNVVdzQUVaR1dV?=
 =?utf-8?B?RVBGYjhsbjhlOHB6Uy81aFVvQlBkZmtQUUQvbmlDMUs2dm8wV3hiSHgwMTZ1?=
 =?utf-8?B?SWNDQTNpK0xaRmRmb0QzTWFEWVZMNEJjbVc4WmVMbjZDU1J0VitxL2U3NmxK?=
 =?utf-8?B?WkNSNWl1UWF4WVZVNXEvN05qbE16RWFwY2x5YmlnZDdMZnJZOEtDN2JvZFJB?=
 =?utf-8?B?QXptRUZlWXNSVWhZa0dvNFNOMUVnZ0ZhbXFqc3RoRVZlSC9SSExzOWFTM2ha?=
 =?utf-8?B?ZWM2bm9yN0o4UFlFMlgrNFI3S3Y0WGxobUtoaGZuVGY2a01xSk1MTEU3VTJv?=
 =?utf-8?B?a2xhZGZzZ1BueVd6eitBYjVWWW13SU5BTmZnbDVXak9oTTdDcUV2RVpDOUJJ?=
 =?utf-8?B?SHl6bjZxTFp6MVhMVDJ3eDN1TmhmS2JISnpRbUZ6YUkxZU1hbVdFV0h0QkxN?=
 =?utf-8?B?M2ZmbkJrSjJSQ3Q1b0dWbnFmQTZNQmVlcHJUOXlaVVhDbUx2NHdUSnZBZE1s?=
 =?utf-8?B?T010cUdGeER3eEp5cDZ4dkUrd0VSUXY0aG9ZVUZTQUNSOEJaVTN6NHdDM1Zq?=
 =?utf-8?B?RXJqTmova3lJMjV2NmR2UjhORnZmZUxYL3ZSam4xRW1oQ1JjOWdGSzNyRlVE?=
 =?utf-8?B?L05aTG5iazF1NWIrV0VaZkNLQUtybXNWRzhmc0JkYTQxVXR0UjFsa0Jsczlq?=
 =?utf-8?B?d3dwcFkrRDZGWW1BcXNGdjFDT0NKVWJyOWJUWitQZUY5enpGcnJLejNoTi9s?=
 =?utf-8?B?Q05UWXRJOWNTR3h5Mi9TdE5EdFpNajZ0Sll6MklmSUtGRDk5NHBrWStnTy9t?=
 =?utf-8?B?azRyQTVsSHB3aGxmbERlS1N6RGdDb1hWZEZqTndnYXoyRkoyNkduY0h4bVNV?=
 =?utf-8?B?Kzg0N1c0eFVhZ0drM3dqTTJNdEE4QzZmajZFMCsrMFVlNldFQXJNSFJzTDI1?=
 =?utf-8?B?OERTcGY1SlU1UkJYVDlpbFhUQW16aFhRZW1TNUMycm5TMVhmK2QxUnF3UE1r?=
 =?utf-8?B?YmVBU1k5OVFoNCtGbUVVM29YWk5JNTFxM3J6c0VIc3hTeHhXQ3A1S1Jwa3M1?=
 =?utf-8?B?amRHTlNNbHJtWVE4T3l3ZWdEZzd4OFd4cWg3TXY4RFBWckE2SmZ4T3NvYzlT?=
 =?utf-8?B?aExYTmt6SHF0VHZZYVlLM1pWMy9xYitGMkVQcndZNnd3OU1mcDkzMzExR042?=
 =?utf-8?B?dWF5ajB3TWNhVG9EMXNhalFLN1M0NU5rOTh2dHFkRXF2amdqZGlvZ1dkeFRT?=
 =?utf-8?B?UjlkTHhTWmRqUXJFcnFFMWIxWkE4cmwrRmZwNkxGaXB5Vnl1a0ExZmJDNTVT?=
 =?utf-8?B?blBMVVVZQkNjbFk3dDhBR1FXbzExb1FQRXVSYUw4QzcwWWlab3h3anMvOUlW?=
 =?utf-8?B?aU91ZVdHdXdWTmpGanlLdVQyUUY3dFhjVnFjSU1kbk1JakI2QWhKUi9mbnQx?=
 =?utf-8?B?TEhxcnRlV3NYc0R5cjhQOTRwckovbXNYcVpFQ21sUGNjVVdqWkR4QTQ2aC9Q?=
 =?utf-8?B?d0NMMkVDNmpCUWQxL1FGbFJWMUNMdmlnbytvNVR2dUE3Q0lSNHJJZG5adHAr?=
 =?utf-8?B?QkZjWDNNMXdEZ3ZndGN0VEcwUFE2Z1RyOVIrb1Q1cHhhcnNlUDZFSnpqbWNh?=
 =?utf-8?B?T0IrcnpDbzc5TW05dkxTVC9JYjZBNnNmdmsrMFByOE9Gb3NTQlZEbkxEK1Uw?=
 =?utf-8?B?eHI2MzhRV2ZyRnJWN1hqemRlK3I5cEZZczlFT3JTOGVCdWpXYjk5R2kwbm1j?=
 =?utf-8?B?MkFPblBZMWl6ODhRU1pXckJSc255L0oxM28rUkNvdzVWa0FEMU1KQ0ltMmtv?=
 =?utf-8?B?Tit6dE1BRytRNEU5OStnYmlHQTNJckJkbGw0cTNqTFFzYXgyQmZmUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <27B6BA379A80164D8B97C62D4B01F81D@apcprd03.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9413dbec-3af6-42fa-33ee-08df5a6b3fec
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:21:18.9913
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TDaZrNq6Z3NZQFk2Cdn2GxD8nkf2accbNbcLyBQA1vBG4bBCGsJ89IWKMB7VNkHGbMSm0q+Wm/JK9xnT7dh3LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU4PR03MB9832

5ZyoIDIwMjYvMTIvMTEgMTU6NTMsIE1hcmMgS2xlaW5lLUJ1ZGRlIOWGmemBkzoNCj4gT24gMTEu
MTIuMjAyNiAwNzoyNzo0MiwgWmVsb25nIERvbmcgd3JvdGU6DQo+PiDlnKggMjAyNi8xMi8xMCAx
OToxNywgTWFyYyBLbGVpbmUtQnVkZGUg5YaZ6YGTOg0KPj4+IE9uIDEwLjEyLjIwMjYgMDI6NTE6
NDEsIFplbG9uZyBEb25nIHdyb3RlOg0KPj4+Pj4+Pj4+IFBsZWFzZSBkZWZpbmUgYSBjb25zdGFu
dCBmb3IgdGhlICIyIg0KPj4+Pj4+Pj4gc29ycnksIHRoaXMgaXMgYSBiaXQgbWlzbGVhZGluZywg
aXQgc2hvdWxkIG1lYW4gYSBjb3VudCBmb3IgZ2xpdGNoLA0KPj4+Pj4+Pj4gd2hpY2ggaXMgYSBw
dWxzZSB3aWR0aCB3aGljaCB3aWxsIGJlIGZpbHRlcmVkLg0KPj4+Pj4+Pj4gc28gSSB1cGRhdGUg
dGhpcyBtYWNybyBuYW1lIHRvIEZMRVhDQU5fVE9QX0NUUkxfR0xJVENIX0ZJTFRFUl9DTlQuDQo+
Pj4+Pj4+IFRoYXQgbWFrZXMgc2Vuc2UuIEhvdyBkaWQgeW91IGNvbWUgdXAgd2l0aCB0aGUgdmFs
dWUgMiBoZXJlPw0KPj4+Pj4+ICAgICDCoGNvdW50ID0gPDNuICogZmlsdGVyX2Nsa19wZXJpb2Q+
DQo+Pj4+Pj4NCj4+Pj4+PiBGb3IgZXhhbXBsZSwgZmlsdGVyIGNsb2NrIGlzIDgwTWh6LCBmaWx0
ZXJfY2xrX3BlcmlvZCA9IDEyLjVucywgY291bnQgPQ0KPj4+Pj4+IDIqMyoxMi41bnMgPSA3NW5z
Lg0KPj4+Pj4+DQo+Pj4+Pj4gdmFsdWUgMiBpcyBhIHR5cGljYWwgdmFsdWUuDQo+Pj4+PiBTbyB0
aGUgdmFsdWUgZGVwZW5kcyBvbiB0aGUgZmlsdGVyIGNsb2NrIHJhdGU/DQo+Pj4+IHllcy4NCj4+
PiBUaGVuIHlvdSBzaG91bGQgY2FsY3VsYXRlIHRoZSBjb3JyZWN0IHZhbHVlIGRlcGVuZGluZyBv
biB0aGUgZmlsdGVyDQo+Pj4gY2xvY2sgcmF0ZS4NCj4+Pg0KPj4+Pj4gQXQgOG1iaXQvcyBhIDc1
bnMgZ2xpdGNoIGZpbHRlciB3b3VsZCBiZSBoYWxmIHRoZSBiaXQgdGltZSwgcmlnaHQ/DQo+Pj4+
PiBTaG91bGQgaXQgb24gdGhlIGJpdCByYXRlLCB0b28/DQo+Pj4+IHllcywgYXQgOG0gYml0L3Ms
IHRoZSBoYWxmIG9mIGJpdCB0aW1lIGlzIDYyLjVucyAoMTI1bnMgLyAyKSwgdGhleSBhcmUNCj4+
Pj4gY2xvc2UuDQo+Pj4gSSdtIG5vdCBhbiBleHBlcnQsIHdoZW4gaXQgY29tZXMgdG8gZ2xpdGNo
IGZpbHRlcmluZywgYnV0IEkgdGhpbmsgYQ0KPj4+IGdsaXRjaCBmaWx0ZXIgPj0gaGFsZiBvZiB0
aGUgYml0IHRpbWUgaXMgdG8gYmlnLg0KPj4+DQo+Pj4gU28gc2hvdWxkIHRoZSBmaWx0ZXIgd2lk
dGggYWxzbyBkZXBlbmQgb24gdGhlIChkYXRhKSBiaXQgcmF0ZT8NCj4gSSB0aGluayB0aGF0IGlu
IHRoZSBtZWRpdW0gdGVybSwgd2UnbGwgbmVlZCBhIHVzZXItc3BhY2UgaW50ZXJmYWNlIHRvDQo+
IGNvbmZpZ3VyZSB0aGlzIC0gYnV0IHRoYXQgY2hhbmdlIGlzIG91dHNpZGUgdGhlIHNjb3BlIG9m
IHRoaXMgcGF0Y2guDQo+DQo+PiBUaGUgZmlsdGVyIHdpZHRoIG9ubHkgZGVwZW5kIG9uIGZpbHRl
ciBjbG9jay4NCj4+IHNvLCBzaG91bGQgSSB1cGRhdGUgdGhlIHZhbHVlIHRvIDEgKDM3LjVucykg
PyBvciBjbG9zZSBpdD8NCj4gV2h5IGRvIHlvdSB0aGluayBub3cgdGhhdCAiMSIgaXMgY29ycmVj
dCwgd2hlbiB5b3Ugc2FpZCBwcmV2aW91c2x5ICIyIg0KPiBpcyBjb3JyZWN0Pw0KPg0KPiBJZiB5
b3Ugc2F5LCB0aGUgZmlsdGVyIHdpZHRoIGRlcGVuZHMgb24gdGhlIGZpbHRlciBjbG9jayByYXRl
LCB5b3UNCj4gY2Fubm90IHVzZSBhIGZpeGVkIHZhbHVlLCBidXQgY2FsY3VsYXRlIGl0IG9uIHRo
ZSByYXRlIG9mIHRoZSBmaWx0ZXINCj4gY2xvY2suDQpvaywgdGhpcyB2YWx1ZSB3aWxsIGJlIHVw
ZGF0ZWQgZHluYW1pYyBieSBiYXVkcmF0ZSBpbiB0aGUgbmV4dCBwYXRjaC1zZXQuDQo+IHJlZ2Fy
ZHMsDQo+IE1hcmMNCj4NCg0K
