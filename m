Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597099;
	b=QvoV3e/IguWIL/UM9awxvs6Xl9Zl9DNwn8j+1woTZJHuI04lSH/VFjWg7VVMp31Obdqp
	 VUJ18kUJzCMfWneLRVv//4O89Ojp57NTq0pgF8GFlU8ynVutnZ/aR9yexPeE58IJsimV5
	 7y63C4F9l9fI+En4Il7k7ruiVLRfelRsSHT6MRVYOf2FK/5DaVxPu6WGoY+MfsVHzqcAe
	 NOlUs+Qk8yYUKXNjGPcxGegM3R4IXRrkNIa+Ibyk+qBQ+x3rpsi7TM8qptkCLO3pasnLI
	 lCGGLu9g5qfKdSarPngI1K9AJF7yMa51xsaissKGednzwLTN/BzjWp4ThgmdMlafmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o2SmZW2zGKVPqjX2QjtFtL535uOoZil4LpG4dheXEMw=;
	b=xdllZgWHdlTmDN5Cm1EISDkJ1qIrd5I0kLkvTgY/b6qXkvUo8dVQ4/mnd2iNHX6kV3ED
	 V+69tQd/Estyhjig+w4ABurbwMPgPH1lEEqVD3ZIJw9d7b6W5MiEGU+yflgpRgRIL5WUL
	 ZZVniE4+/kIIvwu5kd/5tq1ImKKWys25ULchb8UYyml4HWwRmrh4ZDtLpiyMO7xVQhzeW
	 80YSJw1TPXeR9DxAxWbCDHcaJfiR8ClBL7VY2ZqN5s49nK1np6ytb9bI8IT8VwEISIkts
	 7x1ydXFez4Z24K0RAe7OboCKWPVTjat7IP63ZIiY86ojxOwaS2l6UlvJ8rzPQClt/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPtdSURo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CEF606A31F;
	Wed, 30 Dec 2026 02:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPtdSURo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A781A1F000DA;
	Wed, 30 Dec 2026 02:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597099;
	bh=o2SmZW2zGKVPqjX2QjtFtL535uOoZil4LpG4dheXEMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SPtdSURoERqvcewHt06xB49HPjWQ0ybf8dc5XGGkp9hK67t5tR5Yc9SLZAa4Vk+Gh
	 VYhaLkDz/DHT0p2VrzjjgGsgatBrPDOdudZZLHAyIxpGoDkylkvyyl6y7UaSqjp6l4
	 iHDmu6k+iamAFqkkPbUL/sx+ANfzIaNxpmcyJ6rL0ffUHLBTFIlpYJuG7sP1AIa961
	 CugxGuW40AVFqwYcSsH6hMW3XHg72bhYftw1htELaz7PUHlysrGkB2IlyZ6sQq/s35
	 qK7KBhnm9pxEReYhq5NkS2nQ57zic+i4hF4ctfVNv39S/XGFxGnWeNXvyIsVsVoKiZ
	 7D1dkkEiUKxFQ==
Message-ID: <sashiko-outbox-292250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changhuang Liang" <changhuang.liang@starfivetech.com>
Cc: devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261230021014.449129-3-changhuang.liang@starfivetech.com>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
 <20261230021014.449129-3-changhuang.liang@starfivetech.com>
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
Date: Wed, 30 Dec 2026 02:18:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: can: ipms,can.yaml lists interrupts before clocks
- [Low] dt-bindings: can: ipms,can.yaml omits JHB100 CAN timer clock
--

commit 1c043e11f43df2f6ff4b237da879fe2cbd41898c
Author: Changhuang Liang <changhuang.liang@starfivetech.com>

dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL

This commit adds the Device Tree binding schema for the Fraunhofer IPMS
CAN-CTRL controller, including support for the StarFive JHB100 SoC
variant.

> diff --git a/Documentation/devicetree/bindings/net/can/ipms,can.yaml b/Do=
cumentation/devicetree/bindings/net/can/ipms,can.yaml
> new file mode 100644
> index 0000000000000..b06f187e3efa5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
> @@ -0,0 +1,84 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1

[Severity: Low]
Should interrupts be listed after clocks and clock-names?  DT binding
schemas and example nodes follow the canonical property order with clocks
and clock-names before interrupts, and the same ordering appears in
required and examples as well.

> +
> +  clocks:
> +    items:
> +      - description: CAN protocol clock
> +      - description: host interface clock
> +
> +  clock-names:
> +    items:
> +      - const: can
> +      - const: host

[Severity: Low]
Should clocks and clock-names also describe the JHB100 CAN timer clock?

include/dt-bindings/clock/starfive,jhb100-crg.h defines three clocks per
CAN controller (JHB100_PER2CLK_CAN0_CORE_DIV, JHB100_PER2CLK_CAN0_TIMER,
and JHB100_PER2CLK_MAIN_ICG_EN_CAN0, plus matching CAN1 clocks), while
this binding and its example only list two.

Constraining clocks and clock-names to two entries prevents JHB100 device
trees from describing the timer clock without failing dt_binding_check if
timer or timestamping support is added later, unless that clock is not
connected in hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230021014.4491=
29-1-changhuang.liang@starfivetech.com?part=3D2
