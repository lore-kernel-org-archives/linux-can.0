Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966916;
	b=E6KVDGqijRvY9J4BHaGDt4HXV7eFPfMrBIu7ObSelmtY9KU1svVPWBUa4kOXPolyrfMR
	 hMqGfB3t+Oc4t1TyoCyahaO6t4gW2s5ZqlaqByRbjg2s0iJbiFR8uDaw79RF1b7y4jvFR
	 GHdN6a1+RZkUQk3JxEBfWGDfzZjyo4h1EioqLZxKbXvfQhpfI5//1ZUMyWgdtSoQeP4D/
	 Dej1onvFtzG3ZH7J6iKV6ZStoT0tjqNvsH+e8KQ97/mdWjBpej/fVuWH1bOBqUsaFvNhJ
	 X970Q7SQ+OS9/XA47P+CcjeeLvq8yLjYzTh5p69ZzR72Qq4bjEK7MVHrNgYkCsG0o5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966916;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MKBbEhGcVL8LkAXEpCR3zTnanF2sn642D8jhkcIuN78=;
	b=NtOUwF5kUzqoo0OQLE5JdBfih+Q3M8qz0u9kMOo27iVWnA1hdVOya2mGLgX2k41XOZqA
	 AwjoG/FawWAAevl3aGF12BXFtmgEJ49Yraq2XrOCpyGk7k+9lIrgSOCPiZaUv3J1sU4ZS
	 AwdXovQOXY4OFbI3/eRT/QUqjlPkkis1S88bY2KttKkTkCksu/KVzOae0Z6C0wy2SbBn1
	 vcuW51baoJDmwcyvmPMnpsOqx4x7kAZ3wPbgzVtYWs86q/QhPjPVbRPwuBdFkhBVkdSPk
	 7x1Ge7Ffw8J3nquODEvDU1bRYJ8XiylIQqhjwIeXteFAHHeI+MenRqK43thmwX0iC5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="IwlK2/gz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28255606A323;
	Sun, 29 Nov 2026 15:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28255606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IwlK2/gz
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 415BE2007BB;
	Sun, 29 Nov 2026 16:41:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MKBbEhGcVL8LkAXEpCR3zTnanF2sn642D8jhkcIuN78=;
	b=IwlK2/gz+w3qCKNU75v4NdpVEprkXUB3tzXJr0x/bQtHYoVGkFxSmOR/YpuOGzFsDjsWnr
	A5/zd8DWd+ldMO7GbbEmehWqu/ASbHnZ6dgXhnOR9dECK3CBdblyoJWmg1AFi758hq5zfk
	IbuARR6irHaXZqOxE1dhs5z5wBLnAX4xO0khePOTOdykA0GO6ihrYkkGBpAVaWmmstY2Kh
	PwXFRFsWYrnr+xYpTZXVF1HMxkInTEhMpjqXCYBO5epkDWJmQs7yeaRv3a98UPQogRzW5Z
	FMXdb3T4M4ghnnowi1ecd5BiZj8CYUQw1y3MP0q79KvPXnX/0A0ADlqvjUmA4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MKBbEhGcVL8LkAXEpCR3zTnanF2sn642D8jhkcIuN78=;
	b=YkG/68hL+1zu4K6htmzw2YuF8Yq6DsJEgLxmUxl4Qq6aqsMSdDpKJW7dmyELwvoXJsaEnJ
	TZZ0FLmLmdUGBwUmSvh4v8wmD0BGibAUtaGe7/EXHvX9PWMh5FVLmEGXkylSTR2xVRuv/H
	KAZvrlrtSbjnw+QHz18ppeKzdmGlosEF+W2xhkQSy3DgZv9hqPMQkXcnFs7Fd6zXk23cmr
	ofJnA3GByD087CYUjAZmL0rLo3SoOja0ZfYGLZ3JfC6snnPT1sAFmtY6Keom84bk6EAb8u
	4fi//a62WGxOwoW7OpoH0ovDkCKC46qAWw+1D0FIlME6DXbd0Vv90K8RCRccZQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1795966913; a=rsa-sha256;
	cv=none;
	b=L1MMUH5LIlJ13DpQVvQ5CY/c52K4cPVM+wnkl+46TflrXbJj+bTuZC0LaJEEj1UQQ5aarj
	E7DI/nWgFMUAV1J/tqIGie+n+zABODCoKl1clt4YCOTA341ehhZMwtbDX9zDNpYrk7QqOk
	tOWtaehleUQyKwbBsIHofSNq7tHc6+nihHyTbkLDocqU8maU25qivS3wyzKn9Kegp2uYzb
	SBXyBRpmS1edBW80fjBawoVluBsoJcyGMVwRR/NvX+2hWrrOlElN3dcroq43nYajBRUNRn
	pQnDn/iPCFAuDWJcutWntuMJ5oFjzyZTsIqxpgzU9Fkx4FcAt4KQS76RNBYN5w==
Date: Sun, 29 Nov 2026 16:41:53 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH can-next v1 3/3] can: flexcan: add support for SpacemiT
 K1 CAN0
Message-ID: <20261129-righteous-faithful-dodo-3b33c8-mkl@pengutronix.de>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB997156A567322673077A739563AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="vk427mnqeb3ocdkf"
Content-Disposition: inline
In-Reply-To: <CH5PR19MB997156A567322673077A739563AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>


--vk427mnqeb3ocdkf
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 3/3] can: flexcan: add support for SpacemiT
 K1 CAN0
MIME-Version: 1.0

On 29.11.2026 21:20:28, Liu Changjie wrote:
> On K1, the RST bit in APBC_CAN_CLK_RST holds both the register interface
> and the CAN protocol engine in reset at power-on. Enabling the two clocks
> leaves both domains in reset when register_flexcandev() first accesses the
> controller.
>
> Deassert the K1 reset in flexcan_probe() and keep both domains out of res=
et
> for as long as the driver owns the controller.
>
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  drivers/net/can/flexcan/flexcan-core.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index a05928d5e..8753d5590 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -31,6 +31,7 @@
>  #include <linux/property.h>
>  #include <linux/regmap.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/reset.h>
>
>  #include "flexcan.h"
>
> @@ -399,6 +400,14 @@ static const struct flexcan_devtype_data nxp_s32g2_d=
evtype_data =3D {
>  		FLEXCAN_QUIRK_SECONDARY_MB_IRQ,
>  };
>
> +static const struct flexcan_devtype_data spacemit_k1_devtype_data =3D {
> +	.quirks =3D FLEXCAN_QUIRK_DISABLE_RXFG | FLEXCAN_QUIRK_ENABLE_EACEN_RRS=
 |
> +		FLEXCAN_QUIRK_DISABLE_MECR | FLEXCAN_QUIRK_BROKEN_PERR_STATE |
> +		FLEXCAN_QUIRK_USE_RX_MAILBOX | FLEXCAN_QUIRK_SUPPORT_FD |
> +		FLEXCAN_QUIRK_SUPPORT_ECC | FLEXCAN_QUIRK_ECC_WRITE32 |
> +		FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX | FLEXCAN_QUIRK_SUPPORT_RX_MAILBOX_RT=
R,
> +};
> +
>  static const struct can_bittiming_const flexcan_bittiming_const =3D {
>  	.name =3D DRV_NAME,
>  	.tseg1_min =3D 4,
> @@ -2084,6 +2093,7 @@ static const struct of_device_id flexcan_of_match[]=
 =3D {
>  	{ .compatible =3D "fsl,ls1021ar2-flexcan", .data =3D &fsl_ls1021a_r2_de=
vtype_data, },
>  	{ .compatible =3D "fsl,lx2160ar1-flexcan", .data =3D &fsl_lx2160a_r1_de=
vtype_data, },
>  	{ .compatible =3D "nxp,s32g2-flexcan", .data =3D &nxp_s32g2_devtype_dat=
a, },
> +	{ .compatible =3D "spacemit,k1-flexcan", .data =3D &spacemit_k1_devtype=
_data, },
>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, flexcan_of_match);
> @@ -2162,6 +2172,14 @@ static int flexcan_probe(struct platform_device *p=
dev)
>  		return PTR_ERR(regs);
>
>  	devtype_data =3D device_get_match_data(&pdev->dev);
> +	if (devtype_data =3D=3D &spacemit_k1_devtype_data) {
> +		struct reset_control *rst;
> +
> +		rst =3D devm_reset_control_get_exclusive_deasserted(&pdev->dev, NULL);

If you use the _optional variant, you can get rid of the devtype_data
check.

> +		if (IS_ERR(rst))
> +			return dev_err_probe(&pdev->dev, PTR_ERR(rst),
> +					     "failed to deassert reset\n");
> +	}
>
>  	if ((devtype_data->quirks & FLEXCAN_QUIRK_SUPPORT_FD) &&
>  	    !((devtype_data->quirks &
>

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--vk427mnqeb3ocdkf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCawxHvgAKCRDMOmT6rpmt
0oX9AP9H+Yk4cwHDWeTy3h94SuTnqXIvFqvmAF5XiBepch0vDAD/cJcu9lm2K2cx
b2TbsonZ+40w1dP7n5c599lTd90+dwk=
=ikhw
-----END PGP SIGNATURE-----

--vk427mnqeb3ocdkf--
