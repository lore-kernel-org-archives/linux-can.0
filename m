Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797946908;
	b=pHRIJJKjbwCYtejqp5efoRvC0fs5ORRMyiN3ncFc5dakayyirw3n4f6pJ5fbOB7lI59T
	 nUtr2EDkJmtwrdf+Zi8rzt9AoRvJs8l7iMhH52adRl5QLz0BtuADjBfiH4tVIOQ6Q+VK8
	 Qgf/9hk7H2c6Eftv8TXF3vrZ2g7kErSUImVOl5M6aFAQZwr/RYySqccxHx1ae8Hc66BkV
	 xLaS78utC8ttsyis43Liy0vKEXRrAmVsyieYnoR5BhjBi39/7mdGsqCArdhIGqd6UZKif
	 bnCqpI+nhP95uwc93eq8QCuaL1EaygoxHEYjhLfGWLiTM+9tLZVR+F5vtFNaltJQkFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946908;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NEcxjv7C/zoK6NUsGzGk9BqplggtqYTdD9GO/OTZmns=;
	b=JN5ckmQtD3pYQx73l5y/M8gUHL08yp33zw7SqIn0FymfQVJ0ieXBPF3/UoeG/2y7ez9m
	 bo0WkPYwMgrBvbz55rU5J/IV2M8sJ7TG0pcEaUirqm5Zdc1bqUrkuyOxCzjZvP8WU3xjV
	 pdvZVn8QNkhM6IQbTIrq/hmJBkvXvusSBk0BNM4R568YRxs7iUGH5bttX6v3QFPhHiLTv
	 6KZSaWaj1K8LCOSQffpcvZA32kzgVb2swyq6/lO4lBodYJSq5rTKkq4kmQiAYJW+Ladh2
	 s0OoWkdhf5Yvdc3QSi+vBo1YaRiCrjdu/bCUrd6iY1SY7hrIA8qOXHUN1i6K0lGSEUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=X7GUTQS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E0E606A31A;
	Tue, 22 Dec 2026 13:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=X7GUTQS3
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7F1822001F6;
	Tue, 22 Dec 2026 14:41:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797946904;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NEcxjv7C/zoK6NUsGzGk9BqplggtqYTdD9GO/OTZmns=;
	b=X7GUTQS31XtmuYsQouw3rxhvHrmx7cL7dyuwxVU9WCvMH870aisa1KuiJFWUdrBC/KcimU
	WLhcHpM7qXCAI8lW1OYudqdjYYI1lVA7v/9AABG+RaqyUeKEOURhN61IfPmTSFiAvgp8PN
	lx5/1Ha7bopsLM5fLI6nDVRcawMxbT2zcaCD+2LCnvxsSS7+f1iG5P8AS1HKQY3Zs4VSq4
	CsH+zuX8f3g0SXKJ0DsTPUtwb/2VCSuigla1aUCls6x2APatgGxKXFOiE20GjrquHeLUey
	DIURdKM7fCvKURs045R4xM+ftiMd3lXfQDlYECGgo1ClXWkTf8Iq7QC+Q8BipA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797946904; a=rsa-sha256;
	cv=none;
	b=fvW7jwaisive6Gz7NpKMvRwhfHiecT0Lim/R6lU3AnL6rhKz3bORBhiKk3rY8PwOyyRDtJ
	8HYzVK25ugtFCWKAqkznykfgqHlrbJtbkTvDBCac0RCsoitQyQr0cXsapuO/eROCDQE/LT
	us6hj07jyJDSoTv7U7mr1idKUmJghnJHbapA0PoUsjNykPVZfqqCF/+3CMOBEnI8LeDSwI
	1Paum35pHLg6iY2BlExlyNAtKzETvFZa9C9TGhF2R8tJs+RoAesFw/v5wUaeUhn0S5rqz4
	xp1Vy9gYRYRoBBjAjpXkCVrIfD24Vbj8BsDvXMHk2uwnlu2bY9B0rkzGcFAJ0Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797946904;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NEcxjv7C/zoK6NUsGzGk9BqplggtqYTdD9GO/OTZmns=;
	b=YdOIveAQTKiPuskpDEaTUVggx+xPwQszNu38ctdOSwfI37rsurBQ6WW7I/CWp5yXE3F7ZF
	4e6lTuWA/EZ5gsVR0u4uHhIHFMwbzSZbPMqCOkqqJbv3pgIZwoH/bgkyKjqqOBUtrjuVxs
	7xIZ+W/+effuC2AQpUiXWwfyYmO03WytS220+t0Tbno9m+J/ByI3i+czgLQW5B52eKfCz4
	7XVcfWbS8DUbun6Rgd7sKivj3qRxLU0YPTV0R/3D6L6H264Qh6cp1kcgHDw3i2uus9hfUE
	Z7/bn9esD/Y3k8suHvzr43OPkaGNMAMMaAZXoZXMl6/MWiUI+U40KLpHJzkiaA==
Date: Tue, 22 Dec 2026 14:41:44 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, 
	Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, kernel@pengutronix.de, 
	linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
	Enric Balletbo i Serra <eballetb@redhat.com>
Subject: Re: [PATCH] can: flexcan: read ESR only once per IRQ handler
Message-ID: <20261222-fine-excellent-oxpecker-112e18-mkl@pengutronix.de>
References: <20261222-smooth-sly-cassowary-01d89c-mkl@pengutronix.de>
 <179794398253.1828896.9113415542735178329.flexcan-esr@gmail.com>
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
	protocol="application/pgp-signature"; boundary="z76ddutgrt2rggww"
Content-Disposition: inline
In-Reply-To: <179794398253.1828896.9113415542735178329.flexcan-esr@gmail.com>


--z76ddutgrt2rggww
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] can: flexcan: read ESR only once per IRQ handler
MIME-Version: 1.0

On 22.12.2026 20:53:02, Peng Shun via B4 Relay wrote:
> From: Peng Shun <pengshun2007@gmail.com>
>
> The bus error status bits in ESR (FLEXCAN_ESR_ERR_BUS) are cleared
> on read.
>
> In flexcan_irq(), flexcan_do_state() is called before
> flexcan_do_berr(), and both helpers read ESR independently. The
> first read clears the bus error bits before flexcan_do_berr() can
> inspect them.
>
> FLEXCAN_ESR_ERR_INT remains set, so flexcan_do_berr() acknowledges
> the interrupt and returns IRQ_HANDLED. However, the bus error bits
> are already cleared, causing flexcan_irq_bus_err() to be skipped
> even when bus error reporting is enabled.
>
> Read ESR once in each IRQ handler that needs it and pass the value
> to flexcan_do_state() and flexcan_do_berr() as appropriate.
>
> This also avoids a second ESR read in flexcan_irq_berr() when
> FLEXCAN_QUIRK_BROKEN_PERR_STATE is set.
>
> Link: https://lore.kernel.org/all/CAAYdFTeaWLKq+=3DaJaPki8iioubmrCwpWpfxf=
SjmfA5UUnO_whA@mail.gmail.com/
> Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> ---
> Hi Marc,
>
> This is incremental to v8 1/6.
>
> I tested this on a SpacemiT K3 with the driver built as an external
> module against the vendor kernel (6.18.3-generic). I registered the
> combined handler on both IRQ lines. Only the error IRQ fired.
>
> At 50 kbit/s with berr-reporting enabled, I got the following
> results:
>
>                          IRQs    BIT0 error frames
> Before patch 1/6           32                   32
> With patch 1/6             32                    0
> With this change           32                   32
>
> I ran each test twice with identical results. Warning, passive and
> bus-off were reported correctly in all runs.
>
> The new flexcan_irq_esr() in patch 5/6 will also need to pass the
> same ESR value to both helpers.
>
> As Sashiko pointed out, on platforms with separate BOFF and error
> IRQs, flexcan_irq_boff() could still clear the bus error bits before
> flexcan_irq_berr() sees them. This patch doesn't address that case.
>
> OpenAI Codex helped with the test setup, provided a reference
> implementation, reviewed my changes and helped refine the commit
> message.

Good work. Thanks, I've squashed your fix into patch #1.

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--z76ddutgrt2rggww
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayp+FQAKCRDMOmT6rpmt
0n9UAP4gknFghDNei7U2eLUAVenPO4Iqsroaa9+d4UkS79a0EQD8DIg41O/Fwcvj
47VPMu+GJSdHkpWS7t6pGVQDQ9Rscw4=
=yPLz
-----END PGP SIGNATURE-----

--z76ddutgrt2rggww--
