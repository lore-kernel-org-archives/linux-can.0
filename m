Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765365;
	b=p+iCaRf/Dzs4Z1MHmeX/hbX9IlEt3romVXKyKp8nvdD9ZfAkfyH3Pp5rMYF8Usaqu2Jh
	 VP3xaUkgewADOZO2AXwXigeS8IfnLxCbCC7SDXssKcO2GZyviOy9rImLUCA7zfiWAePqs
	 n4lPS3nlm9XH1ZlrQpXWk9jyAsnabNT6/Hayf8+pfsLYzg57TtXck38G/okYpVcZjAUNm
	 iDaPbCW+1U/Am8rpQ5f+BE0atF/qW/t8Mu4hkYIz61VZVyKRqXVFlFxE2Z7Jnk+AKDd40
	 J9xAGo2sOT86+3a9qoVTXnemrz4sqlC/dBtKPGas+VH/71y2Q9ce+2tDZLdvV/KEXSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765365;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mAjchXQndPovg+dQdztsf6mUbiITOXXWTsz29pH45YA=;
	b=sXHUDmysN74vEEdEJcgC0DeSdJPjB49pXT/se2Dad9nHcUSgFDBMAfbTNJRabx4amP6a
	 DanqBtnmbZmfsQak/Shvxvy+SmCV/2gBJAKR9xEnMWqeT0n1ZABJDmE1DGAIojbfn6orp
	 rM9q1/BFgqZgAxaMst5iB+yFd+pjNNoxy4rkLJEM1JH1ydAoCmyWhA6ZszjpRxunttpeQ
	 4vxqIqeQByNjEL0C7OKle3ixVn+QK7jAxLz7xjvqtEfvTXY9t9bn8M32xbkSdl0mtqM/A
	 kBYSh+VUgxl6B7X0TvVYl22Stgs8KmhCyS/6iTu0szrZD2s5tUCPqaQkPO4goe9sakg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ddzZ53gK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E77F606A31D;
	Tue,  8 Dec 2026 21:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E77F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ddzZ53gK
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1B625200F7A;
	Tue, 08 Dec 2026 22:29:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765358;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mAjchXQndPovg+dQdztsf6mUbiITOXXWTsz29pH45YA=;
	b=ddzZ53gKrc7+OhVPx2tOYQEgocFXpk5Trw6zb5WLTb/XvzRKwi+x2hhlzUUn2Y/I3QC8qm
	Pt1RXuoX8NrFYsdw4xgbDeq2+lnzP0Pyz7s1zqVWR0q0wFeJG113bgvMNHr5Cck0ASDe85
	xRLMRFd1RuCefIC2dCWW65pPZognYg/neTW4sO37O7v8ghOSY820T5bx1q/lV9IuKaiwIj
	RVJ6ZZ6KFSX4ELLSY9XDtOm7GuVN6LVGr7MFHt75Cf6RE0uXzZ8omq73l3BHiFN78VbdQv
	V+cm9wawwRjM3wxGOTlLnDzMJePCHe2dbITRLEmRkYIiCh0AWqe8oU3veL5iqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765358;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mAjchXQndPovg+dQdztsf6mUbiITOXXWTsz29pH45YA=;
	b=VBQqvPLx97rsccgRt9Go8GJ75/QGnsVOVYdu36UnEU4lxhG5SVP4FxswGTu5M4IfMQ28FC
	Zj8SfbaEwggfwXXYUnTfSZ1IkYdddfbKdVOGrPHoe9AFo0d7cbSnf9CRt5+GDDSYpJZgJq
	aSAdO4daynUfAVX2ZwJW5NyzXZ4EofDKrbCpqMcfuMbNwRikBxoxj93Bzv7NOA084M3ALj
	W10Z/Umadot/OlsCcCw7IhX9pfJMQpJbPm4uR421h1uPKMc7cNDjij4QIBKZqipypCg8xa
	zqsd71thSTi99YMpgue2wI9lhOzmA2Ui9XuuDjpGQHRAJWUhX85VHqUJtv6NlA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765358; a=rsa-sha256;
	cv=none;
	b=bVc0vxMzNxpN+odHcEj02db0jjyk670mMRycE2+c/4XM2MKZVX33MXt6IexL0yMNcB7wio
	gXtqXiClYrZ3PZ8A0muG7QigzjooOv25ySfAVmsMfvTvtJnrZ+i7sKoJRLlCbDZH6mBXCd
	66S4eT/2Olm+Lm3ufd2ANbeHs0YeHHiooKFgA6nK6stejcLOPHOMYtYLg7D9qMa3JuDSY0
	7feB8I8W+6w/qaH6H72Q41Q2LoQaQ+X8d7qfXHRYcpxRsdA4+ymfmYipX+nKmizI8e2vxq
	AO5a1zSSOnQHkpF5XC3oR207gpG98KmWF6nptFFOkRkj2wh8NBsKfdt9DMi5RQ==
Date: Tue, 8 Dec 2026 22:29:17 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
Message-ID: <20261208-arboreal-electric-chamois-32ed64-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-2-mkl@pengutronix.de>
 <179676230895.3307.29352569514239016@kernel.org>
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
	protocol="application/pgp-signature"; boundary="25zltgyzblwnxscx"
Content-Disposition: inline
In-Reply-To: <179676230895.3307.29352569514239016@kernel.org>


--25zltgyzblwnxscx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 01/33] selftests: can: install net/lib.sh with
 the CAN tests
MIME-Version: 1.0

On 08.12.2026 20:38:28, netdev-bot+sinfo@kernel.org wrote:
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

Patches 1...9 add CAN J1939 self test, that are no fixes.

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

--25zltgyzblwnxscx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxh2qwAKCRDMOmT6rpmt
0ictAQCu4ozyyxMlP+lVFUtiiAE36m6fH2fvx5umGBlTlHi0KQEA0+0KjKz8Aaep
SBq2MF1elm3HSR77XQ5JhMw7X6biCgU=
=e6/f
-----END PGP SIGNATURE-----

--25zltgyzblwnxscx--
