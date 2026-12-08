Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760112;
	b=FXNrp+24Rq1jXmMQFOfygYfHf1wct/EiihKYlyg1pp+JXP7DqfcrmRImhSMBCuanqyiK
	 k7TTmyk3HoIjYuvBKJnadapmKWkUUUYar8WASuDMRZ3+3EG4gokHhFhWvdUKLtTVszpl0
	 KkPEcSnk0PLpaTLQ0xbY5LnxG5O/uOJ492HSopZETPYE3nAx10Dy95mmb+L4K5noFMRwa
	 RQEJogAQ5kohyFnA1Dbo27AQSjFwDKP1SxoSoNHmmAAs+Oi7hENTElSzQiI89P2wSwcc3
	 1vZ8+H1fyCsEA4mSI9HkAUdPWK22RJiWQ0riiQokVjTKMnnM14KrPpqgDWn+4H0XTTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760112;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=d3R1q61A2EHxzSRwoMxKL95ilC2yKGH3Ya8qDW409HM=;
	b=hZKQnervFUdjJKOdlc3R83/x9fARSrhD1hJth7G94tN+P/ALAMlPQz6IE+VWDT9JtK3k
	 UDl2Qd/MNgLlyO3zcazaoFmNNaRLlUi8UV8UyTgactZkd5AHb+KlsJZyrUH4VSMFzZrOG
	 zcsZtGPU/VtCWVd1SkIFh9uYkwhPhVikQEdnzZ4TxxCIa5UYD2AV3QhxUnVB3Gc8+Gx1M
	 PmRUeXVBuzrUXhe/mwThTvLOHaXTpfuvTxj2yle5JjdDVDvZSMMLeJgqRGl5doOBBmeID
	 VWwvcbMAc9X5okeQ+ISGoDZC/PDVnakE7+UMEdib1aueHKMr+tAV6AOVLI4Mf54mTNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LuETllGn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D911D606A32D;
	Tue,  8 Dec 2026 20:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D911D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LuETllGn
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2170920151D;
	Tue, 08 Dec 2026 21:01:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d3R1q61A2EHxzSRwoMxKL95ilC2yKGH3Ya8qDW409HM=;
	b=LuETllGnyO6LiaoCal46V6iQr054XFMZgKDraPPQE32f0M05lUtVkW4B6zwkL3H+Q5o0kW
	QHfQco4G/mazwJNu5BpAwjVDB4Lv103z95pHgQfkQRfzwCV3vsTNAnSRMPWRBImimPxiA6
	bIi0uhbFjrJ6pAJhZmWd+lKVDMJYUJXW5kXuOVwijy3gl1YRyFJPjder7RVPcaY9Mnq86p
	ORuXxdGdIH/kN1ot1xX9hZyZ2NZIafmie1ZJihQqYIw6iD6m7mwk4v3fUZN5YqQfhFhvcm
	vc1yuagDE65QrgKJ0t3n6+gMURdq7FETsS7ARMZFgB92BvfmN9gRdauOoPyOAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d3R1q61A2EHxzSRwoMxKL95ilC2yKGH3Ya8qDW409HM=;
	b=a42j7NG0THfo3tTOB+iKMmZXWY6VzLU/un+YevH+C8TJiFfwo59jwq0EJXrzxjh642yQqb
	BFxCPPlfZzW1x9n91MX64yieJEQr3hLTVcWhTKU+c7C1z0HetTBoxiTZZIexTIUNkQf6+8
	/hseOw7g1u+x63FNOQByCIfOVH1X5oUFPQ1+n4wdx7dZ2EzM42NChA9y/4JBkUz8xePTNe
	nxCArRNQXv4FM5sV+3BSzCGujxFnVrzY4VfrR95MUTKVngCj2gzjbQbuD7uSACQM2Fn61b
	pDx5zquglYiFNfMZiSTTFSub/nrscueSG2Lum54ZSkQ8eY0vw6FBoximFCOM4A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760104; a=rsa-sha256;
	cv=none;
	b=NTMB4VYPYqlRNyoJCnlrwdFMIONa3GVoq7UfjwqKBmOUOl1H2mK4kKenEHBIih5iqmosDq
	NQBBX2bYO2/P+2bwuspfMRTi0lY5ZjMnOI5Zi2mYMT1F2pB+YFIUAhUL1Uoqn0HkB6u1ew
	15HeqWtzE4vcj0L5TNMT0aEDIQ1PJWwfZeS38ol55FOM7mdo/KTkkPVfdNu0IUHwnwsOng
	XukNY4QSJuLlzKWx1+m51eZEKl/RrQynL7k8ys399QkYWnSbG7WLPNztGJTTFj2pmfZwYt
	DWAMzfEI/4HoAyptg+WfWS+RRe6PvwLYPAF8jZ4k7/TH5EoqeB99tUxfUUnl8Q==
Date: Tue, 8 Dec 2026 21:01:43 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dzquguix6uluqlyu"
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-3-zelong.dong@amlogic.com>


--dzquguix6uluqlyu
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 08.12.2026 14:45:12, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
>
> Add a devtype for the FlexCAN controller found on the Amlogic A9 SoC.
> The controller has an additional top-level register block used to
> enable the timestamp with an external tick and to configure the glitch
> filter; program it once during probe.
>
> A "core" clock is required in addition to "ipg" and "per". The
> transceiver PHY is optional on this SoC, so treat -ENODEV returned by
> devm_phy_optional_get() as "no PHY" instead of failing the probe.

It devm_phy_optional_get() doesn't return -ENODEV. Please remove that
change.

> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
> ---
>  drivers/net/can/flexcan/flexcan-core.c | 81 ++++++++++++++++++++++++--
>  drivers/net/can/flexcan/flexcan.h      |  2 +
>  2 files changed, 79 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index e9b822678213..ec910f75ed05 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -205,6 +205,13 @@
>  #define FLEXCAN_MB_CNT_LENGTH(x)	(((x) & 0xf) << 16)
>  #define FLEXCAN_MB_CNT_TIMESTAMP(x)	((x) & 0xffff)
>
> +#define FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL	GENMASK(19, 17)
> +#define FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN	BIT(16)
> +
> +#define FLEXCAN_TOP_TS_EN		BIT(18)
> +#define FLEXCAN_TOP_TS_EXT_TICK_EN	BIT(17)
> +#define FLEXCAN_TOP_TS_TICK_VAL		GENMASK(16, 0)
> +
>  #define FLEXCAN_TIMEOUT_US		(250)
>
>  /* Structure of the message buffer */
> @@ -291,7 +298,16 @@ struct flexcan_regs {
>  	);
>  };
>
> +/* Structure of top level registers */
> +struct flexcan_top_regs {
> +	u32 ver;		/* 0x00 */
> +	u32 ctrl;		/* 0x04 */
> +	u32 dma;		/* 0x08 */
> +	u32 ts;			/* 0x0c */
> +};
> +
>  static_assert(sizeof(struct flexcan_regs) =3D=3D  0x4 * 18 + 0xfb8);
> +static_assert(sizeof(struct flexcan_top_regs) =3D=3D  0x10);
>
>  static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data =3D {
>  	.quirks =3D FLEXCAN_QUIRK_BROKEN_PERR_STATE |
> @@ -397,6 +413,15 @@ static const struct flexcan_devtype_data nxp_s32g2_d=
evtype_data =3D {
>  		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
>  };
>
> +static const struct flexcan_devtype_data amlogic_a9_devtype_data =3D {
> +	.quirks =3D FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS=
 |
> +		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_USE_RX_MAILBOX |
> +		FLEXCAN_QUIRK_BROKEN_PERR_STATE |
> +		FLEXCAN_QUIRK_SUPPORT_FD | FLEXCAN_QUIRK_SUPPORT_ECC |
> +		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX |
> +		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RTR,
> +};
> +
>  static const struct can_bittiming_const flexcan_bittiming_const =3D {
>  	.name =3D DRV_NAME,
>  	.tseg1_min =3D 4,
> @@ -622,18 +647,30 @@ static int flexcan_clks_enable(const struct flexcan=
_priv *priv)
>  {
>  	int err =3D 0;
>
> +	if (priv->clk_core) {
> +		err =3D clk_prepare_enable(priv->clk_core);
> +		if (err)
> +			return err;
> +	}
> +
>  	if (priv->clk_ipg) {
>  		err =3D clk_prepare_enable(priv->clk_ipg);
>  		if (err)
> -			return err;
> +			goto err_disable_core;
>  	}
>
>  	if (priv->clk_per) {
>  		err =3D clk_prepare_enable(priv->clk_per);
>  		if (err)
> -			clk_disable_unprepare(priv->clk_ipg);
> +			goto err_disable_ipg;
>  	}
>
> +	return 0;
> +
> +err_disable_ipg:
> +	clk_disable_unprepare(priv->clk_ipg);
> +err_disable_core:
> +	clk_disable_unprepare(priv->clk_core);
>  	return err;
>  }
>
> @@ -641,6 +678,7 @@ static void flexcan_clks_disable(const struct flexcan=
_priv *priv)
>  {
>  	clk_disable_unprepare(priv->clk_per);
>  	clk_disable_unprepare(priv->clk_ipg);
> +	clk_disable_unprepare(priv->clk_core);
>  }
>
>  static inline int flexcan_transceiver_enable(const struct flexcan_priv *=
priv)
> @@ -1354,6 +1392,22 @@ static void flexcan_set_bittiming(struct net_devic=
e *dev)
>  		return flexcan_set_bittiming_ctrl(dev);
>  }
>
> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> +{
> +	u32 reg;
> +	struct flexcan_top_regs __iomem *top_regs =3D priv->top_regs;
> +
> +	reg =3D FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> +	priv->write(reg, &top_regs->ts);
> +
> +	reg =3D priv->read(&top_regs->ctrl);
> +	reg &=3D ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> +	reg |=3D FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
                                                              ^
Please define a constant for the "2"

can you use FIELD_MODIFY()?

> +	priv->write(reg, &top_regs->ctrl);
> +}
> +
>  static void flexcan_ram_init(struct net_device *dev)
>  {
>  	struct flexcan_priv *priv =3D netdev_priv(dev);
> @@ -1879,6 +1933,9 @@ static int register_flexcandev(struct net_device *d=
ev)
>  	if (err)
>  		return err;
>
> +	if (priv->top_regs)
> +		flexcan_top_level_init(priv);
> +
>  	/* select "bus clock", chip must be disabled */
>  	err =3D flexcan_chip_disable(priv);
>  	if (err)
> @@ -2070,6 +2127,7 @@ static const struct of_device_id flexcan_of_match[]=
 =3D {
>  	{ .compatible =3D "fsl,ls1021ar2-flexcan", .data =3D &fsl_ls1021a_r2_de=
vtype_data, },
>  	{ .compatible =3D "fsl,lx2160ar1-flexcan", .data =3D &fsl_lx2160a_r1_de=
vtype_data, },
>  	{ .compatible =3D "nxp,s32g2-flexcan", .data =3D &nxp_s32g2_devtype_dat=
a, },
> +	{ .compatible =3D "amlogic,a9-flexcan", .data =3D &amlogic_a9_devtype_d=
ata, },

try to keep the list sorted, add at the beginning.

>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, flexcan_of_match);
> @@ -2090,8 +2148,9 @@ static int flexcan_probe(struct platform_device *pd=
ev)
>  	struct flexcan_priv *priv;
>  	struct regulator *reg_xceiver;
>  	struct phy *transceiver;
> -	struct clk *clk_ipg =3D NULL, *clk_per =3D NULL;
> +	struct clk *clk_ipg =3D NULL, *clk_per =3D NULL, *clk_core =3D NULL;
>  	struct flexcan_regs __iomem *regs;
> +	struct flexcan_top_regs __iomem *top_regs;
>  	struct flexcan_platform_data *pdata;
>  	int err, irq;
>  	u8 clk_src =3D 1;
> @@ -2106,7 +2165,9 @@ static int flexcan_probe(struct platform_device *pd=
ev)
>  		return PTR_ERR(reg_xceiver);
>
>  	transceiver =3D devm_phy_optional_get(&pdev->dev, NULL);
> -	if (IS_ERR(transceiver))
> +	if (PTR_ERR(transceiver) =3D=3D -ENODEV)
> +		transceiver =3D NULL;
> +	else if (IS_ERR(transceiver))

Don't do this.

>  		return dev_err_probe(&pdev->dev, PTR_ERR(transceiver),
>  				     "failed to get phy\n");
>
> @@ -2124,6 +2185,10 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  	}
>
>  	if (!clock_freq) {
> +		clk_core =3D devm_clk_get(&pdev->dev, "core");
> +		if (IS_ERR(clk_core))
> +			clk_core =3D NULL;
> +

use devm_clk_get_optional()

>  		clk_ipg =3D devm_clk_get(&pdev->dev, "ipg");
>  		if (IS_ERR(clk_ipg)) {
>  			dev_err(&pdev->dev, "no ipg clock defined\n");
> @@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  	regs =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(regs))
>  		return PTR_ERR(regs);
> +	top_regs =3D devm_platform_ioremap_resource(pdev, 1);

Add a quirk to indicate that you need the top registers. Use
devm_platform_ioremap_resource_byname(), adjust the bindings dts, too.

Is there a more descriptive name than top available from the data sheet?


> +	if (IS_ERR(top_regs)) {
> +		if (PTR_ERR(top_regs) !=3D -EINVAL)
> +			return PTR_ERR(top_regs);
> +		top_regs =3D NULL;

use dev_err_probe()

> +	}
>
>  	devtype_data =3D device_get_match_data(&pdev->dev);
>  	if (!devtype_data)
> @@ -2212,8 +2283,10 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  		CAN_CTRLMODE_LISTENONLY	| CAN_CTRLMODE_3_SAMPLES |
>  		CAN_CTRLMODE_BERR_REPORTING;
>  	priv->regs =3D regs;
> +	priv->top_regs =3D top_regs;
>  	priv->clk_ipg =3D clk_ipg;
>  	priv->clk_per =3D clk_per;
> +	priv->clk_core =3D clk_core;
>  	priv->clk_src =3D clk_src;
>  	priv->reg_xceiver =3D reg_xceiver;
>  	priv->transceiver =3D transceiver;
> diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/=
flexcan.h
> index 16692a2502eb..d49661143c8e 100644
> --- a/drivers/net/can/flexcan/flexcan.h
> +++ b/drivers/net/can/flexcan/flexcan.h
> @@ -91,6 +91,7 @@ struct flexcan_priv {
>  	struct device *dev;
>
>  	struct flexcan_regs __iomem *regs;
> +	struct flexcan_top_regs __iomem *top_regs;
>  	struct flexcan_mb __iomem *tx_mb;
>  	struct flexcan_mb __iomem *tx_mb_reserved;
>  	u8 tx_mb_idx;
> @@ -105,6 +106,7 @@ struct flexcan_priv {
>
>  	struct clk *clk_ipg;
>  	struct clk *clk_per;
> +	struct clk *clk_core;
>  	struct flexcan_devtype_data devtype_data;
>  	struct regulator *reg_xceiver;
>  	struct phy *transceiver;
> --
> 2.47.1
>
>

regards,
Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--dzquguix6uluqlyu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxhiJQAKCRDMOmT6rpmt
0oEWAPwOXQAzquj/IRQoQ/iDsxx0K7Rbj0Ni9lDPJVepoYlpKQEAqWIqMfX8HiMk
eMM3HYX7pklBN1zYfvduV+u7/6V3tAQ=
=uR36
-----END PGP SIGNATURE-----

--dzquguix6uluqlyu--
