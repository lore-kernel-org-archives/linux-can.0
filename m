Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670159;
	b=GmqxtS6F/eMCAvXKjz/2PCc816FXGwSFqo5Xo1l7soJyKYrsbg782yBTMNwX4GkbpOjW
	 DmeHJmPgV4AE7gLUZzwB5I3zD14rdA6snkOTL2bevhba0vp2zTegsK6/eWJcL42n461YE
	 rUFZUCw8fCt48nZB6FWIPiw9jpDZv82wLefemFtyVWGRc4GxkeE5/IdMIJ19egcfTe8zg
	 Mdsi9eN+LRViDWBhgxb1R24X2WrKBhHO99yOQvdbku/xTNLr5aAkslgjZUFSv1IZ3Q2Fo
	 8BWd4CJawOaRa6zaUTUuTVFIcn/ahgcVuPvVT2U+uZwv8sfMYs6k2zmO4WJLHyXed2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670159;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=fekSZzBz4awp9ewUbOu4vq2/RPmYQzMC1hOnc+9j0Ug=;
	b=Ms/qXBEYmx72CzkticAyErk/DV35/Brt6O0Mhu3kDYXA8NBUVpqxcg8Ej2w4Nm3txfBn
	 83H+97o3YhG+Lj/PHTz2q+0303i26LWrmnLW1n+xHm/yWIBMn17xiV75L9DK3MnbgtoMr
	 LrTcTXScgtM8a3WBzZSPNwTTrbnIMZsOTVrxi7BRDVUQ6DFMZODFpAusNorcQ7huZBu2J
	 i/bhpl8UQuUuYRDvgPFeW9+NF4qiW69BMehd5UJKdogu6ENPxEtcG0kbOu5gT/yn0FaEX
	 GqpAG3dCVuWzFE66EfWxjKTh4+Xj0M2kYOWJqfqu05i3v8BwqlgsL5ZSyKSJbbSgBJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dhy8x+yh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27947606A31D;
	Mon,  7 Dec 2026 19:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27947606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dhy8x+yh
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3B9A9201AEF;
	Mon, 07 Dec 2026 20:02:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fekSZzBz4awp9ewUbOu4vq2/RPmYQzMC1hOnc+9j0Ug=;
	b=Dhy8x+yhZZZr6AAUybyRBefeePErb7FMy4brOMaU+xrQdTU/37p+1mTN2PeeRJUcknUQNi
	fd4STjcIawqt1hCZdJT7Ir6xO6dkey4aZTU8AaTpvy09qmkQUgDSsdQP4EByc6XrgJKgim
	7JNcBKBRwDtV7rwupUxyNKJYlJbHd9Vr80h/02G4NCBk93gwu23sMmXJCjPtIFzDTovKjy
	BoTxR3t1Q6FPHYsn4EaFUNUy+TGf+BDpGRYA0W72Y/hEYrCKYKqDfx4IW5v/BMQ2eR9T/m
	AhmBcDoyYbX87rBPHYHPpq8U2ulAGBkDauItQ4cQFgM+THH130o2tK+WRkLKsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fekSZzBz4awp9ewUbOu4vq2/RPmYQzMC1hOnc+9j0Ug=;
	b=D0GAExXfC/fFRuHLdm99WcurFGevbwCTg4RID4G19g8m4ToVQvesBLo8wEHcHQ7UeUXtxN
	dPEY7KToEV8MsLsvfdRwfgdOVzoUjW/uZ2nHopAE67clQ+7+xU6jAgO93nmiE09vE6GlaS
	ZURVp/Yf/z6vJ9fn5Bl3TEiLHq6oBydSMqlO5c8QOtoOYfS6mPtMwwZIF3wN2ToSfDV41M
	ktT0rPCChPf9ZUhPoZW2Rs3UQxNp3xGzkoanYYcqF6aQ4FbbGkgLOpkUXZ5ZM1trp1zZmB
	nJNRk0ayXbQSzTKTc/sRuqX3qIjoNHip6hZTEy42rp7bxHbbJQZigX2yzsGdrg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670152; a=rsa-sha256;
	cv=none;
	b=UE8eoyb64fq4P11E1w/k41Jz784NHexzuaVtJHNoBIfnWDbjjrlmN4IqODFOex4xE3f5/n
	bzIw1AeCD+3quj3Kh34CE30Dog65qedx3xcDtgV4h/3myxRDv79tWBHbbJo5RVinsmBdAw
	Q0DFEn6f3sfTsu1ylvFuPoTXJ/tMmxV+yTrRl4ARh4x8rFTfld2sFUw//1hcnUUjxgwIFM
	fxTZecccDon7ybMyQxs0z9ZCJFki1Phhum1UhLHXKIppkznFZE+yRiwMBgsPKB90RiYwH2
	Rje/fg1q7PkLaGHsjH2nVgiNS1Yy5bt8L5mKAJvZeuL490VQ5t6dmHCvNBLM5Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Mon, 7 Dec 2026 20:02:32 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org, 
	mailhol@kernel.org, kernel@pengutronix.de, fmaurer@redhat.com
Subject: Re: [PATCH net-next 0/n] pull-request: can-next 2026-12-07
Message-ID: <20261207-hallowed-unselfish-coati-fa3c61-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="5ssiouwrejzhuo3l"
Content-Disposition: inline
In-Reply-To: <20261207190025.3268261-1-mkl@pengutronix.de>


--5ssiouwrejzhuo3l
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 0/n] pull-request: can-next 2026-12-07
MIME-Version: 1.0

On 07.12.2026 19:58:44, Marc Kleine-Budde wrote:
> Hello netdev-team,
>
> this is a pull request of 9 patches for net-next/main.
>
> This pull request consists of 9 patches by Oleksij Rempel that add
> self tests for the CAN J1939 protocol.

I have to fix the Cc list and the subject.

pw-bot: cr

Sorry for the noise,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--5ssiouwrejzhuo3l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxcCxQAKCRDMOmT6rpmt
0mm1AP9UDGHczu52JSesbvkc8DTpjLZCUXRETyCw5Z0lMwE54QEAn6YAzA16aNef
D73JqwMD2UM06UyCxHswehPqDlyERQE=
=Re9F
-----END PGP SIGNATURE-----

--5ssiouwrejzhuo3l--
