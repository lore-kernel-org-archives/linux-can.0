Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713315;
	b=MtlB1WhUqqsZOD2yuar8j+b6Up4i5d8hKByu9pG5V96gkJ8VV29oHgT08MVsrC85SGMi
	 /nVzgPliTdNaQNHC5o87a5jnIJfyiXVsxEI4DXrU3Fi3GeXH99LIVg04dj/W4rAJbCG3p
	 os9DPMCR4O+yhkT7QwpRn4h/EJFhpYz132HqhIrBkQ6KbKALfLaMEOUwv8Yp+QOkWrEhP
	 eegC/QORgftI298drEcyMPyZCRVPL1GeSLMY1/4AsRd71MsJK8uByqHd7Ub7B4aM/41WB
	 TDeS/QIXvtIVA5RrIb/j9B/i4Wn3AGKwrPISoJDbn8QOGj3C10aBo4CSvMAETBFXAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LHKEoLVZafMc65Z6cVmG+2AYn7UVF2HnF/E/sRR0nfs=;
	b=mir3XDYBssWVz/9Llzpkc1D5UGcIdMEKNNMywSV52FxBeRnMiD3uxglL1XKmD2PXLFls
	 MOCmN6lt+TP8zd+/RJpq7W7jZbwnuc0Rg3w7dMvt6OSqa/zorPWru2qL4dh0Ww0WNVoEn
	 74io0wn9QGFaDnhlfFXa3hOWbzGNKFGZkPOL1KBix1CXjBqs21+r8Hyv9hgc+Ikt9tlk1
	 z9OwiUeR2KD6k8s97gAs8YCXpQPvVsgPhCFW86UxOC6eCoSvb1gwHjJVImyQmcUvVo7qA
	 aaYVf3HaHHgU2w5T/uq71kZrBFAcPiQ4kDF6JEbzaO5P+FVnuISsMc65t9F4z1HurNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoIghSQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08570606A31D;
	Tue,  8 Dec 2026 07:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoIghSQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F001F0092B;
	Tue,  8 Dec 2026 07:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713314;
	bh=LHKEoLVZafMc65Z6cVmG+2AYn7UVF2HnF/E/sRR0nfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eoIghSQL3LL9FYVHljRlmpBBUjApbbPAbD0992SOG3kMwqdL6DZOSxtL2z/nFQ/tg
	 Qarqv3G/Kes3hJIJUjl2HEURRILaK68fx/WEm9qdlXxfkLl/ZPqF566GUnlKO92osx
	 P0zBOryAYvmIO27lbUAWGPISQvgBDqpBq8Xn9jmS5Q02oxAzVNVPHwUsHovO7ZJQgj
	 a43KvTaDmg+4lspKgYBDl5YPbQL6RRSf4DKVNXgw0JIGeMJpP0Y+jNfuR3SjFfFg1o
	 idp9X4T59NKvatBhFvqZYy6R1LtWC5N5Kw7w9wmRa+IJ1JWi7MCTsbOWRO1/qIlm4X
	 BF6n+zrenBBpQ==
Message-ID: <sashiko-outbox-255901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "zelong dong" <zelong.dong@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208064513.857997-4-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-4-zelong.dong@amlogic.com>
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
Date: Tue, 08 Dec 2026 07:01:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: amlogic: a9: flexcan0 breaks DTB build with missing
  headers/labels
- [Medium] arm64: dts: amlogic: a9: flexcan0 maps filter clock to per
  instead of PE clock
- [Medium] arm64: dts: amlogic: a9: CAN0 power domain off drops
  top-level register setup
- [Medium] arm64: dts: amlogic: a9: flexcan0 configures edge-triggered
  GIC SPI
--

commit 23750599227def11020dc721fbebea0cfd615df2
Author: Zelong Dong <zelong.dong@amlogic.com>

arm64: dts: amlogic: a9: add CAN controller

This commit adds the FlexCAN controller node and CAN pinctrl groups to
the Amlogic A9 SoC devicetree, and enables the controller on the BY401
board.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-a9.dtsi
> index 91f4cf319b0d8..7f25f6c8c6a63 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi

[ ... ]

> @@ -190,6 +204,23 @@ clk_msr: clock-measure@48000 {
>  				compatible =3D "amlogic,a9-clk-measure";
>  				reg =3D <0x0 0x48000 0x0 0x1c>;
>  			};
> +
> +			flexcan0: can@3a8000 {
> +				compatible =3D "amlogic,a9-flexcan";
> +				reg =3D <0x0 0x3a8000 0x0 0x3200>,
> +				      <0x0 0x3ab800 0x0 0x3c>;
> +				interrupts =3D <GIC_SPI 82 IRQ_TYPE_EDGE_RISING>;

[Severity: Medium]
Should this interrupt be IRQ_TYPE_LEVEL_HIGH rather than
IRQ_TYPE_EDGE_RISING?

flexcan_irq() checks RX, TX, and error status in a single pass and exits
its RX loop when can_rx_offload_irq_offload_timestamp() returns 0.  With a
level-sensitive IRQ line, a flag arriving while another source holds the
line high prevents a new rising edge and wedges CAN interrupts.

The binding example in commit "dt-bindings: net: can: flexcan: add amlogic
a9 support" also uses edge-triggered flags and should be checked as well.

> +				clocks =3D <&clkc_periphs CLKID_SYS_CAN0>,
> +					 <&clkc_periphs CLKID_CAN0_PE>,
> +					 <&clkc_periphs CLKID_CAN0_FILTER>;
> +				clock-names =3D "core", "ipg", "per";

[Severity: Medium]
Does this bind CLKID_CAN0_FILTER to "per" instead of CLKID_CAN0_PE?

flexcan_probe() derives priv->can.clock.freq from the "per" clock, so
this uses the glitch filter clock rate for CAN bit timing instead of the
Protocol Engine clock.  Both are assigned 80 MHz here, but any board
that runs them at different rates will compute wrong bit timing.

> +				assigned-clocks =3D <&clkc_periphs CLKID_CAN0_PE>,
> +						  <&clkc_periphs CLKID_CAN0_FILTER>;
> +				assigned-clock-rates =3D <80000000> , <80000000>;
> +				fsl,clk-source =3D /bits/ 8 <0>;
> +				power-domains =3D <&pwrc PWRC_A9_CAN0_ID>;

[Severity: High]
Does this break the amlogic-a9-a311y3-by401.dtb build?

amlogic-a9.dtsi does not include
dt-bindings/clock/amlogic,a9-peripherals-clkc.h or
dt-bindings/power/amlogic,a9-pwrc.h, leaving CLKID_SYS_CAN0,
CLKID_CAN0_PE, CLKID_CAN0_FILTER, and PWRC_A9_CAN0_ID unexpanded.

In addition, neither &clkc_periphs nor &pwrc is defined in
amlogic-a9.dtsi or amlogic-a9-a311y3-by401.dts, so dtc fails with
unresolved phandle references under CONFIG_ARCH_MESON.

[Severity: Medium]
Can powering off PWRC_A9_CAN0_ID drop the top-level CAN0 register setup?

A9_CAN0 in meson-secure-pwrc.c does not set GENPD_FLAG_ALWAYS_ON, so
genpd powers the domain off when register_flexcandev() calls
pm_runtime_put() at the end of probe.

flexcan_top_level_init() is only called once during probe, and neither
flexcan_runtime_resume() nor flexcan_chip_start() calls it again.  If
the 0x3ab800 top-level register block loses state on power-off, the
timestamp and glitch-filter setup is lost before the interface opens.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208064513.8579=
97-1-zelong.dong@amlogic.com?part=3D3
