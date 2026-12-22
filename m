Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797940478;
	b=jV3eDg1+Ukc/RcKgjdN16sQPg2ldDpRh/Tg/K7ljK4b0qha3tW2/KdgWgYECfxtauQ0R
	 VL6pynbrtiMV7MNyfHNnIE5R23ARHaPyQ2zQSskio8lsq406tEJ351P75aY1qRNXexQkM
	 giBuktvukU6vcc8tMkAwD/VzSd8XcLGxZ8t2QLHPShIPJN3oLh9RXYFVCXwRaOQIsEPMV
	 pOPJ2eB2YXgB/rxEerwxVnGaCt0HvMp6v4wUfw2+3SEIqL6JpglXaaK1RszGtjQKMP4qg
	 0PIEHtuMDy9i45rNj9krZSEPJlz3rUCDI/iNFM2sfUxZ9r6zcTiNUPIeuPhtHgExE/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940478;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=LyjYJldrFPByG+Yn2HftBu/glOtLiAxVN91M+ycIT5Q=;
	b=EwZCebYt1SBXocYVWbhfoSXumTBCe+HY4n8Y4F4NnlVOhIV9STEDKOxY0/jax0t+7ASl
	 tjVhP9a1nOVGnCfXFyUEw2WPNac20KmnPdwbxskIDzDuQc9Z1EnSiIrAvTiQ521q7Wlqf
	 +FK8vAJKlZ6Ahz9boQQAGrj5asisxR/+HjdVuAYybzKeZiL8I0uZUOm3jE11BSQIX4RyV
	 7XRH5FKohJjmDw12/5ENAorR0jCVecYOY/tYEsqM4tPdeczo6CSsBMxIsWgIT0Nld2jCl
	 DKGHTeqB3eeA8qs3P2lVH0YqY7SCl5OhRCswIUK1FqyO3fxX2LpvOtaOPM583pdug+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Upg8b4JK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.54
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012054.outbound.protection.outlook.com [52.103.2.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ECE606A31A;
	Tue, 22 Dec 2026 11:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ECE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Upg8b4JK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jcma7Kt7O6k6JsnD2Q7DKoRiURE6v6VmqXTG5NtV+Okkp7yjj/Y587y4l21AIXrjH16g17c5X2eRbTZ3vSWmW3qpDxdc24xFQCAUO8qI7WAYP+D5zKLLbfNPuf24+VleG6lagwllZ8G+JrVi3zdH+2irA9zOwsi4RbuzJFgLvxl4iq+twI5TVc11Oyl8fEV/FQljWBAwzToP58GcdUlZH5RZcnlyrslpjAiYrxaLsZX9YAREJk2Io6ijEI9/ReELbLREzbX2M8gtnFJKjVp/8H23S3BpONsZhcS8iyRaBDKIxCB/X7VpvQ1FASjcFOnaAxsLwPRHFg/PSAMNiwI5ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LyjYJldrFPByG+Yn2HftBu/glOtLiAxVN91M+ycIT5Q=;
 b=O2NbjN/NpwQDNkIvnKgNmSCVc4gIE3Az5mRU8zWvq/Recz0i9GPxlDS7CuU3DL4RmgyQvFlmaQydKr83vkFMP0bzkQnzSosetHlp4htT8Ge8RAylG2oOXlFChglWx2LXXEqNzGMY9BA1cohVcu9cTiPpb1X+XzTkUh0Qjmcd6gdYne/9YstVvPYKCK8C7POJiAQJPd/ddSFz7xRe8vdyaquvRZfHlXaR+drhAybXqAKxuLExMteCcd9oWiDGSotApEATcpTvhQAabZO59bTBWWnkg3OgGgaM6vYAWEOtcGrfXBh7RsbMscpxiqRkZRKyyTY44z9MJYzCp/mUlMmukQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LyjYJldrFPByG+Yn2HftBu/glOtLiAxVN91M+ycIT5Q=;
 b=Upg8b4JKqRxnPYQCssXUPAC/h2SvBBd7qYt2AKXVD/Gm1cLURwTKBJDu5mmAfQ6xKkm/crZUCbsCfxkWbGd96rBZUN9lu6kXeWpdtm/SjoDHiohedFUvCEyTYCW734of6EAozZfRhctfYorHABXNc+5BVa/0CfRZ5V+RcN0YVW0MtKoYDsi2X2w37aO13lMujcfBuRAfxHBFoYgDh8PqrQjDP+/04eB5MjFHry7F5b36Ux9cc9SmSVhW65zh+Yyc28dTu127ndWjptDC9/bceO0W9o8AlOvjKAj8o+qe8YuHtYqtliuwjlIFyD9gUIA1g+/W3yozy8SupaMGvrWoQA==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by CH8PR19MB877734.namprd19.prod.outlook.com
 (2603:10b6:610:31c::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:54:36 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0709.014; Tue, 22 Dec 2026
 11:54:36 +0000
From: Liu Changjie <liucj1228@outlook.com>
To: shun peng <pengshun2007@gmail.com>, Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN
 controllers
In-Reply-To:
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
 <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Date: Tue, 22 Dec 2026 19:54:02 +0800
Message-ID:
 <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TY6PR01CA0023.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::6) To CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23)
X-Microsoft-Original-Message-ID:
 <179794016375.696322.12021933797483918317@outlook.com>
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
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|CH8PR19MB877734:EE_
X-MS-Office365-Filtering-Correlation-Id: eaad8a0c-2110-4ccd-50a0-08df602259fd
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|5072599009|51005399006|23021999003|19110799012|25010399006|15080799012|37011999003|6090799003|8060799015|40105399003|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?lMlxJDB+MCey1VNZcSzT9USr4JohK8J9TLKB4YIqcmMU+vfv8zvVFmY8k1w/?=
 =?us-ascii?Q?01t+OB49ExCnYltF8H+3a1wpTZx3UijpwKWgeRhSTtZ+5OI+D1qqTionUKD+?=
 =?us-ascii?Q?pAJ4HkBcl+V64Tn3bfZquM1apcYoIiycjEwszQDObEc94UpHxDMjYoDBTVGl?=
 =?us-ascii?Q?6gTdhJ3tRP5yobvn7ItOj5fMSq1qwytK8FajDFUwmefsTE/FpxO8ARxFWcSq?=
 =?us-ascii?Q?Qaxw8a4zGu0nMrzUrMQHoARBvv0HyUaDaMhhKNNMjYsvpKyxasaSZajY3Oax?=
 =?us-ascii?Q?M7iM1DW8PtT4zazYmjC8oFkuXpzpfLIG8w1oBkbbBPLkb4UDoWZQXJw5PBIM?=
 =?us-ascii?Q?HRPdRAR+q9GkxaUdi5phWnuRsmqTFaO4jfCzwQzF8lrxxm9gw5ffkaECfXcj?=
 =?us-ascii?Q?OdERWV7gwNGh3Ufl8dxBtWNyxVA+s5TezWNPLXJK5d5Wm4NvohQxtbbhWgk1?=
 =?us-ascii?Q?1IHmvrOU+A6m8Ja0Z7M6Cr+Q+tLCqP6y8KpnzV63EkQ9yBsZMNpsmx3u7ATc?=
 =?us-ascii?Q?iTFzwNCPWquehTuxokBnCAyH/p/zsebI4Zrz7HSwNBZSzZ+mytycVqghskyB?=
 =?us-ascii?Q?bmn7177aHeGUOO5UQribFleVGjyR5UtnG+p04IXxiiSs83M2KHFjoUuZpdt+?=
 =?us-ascii?Q?gl+3BpItP48Q+W+h4WquiuD7fcyHmXuFTtmD+jxiVJR6kITAHqWYbUEhXdyb?=
 =?us-ascii?Q?wyyREXhGcjQQN23HYSdCqTZDssZTH6sR1xMEbopLTTeDkEupIrYgEF9OC/on?=
 =?us-ascii?Q?2mEXwjaG0Gzp8yKwSBAJzRMqDjN4WsJdVtXxDZJmP4C8dI+2e348VdKuH2hv?=
 =?us-ascii?Q?rztS//oWql5hglkk+DhTZ2VqRfkJaYvUbklbWGB07RsrzSVOGAbJvdTjBtLK?=
 =?us-ascii?Q?NQWn1AhbX7BriwtpORw42jHdQEWYRGNTkn+6+pFCHcJhpE1FEj4JVEAd48Qn?=
 =?us-ascii?Q?YdTXX3qMOFviRsjfgc+R5YUkuCEq1T2hxWHKPDJwTsvPutlL8LhPWggG4eHp?=
 =?us-ascii?Q?Jf3J?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xc0TwQAx4ylO78GJi+0MkdvliLBKliWhZy04RrnIEkrKeajbcotPD/vCX32J?=
 =?us-ascii?Q?914iDljOtEmBe0w4dRkeLjjk3buF1fKik0rUMQU3OnZr34FBdjGXEXPN2mTb?=
 =?us-ascii?Q?a/CtfJ1kNb7Htu1sLhcEiyyytOhGQxookkY04kIUW8qcHt3e6zWHfLL6Woiw?=
 =?us-ascii?Q?p9TeA4tuxpBeZcmZa20Sisto4m+vP/yjmYbLrkbyZQYCiEal1tUjCTy294Fv?=
 =?us-ascii?Q?oOrthoQ+q6OXld/YjT3cXfrubFjtfS+9GtP5Y8kELNNA4eikApyVoMO39mgU?=
 =?us-ascii?Q?X8kr0XixqeViaNnpJPWCqaS403aJmmhJr9pPsWHB4jvyuHbNJS0pR3yblgtc?=
 =?us-ascii?Q?rz8I8B0pbZfLV1nxLN4t8ngABTirb8+lwIseXnlE4sePisb2/E3qgMY7j/m+?=
 =?us-ascii?Q?8+1ts4Vov90Fmt/VpVHb1AmehxBYoeNQqC6n0yVSc98IiHP7b5Q26yfej+HF?=
 =?us-ascii?Q?xJL5ghWmJRPwoyy4IM14JI0ZcwfnaHJ7AR43G4DKhge3xQTW2BmURAw8iYQ6?=
 =?us-ascii?Q?YIJq6XvBBZeeHny2JUp6ZgsmvFOJe+GIrhkWxxmfhNN2M30vKT3flPqZMAQB?=
 =?us-ascii?Q?TcKOZR6otY5uuUs9tc34QuCz41gSgeeSiK6EHHO2o3JIJJdkWytlJVHIHcnt?=
 =?us-ascii?Q?/fck9Ksr7TegK1oxOj8YiuzTVAxRkQLsF79BmpEWFyEdGP5ta2rR9IxR/bd0?=
 =?us-ascii?Q?F84lyxs0aUB7zrR+Jd1uPhZwSHDyGcS1rljpx8oBRdREpkJKh6EV8karcUrf?=
 =?us-ascii?Q?EjQ8NaskNbQ2y5f2zKKeQf1XhiOkTFvvCoqZY0gTHjihUx2g2j3pwumowX+g?=
 =?us-ascii?Q?0dmGoirQyzUlpRfWkbfvoqASDt/Aj8EeC4+Cdsg1efqA5qMBYINsNAwsAaF2?=
 =?us-ascii?Q?0LhGS3VqBuAiwxzUV+26Ko/sMSO7oKHuwKkekJ/cqeunotEMiQ8mmfzrqhf5?=
 =?us-ascii?Q?VriNnQ/O2LTNKjRESjTyi1sEIbdj2ZyvT6m3rFbJZloyRWsxtYli6m8RIeuo?=
 =?us-ascii?Q?vno7hBuMytpAufAt4RgWpkeNHxsbAAx+jUwjiOeej/m230CZYTD+gouXu5iN?=
 =?us-ascii?Q?Sw9YhjfuSdy1gsSyimQ+Q/KzRdpvCNUq4sXBXeFUubF8n5RjxdbH1EfQLkf3?=
 =?us-ascii?Q?H+kp7fb6vwbu0Arq8qzURGiH50eJKrEBIWN+AuXwCGPkEdUMYn/VWncyp9e3?=
 =?us-ascii?Q?NByiCYQtFUS96HsICE2q31FwVL9g4jQ4yxPpyhBWwSb05cUzSJ04zFaTm6Qr?=
 =?us-ascii?Q?5KCZHZomB7saflJLaLz82Iv+ejsf7/UKv4ByK+Nggc2noZENdWHpavZoKPYp?=
 =?us-ascii?Q?EH4/0cfG7XAIi5FfouJfpnmOMAVOvIX8rVBnCrpC2guzh2sqnifZDKdGwSkP?=
 =?us-ascii?Q?jhPA9pp0iKPrjz/+CrKpYH2Qr00Zqm2cPE0PLoP+gctDeJV2IA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eaad8a0c-2110-4ccd-50a0-08df602259fd
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:54:36.7030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR19MB877734

Hi Peng Shun, hi Marc,

On Tue, Dec 22, 2026 at 01:11:20PM +0800, shun peng wrote:
> Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
> defaults to 1. Was there a particular reason for choosing 0?

I followed the K1 vendor DTS, which selects 0. I don't know of any
hardware requirement to use 0 on K1.

> I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
> that with fsl,clk-source = 0, and did you also try 1?

Yes, the previous test used 0. I've now repeated it on the Orange Pi
RV2 with and without fsl,clk-source, using the same kernel, transceiver
and ZLG USBCANFD-200U channel on an external bus.

I checked the live device trees. The only difference was the presence
of fsl,clk-source = /bits/ 8 <0>. With can0 up, I read back
CTRL1.CLKSRC as 0 with the property and 1 without it. The per clock
was 80 MHz in both cases.

With the ZLG bit rates fixed, I got the same results for both clock
settings. The counts below are matched/sent frames per direction for
each clock setting.

    Classical CAN, 500 kbit/s                54/54
    CAN FD, 1 Mbit/s, BRS off                96/96
    CAN FD, 1 Mbit/s nominal, 5 Mbit/s BRS   96/96

All received frames matched. TX and RX error counters on both ends
were zero before and after each run. Linux reported no bus errors,
overruns or drops.

I see no reason to override the driver default on K1 at 80 MHz.
I can't tell from this test how the two clock inputs are wired.

> Do you know what IRQ 17 is used for, or have you had a chance to
> test error handling on K1?

I used only PLIC source 16 for CAN0. I haven't verified whether
source 17 is wired to CAN0_INT1. My earlier bus-off tests were on
the RCPU CAN controller, so they don't answer that question for
the AP controller.

Best regards,
Liu Changjie
