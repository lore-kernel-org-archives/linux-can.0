Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857427;
	b=r9/0ihbPTbve2z31kLzRzSefA8a9yTs4kUwvdbliASrsIpOsgKB9d3uZ73TK3JocYLAA
	 eW53NBTYXx2iDTzKh/iTUP3pYhRY44DmR1bGFFM5vbVP9mfMgfxK3DAPZ7LK60iU126c/
	 Kf0jYdaoEhle9smOTNDVLiKLrxt0BQixcsOT1hD8QtSzzqPUuP7dIUON4N5rVFwLlGeA8
	 /MFK7/6MC3rqlrJagLjdZFw3p1+rNzbi3oZUafBPtQScQb9L8BbibjQLORudmhwoioq2e
	 rdBsZ68Mg925ActFFzCgy+dDNNNyoYw6EhZYpEMoIRFab6SGjojk2h8Gewkot1vFQMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857427;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HythaDnbYvPQCIQIYm+knR9wtEahUzpGDTKayeEGyyE=;
	b=fDZ2KwNCfrQtS4WOptSXEm2C7QOSyW9HZgzKtJgO3gH6en9R3GKMF1YOHQw0aKkGHcqI
	 2ymusxfg7Mlg2kW3dnlsDriBGpW/UdNWgs4Exo63AOTE5jzFYs6HT5nDFtNBnTtCATLav
	 aBKwBQUFoVA3aw3uG48VFcXaI9XFHRf86dDVoHn2S4USoHXp0sSKs2DfFUJhz9YgHbZi8
	 XGDE8wkwCGbl83YD+SPEkF5Pd0SBxN6C9C0XuGJF7J86bYWRx+SrrMxjPvP57npWvYb9K
	 lCkVp6WppAfmubmImOpllubU9Cz/Ke6LeUO63Fmvro6muRVcN/i73khFNUpOtCzYZFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Q7JxsWZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB60606A31A;
	Wed,  9 Dec 2026 23:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Q7JxsWZ7
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0875E205C54;
	Thu, 10 Dec 2026 00:03:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796857414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HythaDnbYvPQCIQIYm+knR9wtEahUzpGDTKayeEGyyE=;
	b=Q7JxsWZ7nI0A2gCWM6gxngGgWaT0DorEwWJaPoq6ATiRHEhRzoLXFfgUiNinxvBbCehKpK
	cZ5UCCafA4xzV8emBMVD+aE0NmGYuo4jXPsejU5oMsb7Q4a5HGefq9o4mUAsUEF6IYfCC6
	/mDRJfwm8dFeDSKv+0tqhHPRXUdJuFMg6jkcTgAxx3i1kbGhaUddb3so4aOU0FdO8qW1sl
	h9TyaL9rLh+Cv/7X5uAufcCFVlN8jbnfMym1/R8+/616z++3gp3WWSfxo5F7GSEljeI9pE
	YkQ5zBWCaU3oYh+HMyjg8NE69mDfLxb5XLaE04w0ZYmX90HFuvBYMVGItItNYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796857414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HythaDnbYvPQCIQIYm+knR9wtEahUzpGDTKayeEGyyE=;
	b=cDfdxLRrWjaHfsXQbikgkU5U7AMNhzlP6dOJVUzty3ZQYt3xk8QvHD0AkrDVWluNBP+cO3
	oXTwKiAvla/C9NrCRXZnQxS2/gfWdC5wNmckvuWl7L+vHVeZ3CiY5prJOWt+Lc21JDkCnJ
	n+9ggr9T9mdtFOi1ib9nuVLPmXg0vdxNSf7xI7g4G8JEkGnIDOEirVB8uEaSwQFEer3OI7
	4PyEZoRbNjsL4gHXbsgY0A00lKYovZr4GhmwozvuUOtH4VuUKTd83VQK2bLtlY5N5dlvfw
	l/OYyW91dWzO3ve6j55CXDicsCv3Z9gcn0JlMnGRMGUV7TJOr5/P37CaKwKbPw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796857414; a=rsa-sha256;
	cv=none;
	b=WbMRwSW0u+jfXxLUDWWEPesOMxIcGsHYDokGXVL5PQc/0JouQ1bEdWmnyyS/AiymCb4OGF
	MeECNC8FwqYDb5NLEFeY6nxsXhZwFCzd3UJuzhLCugh57jz6BIgD/gb2G3gCNAW5k7eIRY
	Vs3hFyvFVppQOE1lFiw0+FywUesz3SCc6XQlGTeoxhos6sbqMc6R/fLgIXQ2x4Sc/bcxcb
	rDY+pbLWRjJzz+kE1F8kwQtGzUa5LftexGeApiFZE7jsn60pamD6yFkGrtmPdAzIJFSAPF
	+Aj207U8NkbmiF1xTJ+FuLenwkx5MyFGY6V3NCJiKuT3oZko5UiwT1zObrScYA==
Date: Thu, 10 Dec 2026 00:03:33 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Oliver Hartkopp <socketcan@hartkopp.net>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de
Subject: Re: [PATCH net-next 0/33] pull-request: can-next 2026-12-08
Message-ID: <20261209-wonderful-thistle-centipede-9f8b90-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <d6fd5e9c-69b9-42b9-a792-14d335e8ffb0@hartkopp.net>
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
	protocol="application/pgp-signature"; boundary="hpzxzplpfr2sbbwm"
Content-Disposition: inline
In-Reply-To: <d6fd5e9c-69b9-42b9-a792-14d335e8ffb0@hartkopp.net>


--hpzxzplpfr2sbbwm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 0/33] pull-request: can-next 2026-12-08
MIME-Version: 1.0

On 09.12.2026 22:09:12, Oliver Hartkopp wrote:
> Hi Marc,
>
> On 08.12.26 21:30, Marc Kleine-Budde wrote:
> > Hello netdev-team,
> >
> > this is a pull request of 33 patches for net-next/main.
> >
> > The first 9 patches are by Oleksij Rempel and add self tests for the
> > CAN J1939 protocol.
> >
> > The remaining 24 patches are by Oliver Hartkopp, target the CAN ISO_TP
> > protocol, and bring memcg accounting, fixes and cleanups.
> >
> > regards,
> > Marc
> >
> > The following changes since commit 32f501970f1d0449b2f30e037de77afc8adc=
0689:
> >
> >    Merge branch 'net-ethernet-ti-am65-cpts-add-ptp_sys_offset_precise-s=
upport' (2026-12-08 15:18:11 +0100)
> >
> > are available in the Git repository at:
> >
> >    git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git=
 tags/linux-can-next-for-7.5-20261208
> >
> > for you to fetch changes up to e5d157c90c0cf35c4414c4bfb689a28e6a4e2926:
> >
> >    Merge patch series "can: memcg accounting, CAN_ISOTP fixes and clean=
ups" (2026-12-08 21:28:34 +0100)
> >
> > ----------------------------------------------------------------
> > linux-can-next-for-7.5-20261208
> >
> > ----------------------------------------------------------------
> > Marc Kleine-Budde (2):
> >        Merge patch series "selftests: can: add J1939 socket and transpo=
rt tests"
> >        Merge patch series "can: memcg accounting, CAN_ISOTP fixes and c=
leanups"
> >
> > Oleksij Rempel (9):
> >        selftests: can: install net/lib.sh with the CAN tests
> >        selftests: can: add J1939 test helper header and library
> >        selftests: can: add J1939 base functional tests
> >        selftests: can: add J1939 socket option and metadata tests
> >        selftests: can: add J1939 addressing and concurrency tests
> >        selftests: can: add J1939 wire-format tests against CAN_RAW
> >        selftests: can: add J1939 TP/ETP multi-frame tests against CAN_R=
AW
> >        selftests: can: cover J1939 transport abort and timeout paths
> >        selftests: can: check SO_J1939_PROMISC receive effect
> >
> > Oliver Hartkopp (24):
> >        can: raw: read socket options under conf_lock in raw_getsockopt()
> >        can: isotp: read socket options under conf_lock in isotp_getsock=
opt()
> >        can: enable memcg accounting for user triggered allocations
> >        can: isotp: do not send FC.OVFLW in listen mode
> >        can: isotp: check the CAN_ISOTP_OPTS values before applying them
> >        can: isotp: add the frame transmission time to the CF broadcast =
gap
> >        can: isotp: limit the frame transmission time to the N_As/N_Ar t=
imeout
> >        can: isotp: add N_As timeout monitoring for SF/FF/CF
> >        can: isotp: add N_Ar timeout monitoring for FC
> >        can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
> >        can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
> >        can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_P=
ADDING
> >        can: isotp: drop frames without N_PCI
> >        can: isotp: drop FF frames with invalid length extension
> >        can: isotp: check the minimum FF_DL
> >        can: isotp: check the data length of the last CF
> >        can: isotp: drop inline keyword, let the compiler decide
> >        can: isotp: rename rx_lock as it has become state machine lock
> >        can: isotp: introduce isotp_invalid_canid() to verify proper CAN=
-IDs
> >        can: isotp: rename variable for the required content length
> >        can: isotp: rename checkpad functions returning bool values
> >        can: isotp: change return type of functions to void
> >        can: isotp: rename pointer in isotp_rcv() prototype
> >        can: isotp: introduce CAN_ISOTP_MIN_TX_DL
>
> The CAN_ISOTP patches 14, 15, 21, 22, 24 and 25 of this pull request got
> Fixes tags after my Signed-off-by, which are not part of the v8 patches
> posted on linux-can:

Grmpf - I suspect b4 picked them up. Will send an updated PR on Thursday.

pr-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--hpzxzplpfr2sbbwm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxneQgAKCRDMOmT6rpmt
0igRAQD82lXSJiF3K//0BwwbaX4LnBKG3eO537Knwa+OriN0YAD7BcO988CgWHtM
5TZ1DlApVyBZ6KbQxFVeC9Aar0t1Awg=
=hJgg
-----END PGP SIGNATURE-----

--hpzxzplpfr2sbbwm--
