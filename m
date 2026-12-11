Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991207;
	b=MaLqMAGyslLG/prVZP6+lmYAQkMlqwupBJ62zel3buzEN2NxjwVx6uhKRRKB0d3vnaJZ
	 axGvVugOkUq2D9fGngB5gv5Vlj+bw7YDa5Lzvct9WPFGQGlDgu5UnKtycBFvZZbjGA4ar
	 KgBsOTmBaLpRL9tR0Cd4PDHSmBUgE2MOf7skabIJ1RD5VA8xlJF+/omek0e8Ect0dNONp
	 UQRKbVZh73DNBSJwADmUqFFTA3O6XWt+PXkRIloAPk/tgsQYqpS1lRSztALx6MGtRuNQi
	 O/pcOaMkCVeTkadAmAwLwcDyQkxqVLXw0iKoe09ovsVmeMpshXHNEuqso21OLo3xu1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991207;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CE9o2GxsUNDvPGDoyuvdPWI6lSkJ2KCjgicQFiTNfBw=;
	b=fuFquTtED+iLGv/fGi2cnDTbrdw5wJMJVo3C6MPdbxvgg0DmuSotpCOqt5c+H7ShYe2d
	 FJvos3q8MlF2qiCQNjmaoLI2mItZ8dv92pAcS7GMr1ylPrC28ps5wbe+3B4rFI397N2Tz
	 6c+itoHAJvBbi4tiBodbk61X9RVmcLhh4CW46OdVldTH9PT3fpN/YMhboLU4Q5g6TBO/6
	 NqhPPECZwc/JYIb5XBM1QARXQz5fDRLXTCxbAj/ADkW0jP+Q7zAlgKmYB15xm1d7AHxMF
	 TJHTMTnBRc+ps+2MhxGKGnj4BvFZ8lKAV3Dk4sFxRkVszgbhukYAx3tf5zKcG5pzJJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RKK3aWex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF50606A330;
	Fri, 11 Dec 2026 12:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF50606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RKK3aWex
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 09E79200060;
	Fri, 11 Dec 2026 13:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796991204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CE9o2GxsUNDvPGDoyuvdPWI6lSkJ2KCjgicQFiTNfBw=;
	b=RKK3aWexMVHzxie9nr3Q9qArhxx+eWGc7MXSslE6z+VYEjju3fRs1OGhEcKg8PaRE2cSj7
	gsRDJbomCv/kTxcEUI6XabJ2AYGVx7CsIfzCtLcwnCYm9v/zs4+Om9HqLWzo3UklVFgyk1
	XqmI8ABxdgiS/NpTj/ifcDsKps7a/iJXjvnxc9KN8dBXCY/PteJny6+uMI17++b3lrWaiF
	KgZFfvNedVPBXd1ZNLQYUP9GTG9KaeId6gZk1JJMQ3FJkHyicviA2va71D6ZM44eiT5ARe
	piXFnIeELcf/9J2y8Wj/pnYjscX/jpQen1idTHOznYipXv7daDt86YAGhOJD5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796991204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CE9o2GxsUNDvPGDoyuvdPWI6lSkJ2KCjgicQFiTNfBw=;
	b=V7CiagDvS+RIZMiICFv537qEsMkL262XPMAPxxteOrWmWOH0YFRV8PduMQ/wXwNu28D0WO
	8jeioI7ZqLvZJd7aRbG9odZ97TzzPGz5n81VWpGrj19lIXFyoKObE2x8d4fWlLyf90aEz+
	hL7dEXCgfVJUlLUrXAHsNyaLPgBnUE3QqL4GH0DTegLSs2gkrXt/PnUS9mOKElXtKDQAFq
	BKSRra3G4gjqbumeBqXbzc9pHDWCmrPNNMYYkIYP3tqAcjCOCH0zqEE4OIP+w88bJ8wN0q
	Wh5z+yrtc6YNpeJrwEs+KIUiarWB7jntLRWE+t+aXyHOzPK7rv78RnZ5iJxwow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796991204; a=rsa-sha256;
	cv=none;
	b=EaHlzVA3SJkyybbkfFHuW1st15WlS8sqbcmuBGqtXRkRrTbtKquYq4Fi6bLjSyAoXx2aAb
	qN87C4ZhaueQiRUNkadpgDnvOnlBgMkXSSljs4LQ8lx1dZKSx/2wUzVe3WLlppyG0VYNND
	uxPC9GR1SVmDBR9OGuMtSj/dGa9XZoNJ6g2MHoNR9lHFnPV/ILC3Sf1T4w6TXrv0Uxb2BD
	CmHNyqh8bO+5k2KSUyjpv6I3/ycN1a0qPFka614g8PkxIS903LFyJl9l/u6VDZX2c/YaDE
	djen8WDqJ1/h08EzIicI65FpA0o833XJ0PSE++1eO6tnRKVhLBLub5d0BlqHBA==
Date: Fri, 11 Dec 2026 13:13:23 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
Message-ID: <20261211-wealthy-axiomatic-chimpanzee-0dad97-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
 <20261210093211.3771009-2-mkl@pengutronix.de>
 <179689551278.3307.15844000800617188314@kernel.org>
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
	protocol="application/pgp-signature"; boundary="fdoz25nqsyzhsf3x"
Content-Disposition: inline
In-Reply-To: <179689551278.3307.15844000800617188314@kernel.org>


--fdoz25nqsyzhsf3x
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
MIME-Version: 1.0

On 10.12.2026 09:38:32, netdev-bot+sinfo@kernel.org wrote:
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
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Patches 1...9 add CAN J1939 self tests, that are no fixes.

Patch 13 is a fix, problem has not been reported by a user, but found by
LLM.

Patches 10...12, 14...33 improve the CAN protocols, refer to their patch
description for details.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--fdoz25nqsyzhsf3x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxvo4QAKCRDMOmT6rpmt
0o4WAQCRvS+QsW7GVlb8rcUihPm6Rw1iW6/KfoGdyoiv0NvrIAD+N0pdgzQBb2oc
4N0JWLe+PTdiz6lNgHCI4dp/TK41yQo=
=oQ/C
-----END PGP SIGNATURE-----

--fdoz25nqsyzhsf3x--
