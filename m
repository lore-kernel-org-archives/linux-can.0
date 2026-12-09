Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848552;
	b=vExcpsAQOkC6dhQFxbjqXbTIBb9TWujp3T/mkS0pfTBkUTgymSvUESl2ZRh+NLbsZ8dD
	 WUZCstfHs/QGfcbh8OKk4XJguGomtf/bQ4la4tTUOVGrJKjRk6t23Gsiq/MhoAcN3WbTj
	 g3w/t97LG3uQnqd1g2yoV+f5OUhgICGYqgaAQwgcZGeUsHhAkc0yAS63HjBPNP4+5XfNF
	 VTvgukYQC8D7bTsMoIgNFBCI6fnKReHdC2G06K1xWMnzDUAaxxiJPFmDu3a2NFaRhK16S
	 40Rqk7iGjQdGAu0YJuojMYYMYVMYIeVEEKixgYcc03u098unQgALGZ9QXVSfi/8oy0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jkatRUD8xqJTnf3wNpny9RpOIrLMk74trAWXC44aKv4=;
	b=k8i0AIpyH+ISzfYVf/FJJtXwTe51jaiSlMkRF+YNUk0Ix1nLNm+5vw8ySfne4pvY28/G
	 Y1TPHPUFAubvFBRxSB6lVDuchSaDJm86CPBS0Xq8gqHD/gSmmnnxCwglLeROlgfsS1vhM
	 4eqkvABHdtqJ5KQ4+s47T1TBKRpAP4bRi+gxsrUAHsZSHRW06GehptDBezPo+J7ICtCzx
	 EGt0CS31RjvGRx8ZcBfaF2UlGCYh6qUo/3RbDaUBJHMVqRgjw49L8i8MczJj/ouk+RFH8
	 ZZtlTjlRH4aj9hNXHzB4bLKNlYCGhjG3qt63dESf/FAwsSScuNv82zHPnGGbUWWdnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKIGlXHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1849606A691
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKIGlXHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F171F00936;
	Wed,  9 Dec 2026 20:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848552;
	bh=jkatRUD8xqJTnf3wNpny9RpOIrLMk74trAWXC44aKv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NKIGlXHPqktJespcsr9pYyKKzxKGhA8iRhNq/vZ+/Sw2SZ5ym9oYXpSttJZopH/RV
	 nCNaiqT/sgVF0gYQUzLzIbPGTEUE+DHgLHD5xYRbPNkph7TrfbJ5wE+yfGpCMDukcp
	 /VXiFfeA1jpDObiagLSi/PYpVJ60eFSxqqziwePS4YFtT3tnXurshFCdVaNCwkGB/l
	 j16qP1k4OG5yIYP5leZ0gg4To+kCp+TMxmV7xgIz6BXXQriqgIe1cwPYLlzleMwR+p
	 x4yX07f3ipKXmW0NX6IYuGOPZOro6HH11bad7vU11a5psAzTyjwWlg67j5+vYuNtXk
	 bSK1Mh6rH3k4Q==
Message-ID: <sashiko-outbox-259640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 24/33] can: isotp: check the minimum FF_DL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-25-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-25-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:35:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: isotp: commit message claims no Fixes tag but includes
  Fixes trailer
--

commit 11ac9752ea88fb14148de602c777c1204f8365df
Author: Oliver Hartkopp <socketcan@hartkopp.net>

> can: isotp: check the minimum FF_DL
>
> ISO 15765-2 requires FF_DL >=3D FF_DLmin: a PDU that fits into a SF must
> not be segmented.
>
> The rx check in isotp_rcv_ff() added a SF_DL escape offset for LL_DL > 8
> on the wrong side and only rejected FF_DL < LL_DL - ae - off - ff_pci_sz.
> So it did not even ensure that a CF is needed. It accepted FFs whose
> FF_DL fits into the FF itself (e.g. FF_DL 6 for LL_DL 8, FF_DL 61 and 62
> for LL_DL 64), where the receiver sent a FC and waited for a CF that is
> never sent. And it accepted FFs whose FF_DL fits into a SF (e.g. FF_DL 7
> for LL_DL 8), which a compliant sender never sends.
>
> Check the FF_DL against the maximum SF_DL of the sender LL_DL like
> isotp_sendmsg() does on the tx path, so that both kinds of FFs are
> ignored. As only FF_DL is on the left side the check does not wrap
> around for FF_DL values close to 2^32.
>
> As only FFs that do not comply with ISO 15765-2 are affected and the
> copied FF data stays within the receive buffer, there is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
> Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-15-9048=
c0f3919d@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Should this commit carry the Fixes tag?  The last paragraph says there is
no Fixes tag, while the trailer block includes one after the author's
Signed-off-by.

In networking, a Fixes tag queues the commit for automated stable
backporting.  Either drop the Fixes trailer to match the stated intent, or
remove the last paragraph and place the Fixes tag before Signed-off-by.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D24
