Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594158;
	b=03c1AP49QR0vmtT3qu2Ot/xTQIGNRnCjlSNZMTv5ww+7Kwn/zCJ1jifEaXWArizeneOu
	 W277IRPVT8Z/kJ6YN3KGNw1G+SgywfdIKacZlCF8jeaWvX/Xhx1c0Qq35wUzjWzH/w7g2
	 EGPP2t0o0IF21WSWqYJguPzvfw2OJV8XoEftXRW9uHe76Ey54nbuW4VTXw9P2hL3l94Fo
	 p9D6bUG9inSMqyXpf/eCM/DJVEOkgKOshZNwrLNNLsZII2RhZ+GT6pLxVutJXGXxqvgs+
	 ggMUtpd6pcUlaM3u3hpCTp/0YgnsB0bvQQXjchVJr/jOaK0BhOMlevbrfIiMCcV6QvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594158;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AxLjhMccBB9N7+uIBq68/80fZJvnhkIwHcug4gUQAbw=;
	b=YFRmW/Lo+dV9C43fJzYj13RpgiRBTjpfoTj2czegaPbga+r8+uJoS4lxAEudfElmUT9I
	 NcohJmeTEfJcU+8uPLfQHMc654F3A5VKx2+9/u9rZ69GWiuGqeQh83uFFA3vZr8pGekq2
	 VpaFaQd5q7jlj8gRAC3CRCqpGhIFG6n2R7xDmHCMbQac30mU3lUNcsT+kNZazyy9rR36A
	 eJ2aTNZcL9taseZEXi8wxr5BoghYN4IQCmKJdDC9WDIlz4ofkq/HpYDo1dXLLPtohy7Js
	 pB3bXJmxu294Q16X3HREgZbEM38YaBksgkJUY05m4pF0wfHzi5HC6+i5ki521Jmv/Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="S/GAhv33";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0DA606A32D;
	Fri, 18 Dec 2026 11:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S/GAhv33
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4DCC9205BD1;
	Fri, 18 Dec 2026 12:42:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797594154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AxLjhMccBB9N7+uIBq68/80fZJvnhkIwHcug4gUQAbw=;
	b=S/GAhv3344ldwUsD278cm0mLieWWNVsNMN9R/1X1gFl5zPWx3KmIwes5lpSP5ETab5Gott
	SzgOpnSMilouJAQTXqtfcCyhpDifzPNsinsOkm8s6G1pDlhVCCIMq/Rc3bmdz1dumW2ASO
	vW8fZ/GGY9mXWzFSVh+6aK2uIvj1lG3XjmtcaNnEiQ5rQ0u6BSi4/e8/W6sJOUGIiRdPdG
	8nXw58sjAfjYsc1cPs47yrK+dmFfq+i7RksI3CZoX+IyEmllmuX1dcSXK7abKdzNvlCteG
	twc3IA71jwLmh/PsK3pjQn0G72sviV/a0xDG2UCmUUIpfVUJ23WVGU5xV34ZBA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797594154; a=rsa-sha256;
	cv=none;
	b=Ia7ca59IKbLSHhWHezGX+2bBCv35LwO/jSRAyqq0CmV/3GbyfZM41GmPwggXlQdNu7fJG1
	oVKAR9oBttNLsYAOeOkowv4ncOG15Be3ibdp4dgXNuHGneJAe1yJHaSPSMxljJuQRguW8G
	z/ZpN0eEz0HcIhOUevAYWQsCtgaSg+dZ6emlNXpa6bthfrIb0Ao6psJHR1NyWBQIc1zhGI
	ChAAqfH33QbjQhTBXA4LvVfixbv5kmvBH0mFdJggqLymJoLsX0bKNkEKOTZqcMkpfLwAmv
	M7L/UpyX0DHGIJpUbK/8NzooNOLwzA1htBno8JUJIFbNviNsyQnTQv5DUVK9Mw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797594154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AxLjhMccBB9N7+uIBq68/80fZJvnhkIwHcug4gUQAbw=;
	b=O+hWMcg25nB/2RZj7cQhg5gq7jWV3FtMsfNqJ0hzCXug/yadKHvvouS7dhBfrfN/phwS0G
	1iDnNUR+o1yhxUXROKgpGflh6dpOeeNP5Dr6c+82PIGRv5rAlPDM0lSpLZl4oETw+a/3kr
	JDhHENjI6y9OB+BrLlWPVA3DJLKiOTtXwCG0l550hdhe79teSn1e2jOCtI7KTAetT4J/tk
	HZXGrHZMGTpv7uQ9aS2ckYeAuV3n7T1CXIkhIqnz7dMoomQiblsS8WdEurGDsTNw7S60gE
	8VD50QY3mzpIJmAHF3BpwQXXxbimMh24f8ikNBEVVHzQOLuryNN0Vbv0UybLFw==
Date: Fri, 18 Dec 2026 12:42:34 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org, 
	mailhol@kernel.org, socketcan@hartkopp.net, kernel@pengutronix.de, 
	Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
Message-ID: <20261218-jumping-magpie-of-promotion-f991fc-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
 <20261218111320.787409-6-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="bppa7lrdbv44tkhg"
Content-Disposition: inline
In-Reply-To: <20261218111320.787409-6-mkl@pengutronix.de>


--bppa7lrdbv44tkhg
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
MIME-Version: 1.0

On 18.12.2026 11:45:59, Marc Kleine-Budde wrote:
> @@ -1988,9 +1987,8 @@ static int isotp_getsockopt(struct socket *sock, in=
t level, int optname,
>  	if (err)
>  		return err;
>
> -	if (put_user(len, optlen))
> -		return -EFAULT;
> -	if (copy_to_user(optval, &val, len))
> +	opt->optlen =3D len;
> +	if (copy_to_iter(val, len, &opt->iter_out) !=3D len)

This FTBFS - I messed up porting this patch.

pw-bot: cr

Sorry for the noise,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--bppa7lrdbv44tkhg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayUcJwAKCRDMOmT6rpmt
0n7RAQCrrV1IHtzWc9kXiq1Xu5VVnDiRyHEnfTdDrBA5tLZv3AD+P1wem2+StdYV
TE7r2FYbQ3EWGQkJVUwmruR2pICdaQc=
=Ll+J
-----END PGP SIGNATURE-----

--bppa7lrdbv44tkhg--
