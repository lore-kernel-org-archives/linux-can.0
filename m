Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610838;
	b=SRD8TU6Kay6yeuuqjZaektDf34dVGieUY9TAodPm21MN+KI3AbUY9pr2pa16kFja0yut
	 d5xi3j1hQTgdi3KP6W4onnqyvmD5x4Ef9Bcv8w6p527uSu9x8bY9F7yaQJCwordY2YNci
	 Jp3WY1OSUY3ctyHB8HVXPK7GdR9l2WXQ5THrqgYopKSfYLUQBMRCmVUUA299re3/bMJa2
	 Fg9Dv2EW/q8xosj8ifQOUO1DASi1+7LaOcsjGySAzEWCoEs0U20mjmwJtjh3HXZzw/piz
	 P5J/Rj/asmGjM2lb+JjHYHCyN3UfzWdPQ7GcbowchtrwCbuJab8ferFnM4x0+M6S0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610838;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wy/fVUEEG0LSr9dNaAEqqa/jbZl7vMGjZvYxxrAcnx0=;
	b=uUUA70kLjjjvzqHfIwnRhmAM+H4c9rMM8Uu3xl5Xl0pPZ0Z8g3kEhTR+ssFVeRPvVCcM
	 FG2grgvxvKKmA/pqyf3ey/U7nWD9lhXddVJxt4ifqbmxyotAxGOOsomuxz9aC3oXYAGGS
	 Gu7kvZ8EkOJTMyK2O7C9dSXJfe/mk2ikA7CDH9a7rkdFE/V0sCucsQ2VA2QIYr0+Rw/Lf
	 sigjKx83dvJcfh2cQEeuPs843IpUaRbc6BxAc5qYTJ7J8fip3QXN3pj22hhX22JT+mf6j
	 ohgIguk00FSHF3egf03bZUYACK+t9lJLofZJsujk50H//skLEL7JlQcuKHjIhvFXAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8W0T6Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D4E606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8W0T6Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0861F00936;
	Mon,  7 Dec 2026 02:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610838;
	bh=wy/fVUEEG0LSr9dNaAEqqa/jbZl7vMGjZvYxxrAcnx0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k8W0T6Iu3+MGEml+hRMNkAkQb4wk1a/pOjVgfh5TLwpiU7uqmNa3eSPO52RPjX02u
	 fL1IfXczTe9MbClcVxlRKVpQCcF8sX5ArfP96FGSeMtT9xsj+l0bq46ruEOd3xcL2Q
	 a2B0LWpIdogIjIDD9zq0InRzDDlVXRg5WoGJblxPxAPMuCMkn9i1QdghOI0GBLfPtO
	 riW87KoZWt/ZhnqE9v57NNLmCcC5CoGV7zLsNo9GAOgJsMEzIMnMbj04rfjDrI5phb
	 w0LrIKHMuqCyRaB7ele2ioENK/wWCZhMyHfOSNHoXXE+Ft267kh9VP38zvUS20PN/2
	 YoRBRduryGLCw==
Subject: Re: [PATCH can-next v6 05/24] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:33:57 +0000
Message-ID: <179661083728.3144.605022982037175067@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-5-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-5-9d42c52a90df@hartkopp.net>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message credits the wrong commit for the local options
  buffer.

--

can: isotp: check the CAN_ISOTP_OPTS values before applying them

This patch moves the broadcast flag check in isotp_setsockopt_locked()
so it runs before so->opt is written. An invalid CAN_ISOTP_OPTS
combination is now rejected with -EINVAL and the socket options stay
unchanged. Before, a modified set of options was applied. The check now
uses hweight32() on the ISOTP_ALL_BC_FLAGS bits, so more broadcast
flags can be added later.

> Since commit c781fc329528 ("can: isotp: use a private mutex instead of
> lock_sock()") the option values are copied from user space into a local
> buffer before conf_lock is taken.

[Severity: Low]
Is this the right commit to credit for the local buffer?

The new hweight32() check in isotp_setsockopt_locked() reads opt->flags
from the kernel-side copy passed in as val. Blame on the baseline points
to a different commit for that copy:

  43c973a0887d ("can: raw, isotp: copy socket options outside of lock_sock()")

That commit's message says the option values are copied to kernel memory
before lock_sock(), and that isotp_setsockopt_locked() gets the copied
values directly.

c781fc329528 only replaced lock_sock() with conf_lock. Its own message
says the CAN_ISOTP options were already copied outside the socket lock
since 43c973a0887d.

The words "before conf_lock is taken" are only literally true since
c781fc329528, because conf_lock did not exist before that. But the patch
depends on the local copy being there to check before so->opt changes,
and that came from 43c973a0887d.

Could the paragraph reference 43c973a0887d instead, or mention both
commits?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net
