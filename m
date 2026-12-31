Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705756;
	b=gfAM3cUSv1NX55G9yGZLowpX12791FwCU6c6s90TLBeIdvF3wWHvcHZLE9M07hvikB/L
	 sfuTuQeTxocWab+eg21vnUJnYP21FcuMZEzMKrkl8HAB2kAD0pa3vPlFkB00VlKxM71cj
	 +BMQ/QC75EEeoxZbj0Ul6KguD2vM7n3snMfSd1Ys0q+bVY29QFYuKXOwAK5+agJVL27ok
	 n+O4oh19BgO9ANkblvc4oJj5jrskWyBUCOFL+kJ24lv/SDYYGYW2mLoL40J7cioBmnu3V
	 RQoDBjHsUcTU2lYMBomcekRzwDJOoUlJKxcjPYbMlgCReXixhakw+yhYeC9r7PZsWPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sLV0vRaul+K+56RxBe33tXOxO99gpqN+HijoXPTmo7g=;
	b=gPBkYBvffVhxdL1cMQTJe+wJPxGrF2H/UbMwhGPTCJp9boSlOHK2s6QFjWkWNWIMf/Yv
	 CyJpPE6JQ2jSBoRpe/8DYdnep2YAJqCNW5EwFSF0ISDigbIem87hbj6gpcm9jdVx+7sFI
	 m4vSJKm7I+id0xygBExS+1kzsmctJDpgvTCOlQtWJu4L2LtGhXC1HtJXcPRMBF3PBwdUG
	 qPZOpKS3xzUQXXnyTmtK07gIKke0VwAXRlc4pO6FS59YA0+Bcoqh8NRecFv5VpCQXcudq
	 +RUfM5SJR15COb2JRZvu88ZyGx4WQqZmcVJdsmCm3bGTpMyc2P133SKyxESAdDT9UfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fycv137p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C58A606A31F;
	Thu, 31 Dec 2026 08:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fycv137p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832C51F000DA;
	Thu, 31 Dec 2026 08:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705755;
	bh=sLV0vRaul+K+56RxBe33tXOxO99gpqN+HijoXPTmo7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fycv137pna5Dr0KKJ4VlTlkypR3FdWe9SOixOOMAera+IuJGywO1zHcPEX4rLl4Oe
	 O8jDIkGsayEQCzUY+riT0ygcOGDNPndbiW2LlSHz/ezP26GNW1P1qU3voLzymDJMYo
	 7Momp0pbS6ei8LF5cl9Y2DrBlZYzBof3Rxo2SGgXBtq88b/nbNTUiDSUcGCJ+o1AgX
	 7BdbXnTIBPPJOf4INdmKbjusXHt8JefdnrX7stGALDEZU/K9dqnWe1Io56VYfpTPds
	 r8+OHvYZc8rQuknEE1sFD6HPH/tDL9Jj+ggZX432TWhMH2cJlsUSUavyDszgILHTic
	 BADVx1nTByBnQ==
Date: Thu, 31 Dec 2026 09:29:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: vendor-prefixes: Add Fraunhofer IPMS
Message-ID: <20261231-mature-fabulous-duck-fccb73@quoll>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
 <20261230021014.449129-2-changhuang.liang@starfivetech.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230021014.449129-2-changhuang.liang@starfivetech.com>

On Tue, Dec 29, 2026 at 06:10:12PM -0800, Changhuang Liang wrote:
> Add the vendor prefix for the Fraunhofer Institute for Photonic
> Microsystems (IPMS), whose CAN-CTRL IP core is used by the StarFive
> JHB100 SoC.
> 
> Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> index 3dbc42c2ade9..f40124f17e59 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -881,6 +881,8 @@ patternProperties:
>      description: Inverse Path
>    "^iom,.*":
>      description: Iomega Corporation
> +  "^ipms,.*":
> +    description: Fraunhofer Institute for Photonic Microsystems

AFAIU, this is not a separate entity from Fraunhofer but a research
institute. We keep only one prefix for given organization (e.g. lg,
samsung, ibm), so this should be "fraunhofer", IMO.

Best regards,
Krzysztof

