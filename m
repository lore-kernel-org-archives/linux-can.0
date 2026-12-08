Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723228;
	b=E1dHLya71KTCWcTt72otEARVkYxxXti4n4vDoFahwc1POAtayqZlUVPzphS2AJ43zt6R
	 U24srr1oFyTQzfUqfycTsONalFFcoHjKRyV+vlGBdIktd+5N/hGO7c5YNc1Nq/SYsCiY8
	 q0GtzXY0SYkQEXoaYkgsNOutYiZOBA4ujMt6NeaoNOPxBqDhfOFdrJzIhpzeMvxSwTnB/
	 k5DpuhTQzFd6/buN4S5OQlo19IabcIqAqbUuHzHwbaHCNIhI7QLF2kR5wdJ/oxNv/Bklg
	 R6Fb4AK04M1SwzcPJ+Xkm/nNyXMjNhLa3S6zM6yStut0em65S9F2VGeUJiiq6SmrAjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723228;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=syr+eDI6UPeR8zsLzKtReTh50izhKk9j7d0071v7Wbk=;
	b=dnpuCu3dFG2m0K3GPjIZkYh7FL8BYp6LGAhAJ0eez7knAzepTJ1KLYuvfN7nHYJjKHdI
	 v2/R4nGJUqdS8QKA/yjbnxIgqq3TIP2/Rv1QtOt9TToRe1zQw4iN9+KPeNasieFoSaM0J
	 Elny1+QRHZ9gH+mLE0GdJsEoVhgQLugR3fddv5r9z8yWzR0JdVtO0kW85oFAzGEEyLEbh
	 Xn6hk/jK1231XpQyDKh4eNjsr7M0Vx2cmQl50pAChxKPh8X1DAL2g2S/zEZKFDJH9jpS2
	 Ngwu60AvOxCVZQ90ywG29QJFd6GBnayRedRJckcjQUnD5AFyZcvtCb7Fw6Egems4EaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GTdhuqAW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F054D606A32F;
	Tue,  8 Dec 2026 09:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F054D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GTdhuqAW
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9272A205BD6;
	Tue, 08 Dec 2026 10:47:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796723224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=syr+eDI6UPeR8zsLzKtReTh50izhKk9j7d0071v7Wbk=;
	b=GTdhuqAWnDsjkZFwXrMWHaDDeo47kKDouYmgd+zCQYGmRsp2kgp4bzAPvGtzpXqEeVPARW
	/bd9SvtZDrtypemSkyA3Ithz655xzvMRcbMRL7K6wjdkX76/+8O5dy4wfHlqXVy7Fr+MUY
	Y+lJLzxIiu5ofsjt3BaaZDldNmimrQSV3i9zk8T3qqQjHiy1BtuM+1fPbftSQGXQmeNpNJ
	O3TBCRb0pkzvOm3F/XSqvk5Hns7MpXALQ7a/JoJosF0rRWEeCxbPCis4fb/jZtWRzI0fnJ
	VN8yZ+IkzkgF7thQHCWDcXPOugUg0oZJOOH5Db/rKYmHBB1JBaw/z5/O0b9jVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796723224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=syr+eDI6UPeR8zsLzKtReTh50izhKk9j7d0071v7Wbk=;
	b=f8axdeTLjJE1FDnPGz8KU0U4kS+0PjNJEAzmdbaPtiHojVDD5K0IbZtKY3lM8UFFZcpUxO
	jmXRZC5cpajFs1vWaqFO2oCzJhvzqH0puebr3Y+ZbCklNepf0GQhq49IVHsgzJ4otM3qdP
	fKmEyp5G5m6gCVxEXtV8snxXrMh2s0CCZSMxKpXUq6WSzzCJG0R/uMTGIqQxbXK03+/bQd
	sNcwJ5yYbpBJiH76eY+Opb4TCQnolCQ3skLKNk+nhiaX0lXGZLp/yKk/RO0co6KUEykYW/
	flhpWOLqKr1yBRhB9Ez8uER2+josIoCbxcwaAcKDIK0nd49TlqcJBRyuv0I2rg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796723224; a=rsa-sha256;
	cv=none;
	b=CgvWj3CWPgaVw7OwxS4/axmEBqrNrIDsAS7mc10CR6XPFBpdMYAdSfIGYhqy/JeAxZrsUa
	2oCsRWnF9rJFw7S/pVLTXbl1xq5J6WkJWmPnopaXGouRgOIg4CZU9Umqkjs/Mhw6Vp9yWO
	VscyprcT1GIEus+/viFRmWoHyFmeBFnOVWFUNYQlhK9noLxRPTUnclclB9PJngFNVKKezR
	qJ0OC/Bk2trkSz8L0SLeJItYIAMf91QPM7TCgDTzf+wwbPwv1n5J/KfKoD29zU0MTq7Wa4
	PpATOAUyZqywh1tUlRrxGdgbHuyFVT/rtgWX5aviCKE4oa9c18UTMleBGvNOfw==
Date: Tue, 8 Dec 2026 10:47:04 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de, 
	linux-kselftest@vger.kernel.org, fmaurer@redhat.com
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
Message-ID: <20261208-courageous-wandering-armadillo-e0cec1-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>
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
	protocol="application/pgp-signature"; boundary="ljfsd2lv6rwc6pbe"
Content-Disposition: inline
In-Reply-To: <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>


--ljfsd2lv6rwc6pbe
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
MIME-Version: 1.0

On 08.12.2026 09:15:14, Paolo Abeni wrote:
> On 12/7/26 20:02, Marc Kleine-Budde wrote:
> > this is a pull request of 9 patches for net-next/main.
> >
> > This pull request consists of 9 patches by Oleksij Rempel that add
> > self tests for the CAN J1939 protocol.
> To be sure I'm not misreading this one - keeping up with the
> incoming flow is hard.

Same here. :/

> This obsoletes can-next 2026-12-06 that in turn obsoletes
> can-next 2026-12-03, am I correct?

yes - I've used the "pw-bot: cr" to mark them as obsolete.

> Note that you don't need to
> resolved any sashiko reported issue: when/where it makes sense
> solution could be deferred to follow-up (especially for net-next)

Ok - however this one is broken, too. I'll send yet another PR after the
24h period this evening.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ljfsd2lv6rwc6pbe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxfSFgAKCRDMOmT6rpmt
0p66AP9sxGnF/R6+YICb2jTi41YvmJBK1G3bqR8GQ/1ko2j6fgEA6GqQx/AczuBE
2yBCWMdqcINQ617yR0Dk2M2bhZaL5ws=
=ZCgH
-----END PGP SIGNATURE-----

--ljfsd2lv6rwc6pbe--
