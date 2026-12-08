Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713028;
	b=oZWGcoygfDp+ic4XdcI0OCSNWFgDy5ndMtQDknFBOLBLqRcYvQbOMP0ZwuCTaTJndJEW
	 lUNwG8J24/jNYsNbJsQ9utqDKxRXwJBawVYdpl5Q+M9J5ATk80VTGfVAhIm8W9jqKz3Ga
	 hhborjLYVAl3q6h8Lnja+oJ2sjlEqTj5cGaHeyVKEh4FAtewNUBX4MeviWJJLY/Oq5T0l
	 d89Onfph6SYU0LDOERuJdCRDHY94Cbfq/r2L+A1QpH5+XhtKq+mKEuny4armQmbGKoT5M
	 gME91WywgI54ETawPjYQfZH2V/hO/mEhRsedgVdSazjN+tIZPC7ELwZKNT+3dC6mk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0fBVkOr2i6cUytUJEym2x/7i11dRgv6cukB31tvagO0=;
	b=gMMON1U0YmrMzWE/sWH8sF1H5HaafmmpuxR//dn02GzElFpw8OOIqulLKzk0UebFTX2y
	 cQfTALk1c4s3DPP/ER8YvjnB0TGWbiz+BOQ1Ye7lxeugqLACwHPLB7kI5ZDTQUvcNKKRz
	 A1K8ij3Idt3YQOUSYTDwggDhlwkiVBtAecybz7/r0bAR7hzJnXiiQRr9ZtMts34BpQPHl
	 LXeMb2tMgh2sOZfqGkDlbdHoDSXVO06JH5hCW1NYy4jU/uDg14EWKoN7Tjmz78GKyuBT1
	 ULLVS+XMvJx1MJRowHZe4rBIdyRIDxiY2/AUfnANLKNZoHYwiOBWMZFVeZ/OQ/N60zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcdXaNM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D256606A31D;
	Tue,  8 Dec 2026 06:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcdXaNM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13E71F0092B;
	Tue,  8 Dec 2026 06:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713028;
	bh=0fBVkOr2i6cUytUJEym2x/7i11dRgv6cukB31tvagO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IcdXaNM0n35OZw/OpbXgzKiuNZ7Qa/A3r2zPtY6ZaBMYW0BTxevjNEVOS/wWMjsnb
	 IFeX2BRViTNn7ZGi/zEd77X96fPoZC125IBK3DTz8GsFVwwH26gAyn70yemuwYGF6x
	 b9DwajnmAHhCSLLNhVA8Mh1OyIDhLyZ8bIjmVvnrwPzUlha1wlkqSM8it9XsF/oKor
	 GCu1eYcwmOBMufcc4XsvcKBpnZLPKmBAI/9gFXa11kVvZa9TiI1wg8MDlv48iAXk1T
	 PN4dtkLsPlfwiH1kJ8MNFyKC7TjN9HDyLr93yE3OqdiewvH6paqCYWxNkocF+h2a1h
	 keeeNFpNKSwDQ==
Message-ID: <sashiko-outbox-255896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "zelong dong" <zelong.dong@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208064513.857997-3-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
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
Date: Tue, 08 Dec 2026 06:57:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] can: flexcan: top-level registers lost after power-off or
  suspend/resume
- [Medium] can: flexcan: unconditional ioremap of resource 1 logs errors
  on other SoCs
- [Medium] can: flexcan: flexcan_probe() swallows core clock errors and
  EPROBE_DEFER
- [Low] can: flexcan: unreachable -ENODEV check after
  devm_phy_optional_get()
--

commit 09483ed02f34852ba5bf8d7794e689010ff8a560
Author: Zelong Dong <zelong.dong@amlogic.com>

can: flexcan: add support for Amlogic A9 SoC

This commit adds FlexCAN support for the Amlogic A9 SoC, introducing a new
devtype, a core clock, and initialization for an additional top-level
register block during probe.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index e9b8226782135..ec910f75ed053 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -1879,6 +1933,9 @@ static int register_flexcandev(struct net_device *d=
ev)
>  	if (err)
>  		return err;
> =20
> +	if (priv->top_regs)
> +		flexcan_top_level_init(priv);
> +
>  	/* select "bus clock", chip must be disabled */

[Severity: High]
Are the top-level registers lost when the CAN power domain powers off?

register_flexcandev() is the only caller of flexcan_top_level_init(), and
it calls pm_runtime_put() before returning.  In meson-secure-pwrc.c,
A9_CAN0 and A9_CAN1 are not GENPD_FLAG_ALWAYS_ON, so runtime or system
suspend powers the domain off.

Neither flexcan_runtime_resume() nor flexcan_chip_start() restores
top_regs, leaving timestamps (needed for FLEXCAN_QUIRK_USE_RX_MAILBOX) and
the glitch filter disabled.  Calling flexcan_top_level_init() in
flexcan_chip_start() or flexcan_runtime_resume() would restore them.

[ ... ]

> @@ -2106,7 +2165,9 @@ static int flexcan_probe(struct platform_device *pd=
ev)
>  		return PTR_ERR(reg_xceiver);
> =20
>  	transceiver =3D devm_phy_optional_get(&pdev->dev, NULL);
> -	if (IS_ERR(transceiver))
> +	if (PTR_ERR(transceiver) =3D=3D -ENODEV)
> +		transceiver =3D NULL;
> +	else if (IS_ERR(transceiver))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(transceiver),
>  				     "failed to get phy\n");

[Severity: Low]
Can devm_phy_optional_get() ever return -ENODEV?

devm_phy_optional_get() already converts -ENODEV to NULL internally (and
its !CONFIG_GENERIC_PHY stub returns NULL), so this branch is unreachable
and the commit message description of it is inaccurate.

[ ... ]

> @@ -2124,6 +2185,10 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  	}
> =20
>  	if (!clock_freq) {
> +		clk_core =3D devm_clk_get(&pdev->dev, "core");
> +		if (IS_ERR(clk_core))
> +			clk_core =3D NULL;
> +
>  		clk_ipg =3D devm_clk_get(&pdev->dev, "ipg");

[Severity: Medium]
Does clearing clk_core on any error swallow -EPROBE_DEFER and other clock
failures?

If the core clock defers or fails to resolve on Amlogic A9, probe continues
with priv->clk_core =3D=3D NULL and register_flexcandev() accesses top_regs=
 and
regs without enabling the required core clock.

Using devm_clk_get_optional() and propagating IS_ERR(clk_core), or
requiring devm_clk_get() after resolving devtype_data, would preserve
deferred probe and lookup errors.

[ ... ]

> @@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  	regs =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(regs))
>  		return PTR_ERR(regs);
> +	top_regs =3D devm_platform_ioremap_resource(pdev, 1);
> +	if (IS_ERR(top_regs)) {
> +		if (PTR_ERR(top_regs) !=3D -EINVAL)
> +			return PTR_ERR(top_regs);
> +		top_regs =3D NULL;
> +	}

[Severity: Medium]
Will calling devm_platform_ioremap_resource(pdev, 1) unconditionally log
an error on every non-Amlogic FlexCAN platform?

All other FlexCAN bindings define only one reg entry, so
platform_get_resource() returns NULL and __devm_ioremap_resource() logs a
dev_err_probe() error on every probe.  Ignoring -EINVAL also silently skips
flexcan_top_level_init() on Amlogic A9 if its second reg entry is missing.

Resolving devtype_data earlier and mapping resource 1 only for devtypes
with top-level registers would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208064513.8579=
97-1-zelong.dong@amlogic.com?part=3D2
