Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818704;
	b=PCxryQ5MKnvIzRNzd/4yltP1HuURI+M4WWVOqeHSt+dj8pF+VU98i+Uue6b1JckVR9P+
	 3iV2r+fQbpAYV59XZ1xV9U6S5VqYtI2VttMdHWUBtASmRD07CQjUU9UiG4KeE8TEqToHs
	 nclCudBe10TIfSVhC2qrPNswrlUN2IjHjKx6lBfUD2dOQyyZyEwfnlr0ybVGk9dqgyx/U
	 HEouzuK3KgR7HYqw5BHVDJC4Uq87iKxvh26/6iu3BVzusdTy0mLpoCccM+2LNcgv4Irk1
	 5R7lYvGSV3ynOCo12OctQM0+Snmf54++cz8Q9omISVGsBFhRiCD8gEaF3u/yOmJVlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818704;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=mFE6mlvnmZ8RhowOJ1hzbHtBKIgfz/EJ9FD1HBDDOqA=;
	b=zyHML65w+9rMEAW39ue2932iJW4ozmC6JYatffF3sARyrdt4ac6fLkhh0z5VuRtYuOtr
	 pIyvcclChkk4qjslzQ+J7ECr+y4ope/INoBgFXzJS5TUCDTCiEXqHlhFw6g8O4J/ccolv
	 r2veaZHAtMk+yUQ2JRPoshNIivHCDkoDL5Ibqwu7ZT0i8f9PcIruDhvJWdrHwcwQhbdle
	 cmF2YpAhq2jMoPCc8Nav5Vj2hbAoJkQg0iXsL0VKO2te4JLtd+itSth73ojeuaPCrCrGb
	 DfUBNgFcMXviwqN8mFEj5MrePQSTPh0JSPqWA22xmiBQcUZnnRnTGN8CVUkMfLyJ/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=i5PeN4Ee;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB98B606A31F;
	Fri,  1 Jan 2027 15:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB98B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=i5PeN4Ee
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA75B102138;
	Fri, 01 Jan 2027 16:51:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798818697;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mFE6mlvnmZ8RhowOJ1hzbHtBKIgfz/EJ9FD1HBDDOqA=;
	b=i5PeN4Een0HwmCLccNjGoOBHrTFPT6h/HEtimSTuzD3Rb1OuXjyzJoA6/w7qnJ2WunBl5i
	RQdn9X9yCwi5js/PcR1Zp0ENRnctSZXaFuTJLJCm9HvmkhDiZhakhBbQ28mIZObRHWacZl
	EJvnAiTn/pgyqTBc6xFzFnZFNhw1CMJbtg/8TgqxffLp6tAk/JJzpsEQepg1ihJ1qQ16Jh
	ZBCQdCCS7RJKD6dOx6zyXKH25ZVPCCBAJT/jFNnNJbASrSTLsKZ+9Qmi7KdLkQhV7Mn+y1
	raY/E1+IQdC2g+TigXY9MNlQHjn7T7T+kD9qwrQpZyUhUBRpug1PcPwL1ZgLlQ==
Message-ID: <f2a319dd-2abc-484c-95e6-7bd990c16f8c@nabladev.com>
Date: Fri, 1 Jan 2027 16:49:10 +0100
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/2] dt-bindings: arm: fsl: Document Data Modul i.MX95
 eDM SBC
To: Frank.Li@oss.nxp.com, linux-arm-kernel@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Aswath Govindraju <a-govindraju@ti.com>, Conor Dooley <conor+dt@kernel.org>,
 Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 devicetree@vger.kernel.org, imx@lists.linux.dev, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?B?QsO2cmdlIFN0csO8bXBmZWw=?=
 <BStruempfel@data-modul.com>
References: <20261114001844.30606-1-marex@nabladev.com>
 <179512483160.1917481.11561106751476748634.b4-ty@b4>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <179512483160.1917481.11561106751476748634.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 11/19/26 10:48 PM, Frank.Li@oss.nxp.com wrote:

Hello Frank,

> On Sat, 14 Nov 2026 01:18:25 +0100, Marek Vasut wrote:
>> Document Data Modul i.MX95 eDM SBC board. This is an evaluation
>> board for various custom display units. Currently supported are
>> serial console, ethernet, eMMC, SD, SPI NOR, USB host and PCIe.
> 
> Applied, thanks!
> 
> [1/2] dt-bindings: arm: fsl: Document Data Modul i.MX95 eDM SBC
>        commit: cf999fbdafefe98a1959f60e6dd5b047c1fe9714

This commit does not seem to exist anywhere ?

> [2/2] arm64: dts: imx95: Add support for Data Modul i.MX95 eDM SBC
>        (no commit info)
> 
> Fix typo Modul

The name of the company is Data Modul , this is NOT a typo.

https://www.data-modul.com

Can this still be corrected ?
