Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849614;
	b=0MD5LaGP9TsNMzpfCKSgQu6C8L9M+QzBrBSw77RzqUryC973Nx1yBWHklrAdsFUEnCL6
	 fCU0ALdsHur7k0oyjGH16iDLRhcpm8bm9hm0wONGZXAOzXddZQUETQQlks0bKiEoCvb/Y
	 nyW1U2iluAlIlpVt/l3iQ0PHPEs9ECftuErj9dib9KRCplWLNxR3WImftfDA3e4uwWtj7
	 0YQG0qcRThdXi7ud1aaV2M9Mc36Ryl4aneCnH7IW+PbNgrVyJ3IDrrEfSaOzARQBDn7Hn
	 mY7/4DclDF35AttWc4vz6WPIjgxK0/ipO4V180ALzDLItgW2EiGJqas7XCPDpfuC02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849614;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oGqJDr9MyPfWjJt3iNwM+fprNMw9q9ikiG9aciCZhzk=;
	b=TCiSBAIlXYb4AOhq4yNoswxLREh3fxTwMqUd131Mbifr3AL1LHtfup1goLKEFD2a7YaJ
	 uL3X8kpwY3dmMhIeDow9seDaJP94C8qWTrBrlfavtC6plXxIP7cY4XF+UBFzy1mA6UjoE
	 xMGKDA2jqTMHnUbem5emzFXBKa8PpTWHVq2Cx3b5Ye43vBU2t1FkCnuaQUdorrzl9sRHL
	 Aw3QBwlPClpGb/f8QCf1mFRn2vHuU5Y6jLQABjMhVRBElBbv3jvqtELV26wG1ikqWQ9t7
	 9N6sA19IYvoKOCSyxY7esI7QihSrVYRoGmIdRezhIrZQWaG0DXHhlvcTmpXu68kzDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M0Q4k/9P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F93606A33E;
	Wed,  9 Dec 2026 20:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0Q4k/9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7A21F00936;
	Wed,  9 Dec 2026 20:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849613;
	bh=oGqJDr9MyPfWjJt3iNwM+fprNMw9q9ikiG9aciCZhzk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M0Q4k/9Pdtl67jjfkIXcFmEG5ucidDpruGg+UzFwLTqU/0T0GJb/EOIzdsvHcMQeH
	 ZH8rI4IsRCl9jFq1xmcDBr3/jVMr7+yHH6GVHoA37qCLceTbhTqwGx0keynaawf1GK
	 vjZvaQtmiR0qMhkxzcn7Nj9nEWGzJBDaLF1ld/MWuOwW93nBPiJ5CmLPBhAP0PT/RX
	 6vh2fBjlSvZdsKSHIgr77sqsBzQAcynn4al2Ev12a5a7/jPic5S5/5zNYe+lqJ4G9l
	 Y1TA+8H07LA+iQvNxhLjzp5sNpXXQ3u0zxdGeJa9GnVUUU4VaVvzw71oHyYOYNrWoT
	 PtxuI2UN+3gBA==
Subject:
 Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9 support
From: netdev-bot+sashiko@kernel.org
To: zelong.dong@amlogic.com
Cc: neil.armstrong@linaro.org, khilman@baylibre.com, robh@kernel.org,
 martin.blumenstingl@googlemail.com, jbrunet@baylibre.com, mkl@pengutronix.de,
 mailhol@kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 09 Dec 2026 20:53:32 +0000
Message-ID: <179684961255.3144.12169718382793411362@kernel.org>
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>
References: <20261208064513.857997-2-zelong.dong@amlogic.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For amlogic,a9-flexcan the binding requires three clocks named
  "core", "ipg" and "per", but describes none of them.
- [Low] Concern (judged a false positive): the binding adds the
  standalone compatible "amlogic,a9-flexcan" and, for it only, requires…

--

dt-bindings: net: can: flexcan: add amlogic a9 support

This commit adds the amlogic,a9-flexcan compatible to the flexcan binding.
That compatible allows a second reg region for the Amlogic top-level
registers and a third "core" clock. A new allOf if/then/else block limits
reg, clocks and clock-names per compatible, and a new A9 example is added.

> diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> index f81d56f7c12a5..7149d6d1b2b6a 100644
> --- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> +++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml

[ ... ]

> @@ -152,6 +154,39 @@ required:
>
>  allOf:
>    - $ref: can-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,a9-flexcan

[Severity: Low]
At this commit, flexcan_of_match[] in drivers/net/can/flexcan/flexcan-core.c
has no entry for amlogic,a9-flexcan. Also, flexcan_probe() only gets the
"ipg" and "per" clocks and only maps reg[0]. Would a DT node written against
this binding probe at this point in the series?

The later patch "can: flexcan: add support for Amlogic A9 SoC" seems to
close this gap:

- it adds the amlogic,a9-flexcan entry to flexcan_of_match[]
- it gets the core clock with devm_clk_get(&pdev->dev, "core")
- it maps reg[1] with devm_platform_ioremap_resource(pdev, 1)

So the binding and the driver agree by the end of the series, and this is
probably fine as it stands. I'm only noting the ordering.

> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: FlexCAN controller registers
> +            - description:
> +                Amlogic top-level registers (version, timestamp, DMA and
> +                glitch filter control)
> +        clocks:
> +          minItems: 3
> +        clock-names:
> +          items:
> +            - const: core
> +            - const: ipg
> +            - const: per

[Severity: Medium]
The A9 branch requires three clocks named core, ipg and per, but none of
them has a description. What does the new core clock drive? And which input
feeds the CAN protocol engine for each fsl,clk-source value?

The driver takes the bit timing reference only from the per clock:

drivers/net/can/flexcan/flexcan-core.c:flexcan_probe() {
    ...
    clock_freq = clk_get_rate(clk_per);
    ...
}

The A9 node added later in the series by "arm64: dts: amlogic: a9: add CAN
controller" maps them like this:

    clocks = <&clkc_periphs CLKID_SYS_CAN0>,
             <&clkc_periphs CLKID_CAN0_PE>,
             <&clkc_periphs CLKID_CAN0_FILTER>;
    clock-names = "core", "ipg", "per";
    assigned-clock-rates = <80000000> , <80000000>;

That node also uses fsl,clk-source = 0, the same value as the example in
this binding.

In that node, the clock named as the PE clock is bound to ipg. The driver
then computes bit timing from the filter clock, which is bound to per. The
bitrates only come out right because both clocks are set to 80 MHz.

Suppose a board DT sets different rates for these two clocks, or maps the
A9 clocks differently from this undocumented layout. Wouldn't flexcan then
compute the prescalers from the wrong frequency and program a wrong bitrate?

I couldn't confirm from the tree which input CLKSRC=0 selects on A9. Could
the binding describe each clock, so the mapping to the hardware is clear?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208064513.857997-1-zelong.dong%40amlogic.com
