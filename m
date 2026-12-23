Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045570;
	b=BqlYeTGJCS67BbIRI4dQxbp6tDXk79AsdaefSmyFxg8SvofQHeX68ekrU7n3Mp1ea02k
	 NCBB2ZIGLc9sBN/sKKDcqvNuvu7omyN7iAu9cY0IdC4ywX8iR6Wyp4u73b7HTZDF5sOFA
	 z+I1hcUkaYZ/iJFhXMdoc0Vkx++rtohK1XAeqOD5f0EEWgsfAzaJMyTsMMqOw1OPwlnOP
	 oe83ZRkz1rZouMqUN+UjGTyvYXaGc9rD8gm7cSAKxJohLCy92LFPweMXIgJFwlJFoDqa4
	 rndv0e+C4rXEaFY35yP5m5HXb8tW1iqI5jrpvAPDhQKAbDrRVRqPj/qETZ6Yn+tadhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045570;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gQGKXdk0N8HQq+K1tgoTuBWysmUbR+uhVYIrqWi/df0=;
	b=uavzJRCYCc6JfHRO+oKiaa8+6hZaxtJOjcA2IVJJqpuoUfWjp1nE1XdRjk3p7DQzuCrJ
	 oQulvsL5lqlSPQ8ktL6MNE1aCsQb7Sou+g5NWQPjRJp7cZX1DhG0ZjRbCG4o8eMMrme64
	 4GBDoSmvTQl3rAb2Ik7koSHLFPNWS368mIlsIV2NsoyIxobtAj5JcMqhRuH4GUpbp6OZl
	 bCtTy15F0xUjlVuD9htsHhIUfvWW8q4a1J9sVGJE+Jdvr2m8/NUHu6FiOE98qH3l9XT5Z
	 T2FyiHaPntBxrULAvv5UKc3DL7Z4zmQMdDHUjAfWI3/DTceoZD/KGS/l33NvkykvIWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ezf7voQo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A09606A31A;
	Wed, 23 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ezf7voQo
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 24EB42003A3;
	Wed, 23 Dec 2026 18:06:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gQGKXdk0N8HQq+K1tgoTuBWysmUbR+uhVYIrqWi/df0=;
	b=Ezf7voQoIrGWAnX2ulbYNjUVJQadH4G/4wu6BApo7l990eB8WMl5+cNWQW1GFGveumBLV/
	dCS1t6cV+SnMl+aUn2XJis43gL4lsogtCQU9GbDZTtyiKzlNg6hIhC5mVf5h7CWwShMKjx
	cofzZyJg+QwamFDtKejunQgeURSibJ9ewNuKJeGb7mmGTRlxcKeGGKaqUndRxU3TSvgIwe
	PnVlSy5+YX+CQsUvIH5oWm/h1G+f+gnEaFWlZ+mByz5evH++6oHz6ohlslIrjeoOXMY+oE
	iR8bXN2BOMz7QZAC8f2OF8te5X7vgSoImd0iXP5KxmBOg+/gwuLHuud+Lo7fwQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798045560; a=rsa-sha256;
	cv=none;
	b=OCUWqYvUCaSdEBd2v8s+VWIlS9/gbvFpUy1zIQhUCrZj0O7wNuYTjOf/B4KV8CtYzGi1po
	Gu9xz6rotT/CxjtKLpIAQ27imjwSCHkIQI7dux/aoK0DqcrZ2GfcXPFsmBgfCtvRvra6Md
	v/qeV7lMxl0SmNOkmn7GuVzzPNoNhqAxNPDx/gAgNw6iKVfOMlap71yQ/peJHTWqtymzoc
	OnZXpShmHAzO2i6x3QaIxCnWpb77g58/qrVmXG1g+4BwsNdsuWeEQA0RpXxwAFQUVi0p95
	WQ4CHbrgb/WOVrSVqiHHlc9EMy6tPcJPrAKLplqPI7h+3osLjxhiDBwI5TjyAw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gQGKXdk0N8HQq+K1tgoTuBWysmUbR+uhVYIrqWi/df0=;
	b=Pqyw9rNT3jNB09lIJ+2l8gOKswyR7TcMpJjj2emiI9dI7+RyUVQopxJb4uuzR5QJT+vTq4
	9xEYGKQb2nt/7uJ3qKWYreuBGsM3dfUYP7tbzks9aNEch8D/gg/3I26S/t8/jobJPezkRk
	/sxuyRvvC4z7Aq+Y/I69GXJb/5tRmakcL8vnmrn2Q33y2OsAsrno9o8g6XQxAw9RTed18w
	R2GTXzq7qWL7lWXYI/s6C2ZcQtwyux71TLzHeOExJtopEEqojV7PyWVVR1t59cpyJZ1Jcf
	DOoaNj+4z9wsdV8F6z9bh2GPU6Ng9YwyBuwr6xgXdZLiozyvCcannFEeU3Pl9Q==
Date: Wed, 23 Dec 2026 18:05:59 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: hal.feng@starfivetech.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, mailhol.vincent@wanadoo.fr, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, p.zabel@pengutronix.de, 
	palmer@dabbelt.com, paul.walmsley@sifive.com, aou@eecs.berkeley.edu, 
	emil.renner.berthing@canonical.com, william.qiu@starfivetech.com, devicetree@vger.kernel.org, 
	linux-can@vger.kernel.org, netdev@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Message-ID: <20261223-admirable-sloth-of-courage-bff103-mkl@pengutronix.de>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
 <20261223153550.192528-1-liuchangjie1228@gmail.com>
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
	protocol="application/pgp-signature"; boundary="x6vba3ih2x73dqcy"
Content-Disposition: inline
In-Reply-To: <20261223153550.192528-1-liuchangjie1228@gmail.com>


--x6vba3ih2x73dqcy
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
MIME-Version: 1.0

On 23.12.2026 23:35:50, Liu Changjie wrote:
> Hi Hal,
>
> On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> > Note that the CAN FD license for JH7110 has expired, so JH7110 only
> > supports CAN CC now.
>
> Which license expired, and when? Does that affect the use of CAN FD on
> JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
> upstream driver?

IANAL, but if CAN-FD is working, I don't see any problem enabling it in
the driver.

> The JH7110 datasheet revision history [1] mentions partial CAN FD
> support. Are there any hardware limitations or errata affecting CAN FD
> or bit rate switching (BRS)?
>
> I tested a modified version of the v2 driver on a VisionFive 2 using a
> test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
> channels of a ZLG USBCANFD-200U.

The CAN clock is usually a multiple of 40 MHz, so that you get best
results in CAN-FD data bitiming.

> Both controllers sent and received CAN FD frames at a nominal bit rate
> of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
> BRS on and off, the receiver reported the correct flag in both
> directions. I didn't measure bit widths on the wire.
>
> All 200,000 frames matched across five concurrent tests, including one
> with both data bit rates set to 4 Mbit/s.
>
> Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
> Writing TSNEXT and TSONE separately fixed the stall in my driver.
>
> Are you or William working on v3? If so, I can test it. If not, may I
> pick up the series, address the review comments and post v3 to
> linux-can? I'd retain William's authorship and limit JH7110 support to
> Classical CAN until these questions are resolved.

There was no progress since 2 years, so IMHO feel free to rebase against
net-next/main and post a v3. This way you'll get LLM based review
feedback before you put a lot of work into the driver.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--x6vba3ih2x73dqcy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayv/dQAKCRDMOmT6rpmt
0nttAP9qU6FvZqzhPZeVTAWADp6aA48EUrZIF13wFr7jF5D+7QD/dHCOct41fHzD
LJSNLSrZLjDqcTzxDbB+WpXw8BLImg8=
=vkh1
-----END PGP SIGNATURE-----

--x6vba3ih2x73dqcy--
