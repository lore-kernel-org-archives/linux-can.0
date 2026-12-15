Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797336348;
	b=eAt11JfewI3GnGtau84hzNKsiB22OI00rtHbsV0ZCxihJjQby/EcvY9Eg+EeTgHYKqQo
	 708tFmg5v2ksvDbalsYbHylnr63arugRCmaSx5I9Q6kETzuFR+Piljol2J4Gx87qrW7DI
	 McwD1qZ5CgsJzQm36ynrAErekRkiv4mXVrtZKqllfN/2s2jXuI9YYCUzKjf/ioc5nJEFd
	 BfruViSD4Eud7XIfN2PUWCeK5zpQLN6/cEA1ByXrAqy2gJvcjCJprqunRLy0qeltZUK1G
	 q6PhFrs1nuVWO7vc/L4NoXWmrJpq5/HuYrPMiW9siMQBepEipl5P1xi+H0icJpsWzZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336348;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7Qb5Gt+ENoZoqVBxE40Mpz0a2/zdweVsAFXTuhYGTOo=;
	b=Q5kn1HM7I4BkpsgRrEqVH6L2+IQSh2zor7oUO9cBK3peq5xZyBjzolPgzQGAN6TZHr3e
	 uLo6zvtWmCmoTLibm2PuuTMMy3EdeVHPVpaRb73UltjAKFs0eFFxvHZGOPwKE5RCwfeIO
	 i/zdZzRdKAbyDAYn6X3/TC5A37L9rj/mJGpK95p0ahTO/tkXQB/gBm7o6lyVrVIvqcLsg
	 L+cEEhsH9CPJXnRWE5SS3CXBiiZntbwqn0oRfo7GntY3Z1D+ZyBBOIZYmyXRpNiZhQYqD
	 1W7IiVgRiwtjpkuzdc8hX+vHmyyY9LD/KWIFbcbw4WPqYCkmSn8/g70L5EMrljdiDTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a0KEYEcy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69EB606A31D;
	Tue, 15 Dec 2026 12:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a0KEYEcy
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9381C20013F;
	Tue, 15 Dec 2026 13:05:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797336345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Qb5Gt+ENoZoqVBxE40Mpz0a2/zdweVsAFXTuhYGTOo=;
	b=a0KEYEcyY3P2eutut7xAQX2L0i7Mkk3bt/o1xM39eV1TsCw5EYT4UZNMLTDHOofMxgbu7K
	Nd2PA4D3d6L2thUu74wuwtN7ewq5Om8J3n4+cJs2YYGJ6iKKYLWuTdm1DbHofwr/7O9Iqa
	uQhKYqG/zXR1L4/k/m9vZAcoegs5lFpEG1Sgtvr15NS9Sm7d++FhZTyviiNzCzN2bOMPVP
	TpVAe21WRgl+Ie8Sn0Rp0Ies8q3wYz+k94bQik5Zmtef5hDUpD7zMmnTGsYmpvUaQjO9dX
	bY2was0uGmzN1p0VuHG7JB+WoIQRY7YtIShJTySOCGNAoaq3O1KDuHHqeAwdag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797336345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Qb5Gt+ENoZoqVBxE40Mpz0a2/zdweVsAFXTuhYGTOo=;
	b=OTMHqnLgD2JCSnX5s/pcdMUisZec67wTdI3/Vgcn0h8M+uES/NH8rTQ1/GSrc6kJyB01Mr
	JrQlxtlsiXtBMZWjbKFttPU9n12Zutmiz636oMfWldymOn6VCWeBgRrMsBnpQnjw4LSc8W
	b+FgJG0ozgIXVyL1lyzlV3ohvTNUW32cz84NubN/dCu4blTeZX+44uLRrXFTv7YC0jr5pz
	RWDlt12fKARsXEaC8swOtN5vH7mJCHVUVV1E284uTsGZ6l2RneU3mABFUYS1QJXctuDd/V
	iRKYI2rxkjWRusNAMKbMLV0sCSThLT0Jg95mMGE9VI8XnkqjzBrMA5AvYRiyiw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797336345; a=rsa-sha256;
	cv=none;
	b=SaaB/bDZdJiICXN6KaowRm7c6WsrW4S6udIRE1dOoinPp5BTO47D2Ink9T+Oq/mA1lvcDE
	pAVNZrUQq9XF7qD6eB+VQ3pQgrqNbm5RF0omBnDdzIW1AFOOVVAKq6ULDv+C7U2w4nJHYi
	wyYuxNO0Z5P15cZDcmqyay/7jIQ0qtzjNPUE9CXoOXYlP9iUM8Xf7zUxtJc8mrrhkBF4my
	SXJUFsz7w+VOTfZqIdANjQ9k+rMtBKqBYosgJ/wco9Ocpc1P/y1Z+BjvOc8DV3mbJWS6BF
	LaUIP6fvoDGANbxVVJPi5OhOYTkVr5h5ExGllq4ttvFqOhSIpmuBTHeXtUSGvg==
Date: Tue, 15 Dec 2026 13:05:45 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, kernel test robot <lkp@intel.com>, 
	Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
Message-ID: <20261215-excellent-bald-jacamar-487e20-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
 <20261215115321.429216-2-mkl@pengutronix.de>
 <179733576863.3294.14356230641066028892@kernel.org>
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
	protocol="application/pgp-signature"; boundary="aeght3jkjvhzy7yq"
Content-Disposition: inline
In-Reply-To: <179733576863.3294.14356230641066028892@kernel.org>


--aeght3jkjvhzy7yq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
MIME-Version: 1.0

On 15.12.2026 11:56:08, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

The fist 8 patches fix issues found by LLM review, non of them reported
by any users. The remaining patches are general code cleanups in the
driver.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--aeght3jkjvhzy7yq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayEtFgAKCRDMOmT6rpmt
0rMbAQD1vrV0YuODw3jlNEYEd0LcRC3Cej5JvHJikz5bnwv0GgD/Y9kFQ0WuxpHu
ve8XDbiNtF+vuZPOdr86cnq+DeSZsgk=
=3wzC
-----END PGP SIGNATURE-----

--aeght3jkjvhzy7yq--
