Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713092;
	b=phF+JDdKdZ+KZk7bLe6r+PmJ6IsQPyxSQvoFnneb/P6a5WJJD1XvN5zIDv97zCa/7oLr
	 gPrrHJOXlj42jF8nrwqVQNtZW7RAc3EtHtC7dz8YWac/8mmF9fPdGGbu2wvEBve37I2FT
	 at+pwbwtT2AdlOn8QqQ6NlfXxLYquOyjJsmaVn+ipWgFRf354cgUiyWBE4rFoEI3/ywpU
	 MXG/NYYbxbegJOq4E0p6DexxJ/LcSvMKPzmoN/sIYTG2RXMdetcJJU9gN2LwnVoQ8XCYT
	 IwudFlJ2MzVIR/FphTJofBT4YKXCWLko+Dnj5OHU3z/kx5XXilCEvQMdt+/rzEEgPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+0gBhnsRM2lSKnNjQJm9ol0jw1AMnkzrf//TKDfgtc=;
	b=2/S5stnJOcTDcnZfkI3Pv6B5YIdtLeR9qqc0zmPNy02cpTYxD4RbznFD23rKxS9OS0FH
	 UI1PcHr3ajEPIx3QoE5LrxN1v6KEJ2XkPLV9l+djLWKojdq8iZIY/FGT6TdmHcWcxqUTG
	 ppl7VKXgAk/TFz6qZ4SLAIRcQjFiF7T3+0QYMPR/IFoHvWo3rv8BaZoji16uPtfizJcgh
	 5uLyvOvmLV7rOnfAwlFaUJvfxjPx8Szw910UsJjxvMtcPeD/RfTybGEttvlbDGl6d8KD9
	 cjejLURX6ZSrBfWGZHC3k3ppH2yosTe5zqtQwSrzRThG6hmbYGcPC1NBrJB5Z3ke81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoM+HQTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A800606A32D;
	Tue,  8 Dec 2026 06:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoM+HQTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C541F0092B;
	Tue,  8 Dec 2026 06:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713091;
	bh=r+0gBhnsRM2lSKnNjQJm9ol0jw1AMnkzrf//TKDfgtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HoM+HQTbb4XC2XwHhALn3I9KzozciqOwaHDQT9zBqvd3hEzqk9rB3oNoEFbqwztbE
	 YRz/mX3agClw3txbbsxAlgeaoprj/+QZXLLjRZMNuyGovTno2mr1CXnzwGq951/WbB
	 kpptZD3ycgDcmUO/NS+vqmp0ZXH1K0G9KhJyA4uyM2B0UwNu5aietlhc1q/15nBhXC
	 HMj2ld65uO7q5EuwlXqSPuYekvq0bKsbQaeu1Hwo6emH8VDQCMmsaUHITMkgbEBz4k
	 NmVOIvQQyfxYXJpTXKYLcvcfBC2xo9uLI2bJGan/UNP2Yc6iPCnLS/8POEMH7aEZWq
	 Y3xl3hH6jfVQA==
Message-ID: <sashiko-outbox-255898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "zelong dong" <zelong.dong@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:58:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: fsl,flexcan: interrupts listed before clocks in new
  example
--

commit 13edaf137eeb89dd70962704e25a0affc062f9d1
Author: Zelong Dong <zelong.dong@amlogic.com>

dt-bindings: net: can: flexcan: add amlogic a9 support

This commit adds the amlogic,a9-flexcan compatible to the FlexCAN
devicetree binding, documenting its second register region, additional
"core" clock, and example node.

> diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b=
/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> index f81d56f7c12a5..7149d6d1b2b6a 100644
> --- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> +++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml

[ ... ]

> @@ -223,3 +258,13 @@ examples:
>          termination-gpios =3D <&gpio1 0 GPIO_ACTIVE_LOW>;
>          termination-ohms =3D <120>;
>      };
> +  - |
> +    can@3a8000 {
> +        compatible =3D "amlogic,a9-flexcan";
> +        reg =3D <0x3a8000 0x3200>,
> +              <0x3ab800 0x3c>;
> +        interrupts =3D <0 82 1>;
> +        clocks =3D <&clkc_periphs 1>, <&clkc_periphs 2>, <&clkc_periphs =
3>;
> +        clock-names =3D "core", "ipg", "per";

[Severity: Low]
Should clocks and clock-names be listed before interrupts in this example
node?  The canonical DT property order puts clocks and clock-names after
reg and before interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208064513.8579=
97-1-zelong.dong@amlogic.com?part=3D1
