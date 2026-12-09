Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849617;
	b=Y2myJVR9iL2+Yal3/8e9SKsUT9Ql16X++Xz/mEuixOvrejM4eOoiXXjgkWcRMRLROqlD
	 uvyDE0Q2LqN6eOWcP+Lb8WRMjx3nyDJOy2eZt7a7decIMOAG7AhiHiTs6pqQ9seEVUs3b
	 wJ0uf9KRO36YBSO+5PyrA/PdUssaC5NCjfa+GDfItritwaQQJJvSiJI391y7wync4VJN1
	 t53m67z0kA0cCh7Wwp22XxfbmfowAEqzQiZN2XFilTeFSf+bJ0X0/gRIaENL1hug0S2Zu
	 1is5Zmqyw0QM1vAmi9O6UAeYxWSEieefOtm1nnyZV8cIShBKvWmPcSuPww31z6+GmRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849617;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c/WfhYJhzI6WCFZa8AaRjwovZU00iOIsPsJBjc1S5xI=;
	b=DNltIhqnLxoUN6dSdIzgS0beQRPBbzX//A8fWmm373onRMPybKQ/XHdPJpEzmfnO/rzW
	 B2QK5wsiMu0VUa+xeMQ8LLlprRaU01qPyz6TMLT8zzFNu+MXdUOfqUAyN9p0N45L5r4zj
	 yoqONw1riaO+8Tg82r4EeTStqEzT7E1d07m+2fJoVZC22YBii8iEnWwS7Wmz98IWc94hE
	 jbmJ4qjOzyUKIfpCjkETOC3Wt/da2mevPUYZe6vvZCUVgX2g4DvpkiVnmPTACbjgwCTgR
	 5BnHwhhrnmpJBwESZ1erNljmibnEP6sJv6ma1HKJtQNIQN+7jqY3cEv5WzdFk2RjUSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWm+udpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB3606A33C;
	Wed,  9 Dec 2026 20:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWm+udpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55C01F00A07;
	Wed,  9 Dec 2026 20:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849616;
	bh=c/WfhYJhzI6WCFZa8AaRjwovZU00iOIsPsJBjc1S5xI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NWm+udpIar6kIMEnbVoWT1fJJSstkEstASD8Dro05+KDfHBYkgkvztnK0cG4yTD4r
	 QlaqKq+Zf+f7puBFQhaVGBqtAZ2J+bvcOQlEV4fPEgNjLdmD1iegcjD7W8eaYWAGfm
	 Ue5wO2WDmz0eB9Ru/eSiMWhoRGIb3VqLcE2KFxsXNpnkfoZjgtmcrPkGZcSS3EnGNT
	 8496Evr5A/jdZs3S+CUZcHu5Uv7N/pgZn70uRw0CU8Lomkk5r0PujmbXoVtnWjwxXM
	 Fcrf10dOUr/J6m7phzbSfqskIxsZ5B4yzQSmS9du0jYMDS7Pqh+Mg0AmZohq7OSqnt
	 ZHPpqts3zE4fA==
Subject: Re: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
From: netdev-bot+sashiko@kernel.org
To: zelong.dong@amlogic.com
Cc: neil.armstrong@linaro.org, khilman@baylibre.com, robh@kernel.org,
 martin.blumenstingl@googlemail.com, jbrunet@baylibre.com, mkl@pengutronix.de,
 mailhol@kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 09 Dec 2026 20:53:35 +0000
Message-ID: <179684961538.3144.4607521177408398382@kernel.org>
In-Reply-To: <20261208064513.857997-4-zelong.dong@amlogic.com>
References: <20261208064513.857997-4-zelong.dong@amlogic.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new flexcan0 node in amlogic-a9.dtsi refers to labels and
  macros that the dtsi neither defines nor includes, so the A9 BY401 DTB…
- [Medium] The single FlexCAN SPI is declared as `<GIC_SPI 82
  IRQ_TYPE_EDGE_RISING>`, but flexcan_irq() is written for a level-…
- [Medium] arm64: dts: amlogic: a9: CAN0 power domain off drops top-level
  register setup
- [Low] In flexcan0, the clock named for the protocol engine is not the
  one the driver uses for bit timing.

--

arm64: dts: amlogic: a9: add CAN controller

This adds a FlexCAN controller node to the Amlogic A9 SoC dtsi, adds
pinctrl groups for the CAN0 pins, and enables the controller on the
BY401 board.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
> index 91f4cf319b0d8..7f25f6c8c6a63 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi

[ ... ]

> @@ -190,6 +204,23 @@ clk_msr: clock-measure@48000 {
>  				compatible = "amlogic,a9-clk-measure";
>  				reg = <0x0 0x48000 0x0 0x1c>;
>  			};
> +
> +			flexcan0: can@3a8000 {
> +				compatible = "amlogic,a9-flexcan";
> +				reg = <0x0 0x3a8000 0x0 0x3200>,
> +				      <0x0 0x3ab800 0x0 0x3c>;
> +				interrupts = <GIC_SPI 82 IRQ_TYPE_EDGE_RISING>;

[Severity: Medium]
Should this be IRQ_TYPE_LEVEL_HIGH? FlexCAN interrupt sources are sticky
write-1-to-clear flags (the IFLAG mailbox bits and the ESR error, state
and wake bits). amlogic_a9_devtype_data does not set
FLEXCAN_QUIRK_NR_IRQ_3, so RX, TX echo and error events all share this
one line.

flexcan_irq() loops only over the RX flags. It reads and acks the TX and
ESR flags once per call:

drivers/net/can/flexcan/flexcan-core.c:flexcan_irq() {
    ...
		while ((reg_iflag_rx = flexcan_read_reg_iflag_rx(priv))) {
    ...
	reg_iflag_tx = flexcan_read_reg_iflag_tx(priv);

	/* transmission complete interrupt */
	if (reg_iflag_tx & priv->tx_mask) {
    ...
		flexcan_write64(priv, priv->tx_mask, &regs->iflag1);
    ...
	reg_esr = priv->read(&regs->esr);
    ...
}

Suppose the A9 wrapper passes the IP's level output to the GIC
unchanged. A new RX frame can then arrive after the RX loop exits while
the TX flag is still set. The line never drops, so the GIC latches no
new rising edge.

After the TX ack, the pending RX flag keeps the line high and no further
interrupt is taken. Would RX, TX echo and error handling then stall
until the interface is restarted?

The binding example in this series also uses interrupts = <0 82 1>, so
the DT matches the vendor's choice. The other FlexCAN users in the
binding examples use IRQ_TYPE_LEVEL_HIGH, though. Could the output type
of the A9 CAN wrapper be confirmed?

> +				clocks = <&clkc_periphs CLKID_SYS_CAN0>,
> +					 <&clkc_periphs CLKID_CAN0_PE>,
> +					 <&clkc_periphs CLKID_CAN0_FILTER>;

[Severity: Medium]
Does this build? The clocks and assigned-clocks properties reference
&clkc_periphs, and power-domains below references &pwrc. Neither label
is defined in amlogic-a9.dtsi or in amlogic-a9-a311y3-by401.dts.

CLKID_SYS_CAN0, CLKID_CAN0_PE, CLKID_CAN0_FILTER and PWRC_A9_CAN0_ID are
defined in include/dt-bindings/clock/amlogic,a9-peripherals-clkc.h and
include/dt-bindings/power/amlogic,a9-pwrc.h. The dtsi includes only
these headers:

#include <dt-bindings/interrupt-controller/irq.h>
#include <dt-bindings/interrupt-controller/arm-gic.h>
#include <dt-bindings/gpio/gpio.h>
#include <dt-bindings/pinctrl/amlogic,pinctrl.h>

So cpp leaves those names unexpanded, and dtc would reject them along
with the missing labels. The Makefile has this line:

dtb-$(CONFIG_ARCH_MESON) += amlogic-a9-a311y3-by401.dtb

With that, would make dtbs fail at this commit for any arm64 config with
ARCH_MESON enabled, including defconfig?

Adding the headers alone would not be enough, because the clock
controller and power controller nodes are also missing. Is there a
prerequisite series that adds those nodes, and should the commit message
mention it? The other patches in this series (the dt-binding and the
flexcan driver) do not seem to add them.

> +				clock-names = "core", "ipg", "per";
> +				assigned-clocks = <&clkc_periphs CLKID_CAN0_PE>,
> +						  <&clkc_periphs CLKID_CAN0_FILTER>;
> +				assigned-clock-rates = <80000000> , <80000000>;
> +				fsl,clk-source = /bits/ 8 <0>;

[Severity: Low]
Is "per" the right name for CAN0_FILTER? With this mapping CAN0_PE
becomes "ipg" and CAN0_FILTER becomes "per". flexcan_probe() takes the
bit-timing reference only from the "per" clock:

drivers/net/can/flexcan/flexcan-core.c:flexcan_probe() {
    ...
		clk_per = devm_clk_get(&pdev->dev, "per");
    ...
		clock_freq = clk_get_rate(clk_per);
    ...
}

The binding describes fsl,clk-source = 0 as the oscillator clock for the
protocol engine. If CTRL1.CLKSRC=0 actually routes CAN0_PE to the PE,
would the driver compute bit timing from CAN0_FILTER instead?

In drivers/clk/meson/a9-peripherals.c the two are independent selectors
with different parent sets:

static A9_COMP_SEL(can0_pe, CAN_CLK_CTRL, 9, 0x7, a9_can_pe_parents, a9_can_pe_parents_val_table);
...
static A9_COMP_SEL(can0_filter, CAN_CLK_CTRL1, 9, 0x7, a9_can_filter_parents, NULL);

The A9 top-level block also has FLEXCAN_TOP_CTRL_GLITCH_FILTER_*
controls, which suggests CAN0_FILTER clocks the glitch filter rather
than the PE.

Both assigned rates are 80 MHz today, which hides any mismatch. The
rates could diverge if a board overrides one of them, or if one parent
cannot reach 80 MHz exactly. In that case the programmed bitrate would
silently differ from the requested one.

Could someone confirm which A9 clock feeds the PE when CLKSRC=0? If it
is CAN0_PE, it should be bound to "per"; otherwise, could the mapping be
documented?

> +				power-domains = <&pwrc PWRC_A9_CAN0_ID>;
> +				status = "disabled";
> +			};
>  		};
>  
>  		gic: interrupt-controller@ff800000 {

[Severity: Medium]
Can the top-level CAN registers survive a power-off of this domain?
In meson-secure-pwrc.c, A9_CAN0 is declared as SEC_PD(A9_CAN0, 0)
without GENPD_FLAG_ALWAYS_ON, so genpd can turn it off through
meson_secure_pwrc_off() whenever flexcan0 is runtime suspended.

The flexcan driver in this series programs the A9 top-level block (the
second reg region at 0x3ab800) only once. flexcan_top_level_init() sets
up top_regs->ts (timestamp enable, external tick enable, tick value)
and top_regs->ctrl (glitch filter enable and select), and it is called
only from register_flexcandev(). register_flexcandev() then calls
pm_runtime_put(priv->dev), which drops the usage count taken in
flexcan_probe() to zero and lets genpd power off PWRC_A9_CAN0_ID before
the interface is ever opened.

On the next flexcan_open(), pm_runtime_resume_and_get() ends up in
flexcan_runtime_resume(), which only calls flexcan_clks_enable(), and
flexcan_chip_start() does not call flexcan_top_level_init() either. The
same applies after flexcan_close() and after system suspend/resume.

If the register block at 0x3ab800 sits inside the CAN0 power domain and
resets when it is powered off, wouldn't the timestamp and glitch filter
configuration be lost on every boot with CONFIG_PM before the first
frame is sent or received?

Could you confirm which power domain the top-level registers belong to?
If they are reset with CAN0, should flexcan_top_level_init() be called
from flexcan_chip_start() or the runtime resume path instead of only at
registration?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208064513.857997-1-zelong.dong%40amlogic.com
