Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462034;
	b=DTSfVmvDraTAmuA5hRHetYXLDneqdeJepW8OadQNznzrVSpV+WdsMOiRLbgjmMwiYdq4
	 gwjOa7SnjMDsi1ChGmE1+srQq+wcuJ0IOvGRcVABeL+Vxb5Ufhl0sYiEpSAjF9oV3JySn
	 V2BuaE0JE+pf2cLr+/WW2tc3gCi4BkfNrHmB58kRELRIxrcwHhrWkbp385hRRAyEFae4M
	 OQBjKH/5zy05fbACAh4xnUQtLrdejq5T3phPDhADiH9cNdZgFGNnRjirUMmnv15D8xkj5
	 BmtIpNUMDcCclq/nc7QtVlh6h0ydcD6Uoh7yBthnEomxdeDka8oDTC5UMP1+I8vm8Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462034;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dLj6AtkA6nkqmjNsTqRqzNNYGuWt7dryTZ4fh1Fw1AY=;
	b=VtxiKzpFQnfxdFvFdI5Q2T46ZKecT1m4bVJOXhxSSRUs7ul07SXn+H7cHNt86UYPwq2m
	 CIYiMsg13LYaivZvgGHqypqcVXzESdOrFVXqEywk8ZSMy8GmGnvFsMpglOqSYW+VUzwpH
	 sUp9OupVSkwbKozoWKoFOeCHjAW4kHbgj00qaLeWujRowG1ivIxQJlA2OBLxsvHfnTlYB
	 QfMwZpb/7eSQ2kyEkgxadpZyHDEmill37gkKXPyJb6GrezamUATM489rL8ZZjEtICJdwZ
	 tEHh8/OZX+VSosH7NH6aAo5mLN0qT8+Io13xQgXL1fCxeB31ejiRk2riRX9v8X/dPNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Kny8goTU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2549A606A324;
	Wed, 16 Dec 2026 23:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2549A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Kny8goTU
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BB83F2019BD;
	Thu, 17 Dec 2026 00:00:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797462026;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dLj6AtkA6nkqmjNsTqRqzNNYGuWt7dryTZ4fh1Fw1AY=;
	b=Kny8goTUfaw/B7mR/HBBNwfAJWObf0VYFsa8itQUs3ug1PSetvCmj63PCF1yZ3YrFgxAjT
	L5gulVdwt/EbHVrVzkzatViNlTEoGDCp3FQBfgjau3J/fzzt380h3dJAHeKb22O9CMvPtG
	aKmTQhzRCR+N4ZLibKklCx8CzrRA0jcs8c1CoL3kgBQE4iPF3aF7JrSQQ/C1e/yRqq47fx
	UNIOcLcipDY8op2/zjVDzJsZxIJ5TwGaBhrBUYK947Tti+kuHLhYcaPk7iDp95dwXzETc4
	7AtnClV/fYpiRnwKjO9FHsrqopUZ4sU+xh0nM1v8TwbNOH5G1iOca1ou3G69Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797462026;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dLj6AtkA6nkqmjNsTqRqzNNYGuWt7dryTZ4fh1Fw1AY=;
	b=fm4Xyss+R5pr7wM2c2pcM5k/gogj2aPSbEGVCY4p5qA/0AigFw9Mz4OKk0jYs7zPM2Lx0c
	FnXfoqhDnEq9LXw8vzzMFmC46lUf43sQTKXhIpES3Ez0qQmmM5+9FSOT1cmE5T3mi1TsOx
	+byJfsVChadw8pSEDshKnRDwfK3bTBk1FSg/Bsq4o1NgalYqcpwdX9SlLoV+n5GK3MobLf
	P/jahD/eDBxaVaN6+rBRiYGAXcjsubZFWrxFwJcvRSh659IKBSE2UxqtCj3Usr1Qc8SL1B
	7OOYpw9vfj280uLu+2W3s2UtcFqJVbOmpYD1RY+DvY4r86vFJowAYfbXUECBzg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797462026; a=rsa-sha256;
	cv=none;
	b=OMsKCqJWKHjVlWNN3rdEReWLlSiLo0N5/hNW2LyzAS5tIBF0EO7DAIpgmqHPlzgviacdu0
	HO9NAfO76tmCmyJaxvRHAlA58oRJW9kC8zPi+BR9Phzv2JCMBm55+rMTvSSvpq/PrBf0mF
	d1vpBYvPffKvgtpF2/GHo4o9nuVCHgKtLCyhFAs1J6C/9H9PLp42GrDB6uuXj+wKyp65eN
	j8wgVb+6N+1U5guK7/o8Z0BcP2Paizs2FDe8cjOagTLYPkB2KFcgSmiFVe2zfPpPQxRElT
	+y7Rc0sarMvkNLbQoyrmzyBsxNk+JGR5PBgeYMUX1qG/0KBvFBuQI4KalNQHbA==
Date: Thu, 17 Dec 2026 00:00:25 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Kendall Willis <k-willis@ti.com>
Cc: Markus Schneider-Pargmann <msp@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chandrasekar Ramakrishnan <rcsekar@samsung.com>, s-kochidanadu@ti.com, a-kaur@ti.com, s-tripathi1@ti.com, 
	vishalm@ti.com, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/2] can: m_can: introduce ti,am62-mcan compatible for
 out-of-band wakeup
Message-ID: <20261216-premium-pragmatic-lizard-ef8194-mkl@pengutronix.de>
References: <20261117-temp-v9-0-1d094ff918c6@ti.com>
 <20261124-maroon-taipan-of-cookies-2d9113-mkl@pengutronix.de>
 <f7cec76c-3bb9-48d1-9860-191d11ee7284@ti.com>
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
	protocol="application/pgp-signature"; boundary="lz3g6wchiugl7swz"
Content-Disposition: inline
In-Reply-To: <f7cec76c-3bb9-48d1-9860-191d11ee7284@ti.com>


--lz3g6wchiugl7swz
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v9 0/2] can: m_can: introduce ti,am62-mcan compatible for
 out-of-band wakeup
MIME-Version: 1.0

On 16.12.2026 16:49:56, Kendall Willis wrote:
> Hi Marc,
> On 11/24/26 06:46, Marc Kleine-Budde wrote:
> > On 17.11.2026 15:22:13, Kendall Willis wrote:
> > > This series introduces the "ti,am62-mcan" compatible which adds suppo=
rt
> > > for out-of-band wakeup capability in m_can devices.
> > >
> > > A corresponding DTS series enabling this feature on TI K3 AM62 family
> > > of devices has been submitted separately:
> > > "arm64: dts: ti: use ti,am62-mcan compatible for m_can devices" [1]
> > This series looks good, but it depends on Markus' work. But LLM based
> > review has found some issues ranked medium.
> >
> > | https://sashiko.dev/#/patchset/20261016-v7-3-topic-mcan-suspend-fix-f=
ix-v2-0-7efa2b172cce@baylibre.com
> > | https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261016-v7-3-top=
ic-mcan-suspend-fix-fix-v2-0-7efa2b172cce@baylibre.com
> >
> > Without any comments by the author, Upstream will not take any patches
> > with "medium" open issues.
> >
> > regards,
> > Marc
> >
> If I rebase this series to not depend on Markus' work, would I be able to
> get these patches upstreamed?

Yes - at least Markus' patches will not be the blocker.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--lz3g6wchiugl7swz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayMYBwAKCRDMOmT6rpmt
0tvjAQCXdlJSbPfP/giOf2QSSDuHNL9w889TkXjQ/UFpTqBpIgEA2+jLLremUcWo
Iju7IbxVhplheIuTgdrFob8muIuBAQ8=
=PMJL
-----END PGP SIGNATURE-----

--lz3g6wchiugl7swz--
