Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797616405;
	b=r9MFwkqUivQ1CQzdzMI5oQyHADgRVbeWaxnH8rvh4iuQHA9p43Sm5Q7JT//jn/yfG0sj
	 8/3jIR65gwESCgz+Qp1+vnFUlJN7y9RXlJfetignU8/9iYNoVxuosvTOM9a9/HHHnRP3s
	 WBXfALKLQG5xiMu7LVApJjIGdp0ckv6jnjvSMXazv30MgZczkyGheFFpiwFUT3LeuwjRe
	 SqHLkIy9LZWBs77wmpR8HgVXsT0P92kdeMmwuRuxTxCeOHaX+rYWfUHAbp+ekrIL1dMdI
	 4JQ5iC5qExnJ1bMX3tQW5mskGzFaDu8XCvkurgCJXoSaNRSV5ri0MRSBmwZqLxlE/OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616405;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6OYwowDEA6IFsvxI1SM0RizwhkGT+7g8OEwgMoNbAD8=;
	b=u8doSNIdJOZNrHF4CEi0UvSo4oLcTbfsqU7fpq1Wwq+TC5Jm9ttSvXZlks9o+KM9NK7+
	 04R4EbL9py8g6w5LSytoDrlLUynFUaKBklLHmw6tP5k92htrBZaH3fXr+5kYEn6Ag7Bo2
	 OmANafhHRtWDYWrXfybWWwxBV5QQZUIuz0Y6O6GoVYFMF92mz6io18mW4Iy9jyULHHmlv
	 381spD514FepZ/SCmptoF0v50VHoMUNRVGaVkfGc/Bc1CO9uw5tUFmeOBVsGgL8L+m9xg
	 NLgweT1alapXXsEH5Hr2vJnPfrqKD4xHj71JfyWCi0vBQTB1ru6Ub27jV/J03aOJc5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZqHBrKrV;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8CD606A33C;
	Fri, 18 Dec 2026 17:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8CD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZqHBrKrV
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 330BF205BC5;
	Fri, 18 Dec 2026 18:53:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797616397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6OYwowDEA6IFsvxI1SM0RizwhkGT+7g8OEwgMoNbAD8=;
	b=ZqHBrKrVsK6aTYi1iqG5eY6QtUFcXoEnwdP6bzphkGEPgsmSJjpOaXqqehLSXLjn7vgKrd
	poIqwYeuVAkHnGKokCbXw+GHdocVBDg8qDoq5Z8VccokLUTh1M5XW8HYCcYvN63iQ+rcjR
	JYIRU/GbBMgpsbyiUmUk1ce5t6z5LExw2y0iK8llloiZJ1G033KfbeU9mc+hxEz++rR3ww
	rHEi7N72qxXa3Ldh2F0w/UWuoLYVIvCJtrtu7i7e2rXm864c22X/GSTyC14XNxQoUsfTop
	4h9Kv0KdN+3JOjyW7OTcwc9vZmcV5EZ4rupNJEke/h49LzxBRCS7XS/z7TwJzA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797616397; a=rsa-sha256;
	cv=none;
	b=UFZFK2bpzHbGn7J3T16Qqph38bjJO8XU00bADkbA1nY3DVRA4W88aRI+qve/BnOiGNt/2a
	6da8uec9REou1PS/4NAqVy2fw7ZsUGMhiHX56ab6zVf1LTPW2AesLZbctoFaxbdlTx9VdB
	13Gny9g/MI4/VNvVRk09Uv8FAiJt2ijAWJqqtTgH5o9C3cLFYsa0/FBpP3Z+MFwDUQCXxL
	Utrv1SGC04SyjYqkP9PeT3wK0OHrX8h9t0sznrztpiaYeY5dFo4VXpIirDEmVeOcZdjyHf
	7xR2NeR0llJ5CJMljNbVxOTiaOkGXfyw9e2vw1lLveIBg6koXjw/htyguLQjDg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797616397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6OYwowDEA6IFsvxI1SM0RizwhkGT+7g8OEwgMoNbAD8=;
	b=d9ddE6jlI34QASMROOxlAtrgoKKcPPTDfnIrXVEimKWsR0HXprbjnTjZSzr3JisOaSL0CD
	TgcI9/7fMNZjrEZ4A8jhzyS9xSLDqMZ7w4iUM/pQi0raKM4Uzf3O1Gw4B89LKPhfyQuI7D
	QIsDfzOUXOQyuvnWdqp4cjT2cPOzDdw4RsJIk4dbOyRRdcgkBb2qza+MNJ8U/h3Zro2lxM
	1oNpNMb1D6Tvjz/FiYkXFWrFv9rBDzviDri08Eq+j9tmdDg2qP4aC2p2qfnfY/d//iIuBQ
	xNAkw39uBc8SeiRZJfS3dnBMRAMdHvqiezNpGXF75rjrK4eJdNqk6+ROGYBQdw==
Date: Fri, 18 Dec 2026 18:53:16 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Peng Shun <pengshun2007@gmail.com>
Subject: Re: [PATCH 0/2] Add CAN support for SpacemiT K3
Message-ID: <20261218-admirable-loutish-coucal-7df181-mkl@pengutronix.de>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3upvby7mboh7o5u4"
Content-Disposition: inline
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>


--3upvby7mboh7o5u4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 0/2] Add CAN support for SpacemiT K3
MIME-Version: 1.0

On 19.12.2026 01:38:46, Peng Shun via B4 Relay wrote:
> Add the five FlexCAN controllers in the application processor domain
> of the SpacemiT K3. The separate RCPU controllers are out of scope.
>
> The binding builds on Liu Changjie's K1 series [1] in Marc's
> flexcan-spacemit branch (3e4f6134a287). The DTS change is against
> SpacemiT for-next (88a521f887ab). Please take the binding through
> the CAN tree and the DTS through the SpacemiT tree once the binding
> dependency is in place.
>
> I booted a K3 BS01DCMA with a 7.4-rc1 based kernel combining the
> SpacemiT tree, the FlexCAN driver and binding from [1], and these
> changes. I enabled all five controllers in a test copy of the RV2768
> DTB and ran internal loopback on each in turn. With SocketCAN local
> echo disabled, each port passed 100 Classical CAN frames, 100 CAN FD
> frames without BRS and 100 with BRS (500 kbit/s nominal, 2 Mbit/s
> data). No RX/TX errors or drops were reported. I had no external bus.
>
> The K3 interrupt table [2] lists INT0 and INT1 per port. The vendor
> DTS uses INT0, and all five INT0 lines delivered interrupts in the
> test. I couldn't find the event mapping for INT1. Does anyone have
> documentation on that line?

> Checks: dt_binding_check for fsl,flexcan.yaml and riscv dtbs_check.
>
> I used OpenAI Codex to compare the BSP with the K1 series, draft the
> binding, DTS and commit messages, and build and run the tests over
> SSH and serial.

Please document SpacemiT K3 hardware features like in:

| https://lore.kernel.org/all/CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5P=
R19MB997156.namprd19.prod.outlook.com/

Hopefully you figure out what INT1 means, so that you can add it to the
table as well.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--3upvby7mboh7o5u4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayVzCgAKCRDMOmT6rpmt
0hiGAP9wc6fSJWahhj6Nda6ckaaPjkdu/Y2ruw/mO061A6IhSgEA27yEtVst9wBJ
3r2knbwbuAicgwjv2xytLfV1JUcUAws=
=+c/2
-----END PGP SIGNATURE-----

--3upvby7mboh7o5u4--
