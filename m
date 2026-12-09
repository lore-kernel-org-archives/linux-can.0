Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848553;
	b=bFhHrIk6uwybWyTCbZi72oBxYudaRdqwaIg7SUg8tdcwgdH7c6FfDqokbDjL2RJh/3t+
	 JV1oPv3xm0SClV3M1tar4NnR0VGy3aCbYh8gEw4Dm7X5bGoUiFEapBkBLRzKV6Ovmixzv
	 hWQqonmlqyBcv5rT8xtd1qguM2gcoil9b8O8r6mLCSbJ8jFwmP5WvmMfdrPb26MtYoLGW
	 faCPqbpIJcR502BpbopWcp+I+lCAsRyJa037dUSmc5itVHkRrSvZCdB03FxoaNOCs+Gl/
	 tIG8CqT/+E1utSmM/oNa7xFy4OG2lcVAAlAyjQjlzS7RCdl+aVrbnSwb9DFVKbTokmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gdch/R03XCcB29nC70TDzQWIHNGBIdYfiBmvnSW4Fis=;
	b=MXSPkUIB1yzcmF4N/fuJfoDdBa2ne8wbk7LldCeHqS7j1jqh632gJSecX80ILTVrVrn4
	 Lb/WdHNraKz2bKYisSrwYql3kn3wxym0/dbjeZlMYe/Wp0wnXp+oPs5k3BztDyad6M0V7
	 fzfNJHGF1DG124rwJgNiVm0zmf9xhnfWqjQtE8OwxttzxW3CloaGb0KKiuhyRuDDHBNXX
	 wGoz2u+ughhB0CZhrusKyO8jCUx9rMz24Z/VLCtsvCw8ia6xtL6mHcJjFk5haRyUepo6r
	 OD7UWni145yhJ8LmI8yW5IZGwAHMpwX5cEikHp+lrX9n1UDvatzSELRLGKo5GRVjFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SRv/rHwF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8232E606A689
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRv/rHwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D912C1F0092B;
	Wed,  9 Dec 2026 20:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848553;
	bh=Gdch/R03XCcB29nC70TDzQWIHNGBIdYfiBmvnSW4Fis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRv/rHwF1csrY3AxxKLjw91Q6sbci0GfU7XUbxCFLZUTR9duYiBBtSWHEylzRmKXP
	 m0MvxMVWIh7mcWWmidbuSaSMe3fzGbBrGRVyarVqlQhHwJnwIsfysdSf8PmxjnH5iT
	 j69tL9UAehOI33pe31WfWSzujTjbq1p3YwqW30Z3nER3Ek2FRFs3dt17mapDJkk5py
	 EOUB+oPWxz6Q2oi26mRx/rWuhvPB5Y84+dWJv5buoTg6X/NxlKD1956pvDld2EGCz8
	 wnDQp+LHoofScVbvG8nCZSS73l4y4vFqiiqdj9XE7P3kgveI8S0jxcD1URg+bc4NPv
	 Rip27Gop2sLVg==
Message-ID: <sashiko-outbox-259641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 25/33] can: isotp: check the data length of the
 last CF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-26-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-26-mkl@pengutronix.de>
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
Date: Wed, 09 Dec 2026 20:35:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: isotp: commit message claims no Fixes tag despite Fixes
  trailer
--

commit 9cacc009987882f98d76384839e9673d5f361e9d
Author: Oliver Hartkopp <socketcan@hartkopp.net>

> can: isotp: check the data length of the last CF
>
> A CF shorter than LL_DL is only allowed as last CF and therefore has to
> carry all missing bytes of the PDU. But the missing bytes were compared
> with the payload of a full CF. So a short CF without all missing bytes
> was accepted and the reception continued with further CFs.
>
> Drop a short CF when the missing PDU bytes exceed its possible payload
> (cf->len - ae - N_PCI_SZ). Padding is still possible as it only
> increases cf->len. isotp_rcv() ensures cf->len >=3D ae + N_PCI_SZ, so
> the payload size can not underflow.
>
> As only CFs that do not comply with ISO 15765-2 are affected and the
> copied CF data stays within the receive buffer, there is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
> Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-16-9048=
c0f3919d@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Should this commit carry a Fixes tag?  The last paragraph says there is no
Fixes tag, but a Fixes trailer is present right after the author's
Signed-off-by line.

With a Fixes tag, networking commits are queued for stable backporting.  If
backported without commit "can: isotp: drop frames without N_PCI",
cf->len - ae - N_PCI_SZ in isotp_rcv_cf() can go negative and wrap to a
large unsigned value against so->rx.len - so->rx.idx, bypassing the check.

Either drop the Fixes trailer to match the stated rationale, or remove that
paragraph and move Fixes before Signed-off-by if backporting together with
commit "can: isotp: drop frames without N_PCI" is intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D25
