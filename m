Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665335;
	b=ZKRvDdngoreDDnNIFqg7Ej8Vcq8bQC1b8C9yhAryoZKhE16qHQr/sVxoSOTbYH0bmE/V
	 /BuaKZMWJjSg4ZAuvXe2C6580I12r+4Hy+V2gJs/hd0NrgHpvKdzVWIsTlpr0Esq58BjH
	 X9PD6NrsYeaB3Y/AsEkeBbDlcJQEmXaPSNdDZzc0Ws6EbLwSiDi6+TxC92su58EgpohtX
	 8/GBwgrwTjILTTSmVQjyaIemR6dcdRpi2jL/JIlbWzHxiOyP+2whbcoHvsZ4DeOVikxl4
	 ewOO5jawQub5LkWMq000JETeSMzS1OWYPvYncg5llGc286vaxC0KXl8EBMtHrtleigA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665335;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AU9sp/XOr0PPwrXwLRnuKwOafo18slNgb9dULnjSpLc=;
	b=ai75wlGVmhfbo0DS04NZr2oqU5nLRJjX8seug9elgoiiNmAfO0YYfOEPefHnlKd5H0OU
	 y2n18Q7UAv2bIl01XLqOuobGOHbPg+p5sBv6akfQuuH+kxY18g/B7IQrtpAn26nQeU/pc
	 9880G8/VMD7wI+pInv3CYYCKXNYQeac755pryZ+53dJZdD5uqRdIhYR/G1KtpaffULQAI
	 JWyFE2Fkr0dH/2nONyO0D8taIbuCUean00L21xvSeCg5MhCFVjrLBspQffNikddB60/rC
	 a1fc72fU5g5fH9/8DEfhMvWvySZhQkrMBf9Lr/CI/PeRVd3hbVQiN9Ofwwu143uQx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr5s4f+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52972606A31D;
	Mon,  7 Dec 2026 17:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr5s4f+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904051F00936;
	Mon,  7 Dec 2026 17:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665335;
	bh=AU9sp/XOr0PPwrXwLRnuKwOafo18slNgb9dULnjSpLc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tr5s4f+cnk0vOl9FA6WZA3egOtGPb2rRDgmFjbWKJdjf5O+0CAh+dJYaAL8zkAkUl
	 HrGl2Yl9umiXPD5uH+zUx+jviXXjxPD5BWl8P4SNv12h9oDAFk7PFWU59EwZuvlFft
	 sD3IuQTR8rirktk81I67fyQYEsICtK1on2Oo+ozwlyfhX5/qpOI4b1lxtRQsIVAGF0
	 KCgPpx/EUZVfvSnq/VdcZZD5NOopr0hVXKSnbiams1kMV4trSZQ9p1twtNCxEYf4sA
	 frZK4e83exrK3yuMpT6Thrp9cGL/X97kfBu8xHJExXvi3tJd+LsjR+ppyw/wyvTLta
	 IWHHTYDK/YziQ==
Subject: Re: [PATCH net-next 04/24] selftests: can: add J1939 socket option
 and metadata tests
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, o.rempel@pengutronix.de
Date: Mon, 07 Dec 2026 17:42:14 +0000
Message-ID: <179666533409.3148.224274079556100993@kernel.org>
In-Reply-To: <20261206173931.2992820-5-mkl@pengutronix.de>
References: <20261206173931.2992820-5-mkl@pengutronix.de>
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

- [Low] The new helper j1939_set_flag_ok() and its comment describe a
  kernel bug that this tree no longer has.

--

selftests: can: add J1939 socket option and metadata tests

This adds a J1939 selftest for SO_J1939_SEND_PRIO, which is checked on the
wire through a CAN_RAW peer. It also covers the SO_J1939_FILTER PGN
whitelist, unconnected sendto(), a bind() with the wrong address family,
the SO_J1939_ERRQUEUE TX-completion ACK, and getsockopt() round-trips of
the option values.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-4-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/testing/selftests/net/can/j1939_helpers.c
> index 1045575a8a4ef..c705a89577760 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.c
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -503,6 +503,65 @@ bool recv_cm_cmd_ok(int raw, uint8_t want_pf, uint8_t want_da, uint8_t want_sa,
>  	return frame->data[J1939_CM_CMD_OFF] == want_cmd;
>  }
>  
> +bool j1939_set_flag_ok(int s, int optname, int val)
> +{
> +	return setsockopt(s, SOL_CAN_J1939, optname, &val, sizeof(val)) >= 0;
> +}

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.h b/tools/testing/selftests/net/can/j1939_helpers.h
> index 0235d8ce2a8e7..bc4ffeea06c4a 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.h
> +++ b/tools/testing/selftests/net/can/j1939_helpers.h

[ ... ]

> @@ -279,6 +281,30 @@ bool recv_for_peer_ok(int raw, uint8_t want_pf, uint8_t want_da,
>  bool recv_cm_cmd_ok(int raw, uint8_t want_pf, uint8_t want_da, uint8_t want_sa,
>  		    struct can_frame *frame, int timeout_ms, uint8_t want_cmd);
>  
> +/*
> + * Set the J1939 flag option optname (SO_J1939_PROMISC or SO_J1939_ERRQUEUE)
> + * to val. A stack bug makes setsockopt() return val instead of 0 on success
> + * (j1939_sk_setsockopt_flag()), so any value >= 0 counts as success.
> + */
> +bool j1939_set_flag_ok(int s, int optname, int val);

[Severity: Low]
Is this comment still accurate? In this tree, j1939_sk_setsockopt_flag()
already returns 0 on success:

net/can/j1939/socket.c:j1939_sk_setsockopt_flag() {
    ...
	release_sock(&jsk->sk);
	return 0;
}

That change came from commit f8308e0e3715 ("can: j1939: return 0 instead
of user value in j1939_sk_setsockopt_flag()").

j1939_set_flag_ok() accepts any setsockopt() return value >= 0. In
test_j1939_opts.c, sockopt_roundtrip() requires an exact 0 only for
SO_J1939_SEND_PRIO. The flag options go through j1939_set_flag_ok().

Suppose setsockopt(SO_J1939_PROMISC, 1) or setsockopt(SO_J1939_ERRQUEUE, 1)
started returning 1 again. Wouldn't getsockopt_promisc,
getsockopt_errqueue, errqueue_enable_ack_ok() and the later promisc_effect
test all still pass?

The comment and the check are still the same at the end of the series.

Could the helper check for == 0 instead? If the loose check is meant for
older or stable kernels that lack the fix, could the comment name
f8308e0e3715 and say the bug is fixed upstream?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206173931.2992820-2-mkl%40pengutronix.de
