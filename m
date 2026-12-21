Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861587;
	b=NwxMISEufKWTsQ5YS/ozSp0LD+luUZ5Yya+Gdy2xd6ngOadoQIDT5DxQdRJ6RJFXzy6d
	 YRWlh93ClgL0S+IecYu3Ir75dfPyh+ByYw9l2ZanN5dXQrZtuSKo1KCFROBJe3KAuFT3W
	 5l16Om4mPf2ipPuimjsRd1fusCxz6Dg3E+/UL+52x7NWIxd0cwAdl/Is44m7zt1qAD6FO
	 8Z/w077F7lO5Bub1y0V87lG1wD6A32l/xp19ZMmLa+o/cjlni5R03FV3j1PhNhlEBzeGz
	 Q2qsxDQladBBFWvfUXvrb7ZYf0UWchHmKqLPx4FbPngF/zJrMTQ96BC2JAT+R4knPHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861587;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XhDK4K+P/dOFrIBbw87ipw8UiDD/s5EA5WPsplfIihs=;
	b=SVCrqs6FkcktLKwpXZyXHrJOrGiV1Je12Pl2BRZRgYsnKgC7FnJU71sOm79PDR4ZDpVs
	 L+4Sk/SEKdX74aN1wiT1Q85YJVo8dnvOBWlHhn0L749xlLYzvIeQoc6esOGTCzryY3Ihr
	 gUkQKcW2msEaV+Z+IgWZ6ZXUkZ6uDU6eV1o+YujpSqUw2h1T8fArLXukqrKbwV2KWUW3x
	 3olZ1R+HHj02cwQnmkLe8nzNh1WrDXjhjuKWDgd+h47YXIpROEYe+M/SH54W5kkmnjsXd
	 Mpy9RhpprPcgTLV0ts/vByTgMP98qv4u47jrObXcl9/6ixASZy2acdqvZtOSh3DAUng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="gPAvwYq/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42A7606A333;
	Mon, 21 Dec 2026 13:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gPAvwYq/
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A724201A3F;
	Mon, 21 Dec 2026 14:59:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XhDK4K+P/dOFrIBbw87ipw8UiDD/s5EA5WPsplfIihs=;
	b=gPAvwYq/Q6sz/0VibOCC+hjCXCda0TUVTcdDjin+5jJ+KCQ/500dcGiICdOWJSQlpo/drT
	gPZW5l85oKLPjcemRWZ/NfdqdUTK+nEoTqBh3pP/dK/r9mW7eTXePXKkzeVEGupwO+DcEq
	q1bAW/vsgd7OcLWrxRYroZgdakoHnAdCgt2bzdDwNdAtkLDRGJxFpbQ66dWO9thTaFU9nu
	NJUOG2oIBRiRbVan2L83RsRkqRxc3qZ+nM2LYMKPp5NcZnnBN0uxk6IJwsCb8TYd0Bl8/h
	yAWBXw0YICljW7xMf6tqHetNeHWe0iG8l053QrteIXFLe3iBfHpK4eKj5xlZag==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861584; a=rsa-sha256;
	cv=none;
	b=cCtMdrhAoGCIh1VkQfMkfGMzITOU8sterwktIVhkTSMsZ8T5JIqagOpBXt4RWZxGBZ7MKS
	6Xupuj2iGPG4HHMWzy7J8YowaZbOYP/SAFP+ytLkZUTDmCeD+FoRt/iolbVsVOX2sTfQ4n
	bD+TgCNMk47ALBvA4azFIYrJsLaC64xEeSKYQvjqzqiJIUjMMnXKfgrCNt863p0wUoSDB7
	Rum6oKD1F/ZASBl9SFWrGb+gOpv5+lUe9TzZ18stleN4/vB614pOJoayqwixmrDe/NTIW8
	7mu9g+93U/YskrcAf/RSyz49/GtzFAQHehbhMX7zryraI1ah3CQJ9JlPsXJfmg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XhDK4K+P/dOFrIBbw87ipw8UiDD/s5EA5WPsplfIihs=;
	b=AZhpeGBtp11cJpEeaG6o0i4fN0oscPIFXQhldTR24WeoKf9O+5nbfV7Rwir8Qw7H9YmAMF
	C2kX0NtKauJ7Jhgak8GunXInRHVnmIdqFi0RPGuYgpkhIv73qSmGwNz3nj9cmxEWv0VpNw
	W6GfwIrqnlzOvn712phBhmfCLFhbcXftq3pevjk9BSNLR5snfRAJNYdVf2vTTwFwKv4vSL
	NFiBjiL6YqS0s9CO4U36Qg47njfuWEuYtjxzG4clAdtyCPhDExsmpJkd6xlPw73xwf8ugz
	YY7FcclYagt7ZQGSo403tlmJRxxfAp0GphO0+6j/g+Btt9sUXPpmStJRAlhLXg==
Date: Mon, 21 Dec 2026 14:59:43 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: shun peng <pengshun2007@gmail.com>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, 
	Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
Message-ID: <20261221-fantastic-discreet-alligator-58728a-mkl@pengutronix.de>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
 <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="qempoajzorn6syyj"
Content-Disposition: inline
In-Reply-To: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>


--qempoajzorn6syyj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
MIME-Version: 1.0

On 21.12.2026 21:09:34, shun peng wrote:
> Hi Marc,
>
> > When the CAN controller is not in loopback mode and connected to a bus,
> > you should get first an error warning and then a error passive IRQ. What
> > show the error counters when you start sending CAN frames?
>
> Both error counters stayed at zero, and INT1 never triggered in my
> previous test. However, I noticed that I hadn't configured pinctrl
> to mux the CAN pins to the controller, so I muxed GPIO45 to
> CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

:)

> Without an external CAN bus, I was able to trigger bit errors.
> The TX error counter increased and INT1 fired.

Nice!

> > Maybe the busoff and error interrupts are wired to INT1.
>
> You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
> Each triggered INT1, while INT0 remained quiet.
>
> I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
> I saw the TEC reach 96 and then 128, followed by bus-off. The
> driver correctly reported all three state transitions. I also
> reproduced them at 500 kbit/s.
>
> I'm planning to add support for this two-IRQ layout in v3. Would
> a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
> or would you prefer a different approach?

Can you re-base your patch to [1], which applied to current
net-next/main. I think the K3 needs FLEXCAN_QUIRK_IRQ_BERR. However the
series [1] still needs 1 or 2 tweaks.

[1] https://lore.kernel.org/all/20261221-flexcan-s32-v8-0-8c9c843df9ea@peng=
utronix.de/

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--qempoajzorn6syyj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykwzQAKCRDMOmT6rpmt
0lDAAP4kS8Kf+eWnkcD47CuaxcMLdUUgpmohx0S53k9fWZ0DjgEArl4FGNNFT20r
L1anuXCnBRu5cqiZVhFnJf6AmxdrAgY=
=A4nq
-----END PGP SIGNATURE-----

--qempoajzorn6syyj--
