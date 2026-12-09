Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848550;
	b=02m5RkYmcM9H+y+GVjhk9INnDfF/jsBrU4uFMHuh3ftdXLtf2tpMXUSjf+xXKvUrhdI7
	 3EzBhHzBA9vjIVcnTlpXW6E2ZO5mIjE0nyh3znT13ni547/XSD46qvB3tbdH8EpuzrDq5
	 FpF9k6bsz1Xubz8P3S1+xHpTVQZXLaXlyUD3zkgm0aiLMMorctc/obpt5xV/aXTg6/3G4
	 6cVgbvyqutRAtEk5dMDUuv2cNusD2Kp1p0uCKscNzB3W3OUXKBLDuM5g9yMyS/tVHClZp
	 12tM1n2Xe/QnVe7IzEo2ddEo4syH2HMvnFJzMF1UJkeHj1WuBJnqAfOA8EKedfj1tag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=axX2dSAoP0L7G33p6KfIZ4TXoUWI36rqxK5A4/+mP1U=;
	b=FAzNT/oEQ0ddXBEk7OPjLURjqzql6TiMRNWOi3UNuseTYhdjxpglhKu2XCZccaeTi/6m
	 ljHKqCtbDiHAgUWMmlX1sP9VG1qBk2ZhNWfLIGfvoVa0tAOlYzhnr6AuAptbliwQgLroT
	 FcgqdNZxku66LyXOFz0zGTC64X6DOb9OTrwChtU+nIRti5QRyUTuxXBfFWd8PoNhhbV5L
	 Ln1z67alG8thQDadNkTYH9tD++d9tqu7qOUlJwjbToVPL1fVklvTgVKbTCxrYj+PXCfq+
	 reMQ8L6E+m0Wg70lfe2F+zGn2V/8FHvGQDfjOhKPaFyYm3tOGnFsAYFhkjqpllILBVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgFYAJwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878F3606A68F
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgFYAJwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCBE1F00936;
	Wed,  9 Dec 2026 20:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848550;
	bh=axX2dSAoP0L7G33p6KfIZ4TXoUWI36rqxK5A4/+mP1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgFYAJwLq974Tee/8k+WyczL2WeYCNl1FrNbWQcHFsMUbsyuE6YQNZgX6chvqaGM2
	 RzCZceXUgWtR+22DWC629z/RqQCv+ro40dnwr1Xl18vsk2PIeW3Yaoikd6gNgL0g+E
	 EZF4FDOiEG6icWUvZfEADrcWXhM8aThP74Ivev/cm8sHfwyOY11QSQNLCLiaxCbGaI
	 NC8KRwj3fHYaMWaq/rSzM0kLxlSp7IEGu4qKIDCQ0MoGjgxpaRX5Nw5evbI0WmvAos
	 gmjcZUJOLW/2PwlnbSGkyQA00lbClve4oFgPxv+j+7DuMOmywhnTqIii2r1H7L7C7C
	 vxGnoVNT+HooA==
Message-ID: <sashiko-outbox-259630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 14/33] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-15-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-15-mkl@pengutronix.de>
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
Date: Wed, 09 Dec 2026 20:35:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: isotp: commit message contradicts its own Fixes trailer
--

commit e75ab1dbc3f675b59108caa894be38c94e171862
Author: Oliver Hartkopp <socketcan@hartkopp.net>

> can: isotp: check the CAN_ISOTP_OPTS values before applying them
>
> isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
> before it checks them. When CAN_ISOTP_SF_BROADCAST and
> CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
> removed and the remaining options are applied, although -EINVAL is
> returned to give user feedback on the wrong configuration.
>
> Since commit 43c973a0887d ("can: raw, isotp: copy socket options
> outside of lock_sock()") the option values are copied from user space
> into a local buffer before the lock is taken. Check the broadcast flags
> in this copy and reject an invalid combination before so->opt is
> changed. A rejected setsockopt() now leaves all socket options untouched
> instead of applying a modified set of options or making prioritizations
> of invalid flag combinations.
>
> Use hweight32() to check that only one of the broadcast flags is set, so
> that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
> changing the check.
>
> As this only changes the handling of an invalid flag combination, there
> is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without fl=
ow control")
> Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-5-9048c=
0f3919d@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Should the Fixes: 9f39d36530e5 ("can: isotp: add support for transmission
without flow control") tag be dropped?

The last paragraph explicitly says there is no Fixes tag, yet a Fixes tag
appears below Signed-off-by.  In netdev, a Fixes tag queues the commit for
automated stable backporting, but this change relies on the pre-copied val
buffer from 43c973a0887d ("can: raw, isotp: copy socket options outside of
lock_sock()") and cannot be backported standalone to older stable trees.

If the Fixes tag is intentional, the contradicting sentence should be remov=
ed
and the tag moved above Signed-off-by.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D14
