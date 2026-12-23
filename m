Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045734;
	b=doKMXy9VKuFSH7oxgCc0sSq0m47yXzI3zBSKFgBeOJIHZ5uTxwqGOcV/OEEaBwm5D4RG
	 Fj/JPV+6T4fVpNs07i/2x307gXUQf6UZFCn0z2DQ4BmksMHJ9hmjDIyolvbIU78QsdZtY
	 dSOH4QJ9Xf6omBEAu3tk3VXY2HTPTWhgy7lXM7A0AThEJyE9HivtzUpQUVQbsOMSCnBWf
	 kJ/hmLVrz5QQ1BdpfZrIEJx8kscP0DyF5aridDTLKavgBu0wCaI7aMRWhJLQeTbiYnzdO
	 SLHA660M/ztfR6krv11NWpNTAMzMWYrKZguw0u5PFy8QYoGjYfXbysXfC8cUBTDHdGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045734;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9Oerg740U3j1aWaV73DQUwoy7tSdNE7FIhAmp5uLoww=;
	b=n74y+u1/D0gC0JkU15C4zmOKd7n/U+f7OVhwgZMPyVHjzRNqMx+FsabwjK3YcIlV6/CT
	 BCgE2CXvHpsFZib1TZb3WqL0gUlxPXyHsbVFQrMIscs51/SWa/KROGnIaBUKBD0fU6i9z
	 wN1stg2DYS5TtTG0jB9V6/bplzk/4TGOJsiqyqQ9gGDzZs26FGbfvO/rGkC3x2J8j1xXy
	 Wyi43M8Y1TaG1ouQAQu+TSSaCLGGHIzeWSEXr9YECcgH+wLBdBKdEHG2KJFBOKNM/t+Tv
	 IuKw3cjACreSOlFyAK73txmxt7chvsARZ7apisinWy58HDFVPsNVa6yWLxFF9/MfE3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VPLjNzet;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E15606A33F
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 17:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E15606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VPLjNzet
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B181F2004AB;
	Wed, 23 Dec 2026 18:08:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Oerg740U3j1aWaV73DQUwoy7tSdNE7FIhAmp5uLoww=;
	b=VPLjNzetkqy5C1RHjI3EVQWul8AcANJnoLZZLu8IXUE+Bj7ADjR0tsvhZNhltPQb8A5R0S
	bJqSPAAncit1+483rJ86DHCvUQ8OBme8mMnlSuNoxkxSgUFSTxLRxg1K8HfFVNT0+XWbXx
	Dk/SfWvnnQ09XboEUIln/Au2+jLSB9GB3aGYaqKZGm+GvGOPM1CO4d1T6hPLvA1kPUncLV
	Qq7fBjP+/MQM4sqhZZBqbCds/en+KD04UiHwMZNwK+g5W2QkLd/JW4JqQEIzvf7EDHq+Ql
	WxiNAY+5QbhD+ITZjuCdO9Wg8XqYqn2rdGJ42HVRBN9lXSwFZQXDjXUU1EOUJg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798045731; a=rsa-sha256;
	cv=none;
	b=KW3/BeH11MIRHrIhw0P1j6xGRugaI9Rl0vnGwM24hpAhHR/uk11nEIojI5tFzi8h9UDFGw
	/1qXm2xuDKaJBFvuZDwvRKx1JNy2qiJPla6qixtnCCumLECRYBa8HbToEeK1URcL/q5FXK
	utxYa5IEV2N+U+r2e+lPok1To488qXbrP+fvo78uqZnoP3jukAzFqKGlxfk35UNtH26C8U
	FGiB/46pdHFENog040jPQdSApepJJwQu+ybVQnkk6eVbvkz0meajVkhzQYlY1Oop5qrySZ
	+knc27GJdn06dyynVfz2mFvFcZRKsQLRzw5WFKC8GmS1hyDugbUohfXj90MO1A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Oerg740U3j1aWaV73DQUwoy7tSdNE7FIhAmp5uLoww=;
	b=d15idNk8KSFaPMD+W5AvQiBvhPXRQM3OwBHLMgprRKaMHR8EsNtW6KQx/KPs615Bqof/BY
	S4ofKekMMNKxSDdoqdV0p+9/Yx3hBxEzF/66KKIac653y1SUROqJm5nmPNuXmKipv0okNg
	cvni9A+RWp2JaGj4ne8RCzs0HiNowAMsRtA00JDWaNQItfkcpjMom6hQ8fyxgmYs+ZM084
	e4FCj5dAkHkG6ZSNNVcvbz6avasiL4xYBrrJuvutyPDqB1bS/0E8vt3nu9KVwwSpdWObFd
	DAnWy/TksB1QjC1NwI4Kr/tlhSXic4hZbA0XkktOtYXx1pNQA74h3XRnoSLbHA==
Date: Wed, 23 Dec 2026 18:08:51 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: hal.feng@starfivetech.com, linux-can@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Message-ID: <20261223-expensive-spoonbill-from-mars-a6bdf2-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="jn6bzkwkmix63nek"
Content-Disposition: inline
In-Reply-To: <20261223153550.192528-1-liuchangjie1228@gmail.com>


--jn6bzkwkmix63nek
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
MIME-Version: 1.0

On 23.12.2026 23:35:50, Liu Changjie wrote:
> Are you or William working on v3?

William mail bounces, they are probably not working for starfivetech any
more.

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jn6bzkwkmix63nek
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaywAIAAKCRDMOmT6rpmt
0uSYAP9+RyjeK4HzDJpTVgq0HHC2d7YgCbLzc6YzJwE+X4Hs0AEA3yTdT16AqI+q
EfKeQSgcXPQIQf16SYsUJvNb9cBFnAE=
=lIR8
-----END PGP SIGNATURE-----

--jn6bzkwkmix63nek--
