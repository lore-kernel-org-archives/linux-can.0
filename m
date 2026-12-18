Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621606;
	b=k3V8XSwLW5j/NDzkxdjhu3dIFDLhjeKIkfsvtHOsqszkLh37Y4eoEE3keeXgpdS8/i3V
	 s0HQuL/vWo0PeVZKcvS7Bs8GNvy5nHJQ3pifE1ZVXNuZRNM7zRyYVzSubbXxNjjBCaWFt
	 fj1yz5vXTGwK6X4EL48cXz3pMl8zflXVW1oec0gHfKBeu5qkgPnexs4UroGCwqzdpKhf0
	 EX1f4+cZBZaQzhz7Y7sfgNyqsnpT9EPDV70s0ZnDbYtEqrc6lXnCsndOIzHS5G2sbGYaf
	 fJeNOFsn7YeEDGhcS/5Xi5tV5kaWuiIjjYGO3ggUo9eaf307mP0AixOmxq+UA1Bgr+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621606;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ha+UGRQ/jy87t9QqyYnx0IyEuRwILmW5Kj9OD3yyUr8=;
	b=voqlKDz6P38D9GpfvDFR0iYUQcVZc2vodE6j3G6vRrSa62gVRyx4JgDF9GdCAFhJhLXB
	 RioZneDpQoXVOrlUGyNBVjGMylsO2vSkg2zmYJDd2DFyHbDK/TOGCiT1AQiP9T1PCBVnC
	 ucbnmTD4hf58aVRsfQWyPpjGfMtSdZIpzG8qE/KwomN7DTZSiogFNPgsDrjYbGHUe1nBh
	 gHSk+pIEGQoYsVyjlwEYfkFbLDiMOcw6oKsgGzTnjRM25b7lh00XBS3AxVdzl4SXHDkdB
	 PMAUCVXfSv3xC7si/o58NkdbTWLLPhtqGh6lde++lifQlz0BI4dlLv+bhUMXnGtbljA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="M/lBDU6i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC1E606A6BF;
	Fri, 18 Dec 2026 19:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC1E606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M/lBDU6i
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D6751200100;
	Fri, 18 Dec 2026 20:19:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797621599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ha+UGRQ/jy87t9QqyYnx0IyEuRwILmW5Kj9OD3yyUr8=;
	b=M/lBDU6iLwUAic7KCbDy/NLyNE1mt4YM6GZFIMkAOCfGVLpW7vP+Iai1M2aMMWVziZttzo
	LZyW8AcncmrlMrf0VyYUadAOVWI632cGTQhzMTknc27cnW21bkXwuFY7mN49kT34teI7QT
	HGhKEwBDQRB6h5ljkWKtMIlWPd2x+OG/RrJctN3uh0weHjDesrjfTwLTySKoKzXmS1+9Mq
	bRbcCQKpZ2xIKI5L+peOd2VyvdE2RPxcVAQuNy52Gvr3eCw593iz3eISCWLaZ3hK2NnLQO
	gAvlGLcgW8oMaiEluZwudVCkAQMcT6LP4o5ytxy0S75Q3rhMoHUF3DL0+/SG8w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797621599; a=rsa-sha256;
	cv=none;
	b=UnCyf09Rjs1AkfXezLborH7EtE29hAP34AELdzgWjo/yICBqvt2SmnnOVKB260gRYZ62hL
	71JVnH7eu76b8iNNn1CmV1ZcpI2blKaBz0wif3wt3LJVmfE7a9KqNfAloSv5APnEV+BPAt
	CD0llfU4PPnJTMHKBC/raBhp7TzvXtgxFg5F+5iHN4zPGef/EErZ6pcKgPnzWeMeJTh1tn
	CWeErBruosHq5Q0XjjXJrwk/BR9n/Mwri9d/0bUh3fJCCFMiwR1TGgaYl93IoyGB5bDe5r
	9gxNWu3glEYIDICelzWTyqdzsmp/lrRG1oL8k7K5574aG8UyzdYAvcc1Zo4btQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797621599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ha+UGRQ/jy87t9QqyYnx0IyEuRwILmW5Kj9OD3yyUr8=;
	b=XaiC1abbtUodU3FVZkX/nYI9YUeO87/DYW+zNqIZcy+S/UaeNmHBw9Xd1Rm8syi0Wa41f0
	t/Lf57tyMzdYoehMneiCThV8cUwBlg4Ff7PTOcAyoLPdy6Y96lGyk8UpNcksirhTBQ/G7a
	KFJ3bwmPddhbr5QWPQ5o6Qwt3ViRqY/AFMEjN0qlnLK0XNGDvt4r+54ptFUuXYvGZnVfkv
	lzXmVWbUvR/qBDa+05b6gOjfMqhE2YLU7Rnj78vRFhQXbLoayvD52hgWRqhVnqiSoYmIrq
	8dZgPBeYLJKSHPnFkXZX1hN8c7emiEH5wBvC67t5tymHHT+L2RvAQzQWqoa7fA==
Date: Fri, 18 Dec 2026 20:19:58 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: Re: [PATCH net-next 01/16] can: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <20261218-spiritual-diligent-corgi-e1fd0d-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-2-mkl@pengutronix.de>
 <179761094493.382735.4107030127685068378@kernel.org>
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
	protocol="application/pgp-signature"; boundary="ynxixtnofayzzkxc"
Content-Disposition: inline
In-Reply-To: <179761094493.382735.4107030127685068378@kernel.org>


--ynxixtnofayzzkxc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 01/16] can: replace GPLv2 license headers with
 SPDX-License-Identifier
MIME-Version: 1.0

On 18.12.2026 16:22:24, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

No fixes in:
- patch #1: add SPDX-License-Identifier
- patch #2: delete driver
- patches #6...#9: add support for new SoC to existing driver
- patch #14: code refactor

Fixes found by LLM, not reported by user:
- patches #3/#4: enable NAPI before starting controller
- patch #5: fix reference leak
- patch #10: fix clock divider check
- patches #11...#13: fix potential use-after-free
- patch #15: validate URB data before parsing
- patch #16: fix potential crash in probe

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ynxixtnofayzzkxc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayWHWwAKCRDMOmT6rpmt
0pdKAQDGsMQOYuz5Pa7WA76rBMBckhM8c5qqhO2d3eMxzS2OxQEAhRM7/g30oAZB
JTky3Mmy0kikf2xRbYWoTNc/0wCNVAw=
=SzCo
-----END PGP SIGNATURE-----

--ynxixtnofayzzkxc--
