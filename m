Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850643;
	b=SUPnOdKdBZvxP7xIzhlI+cnuF2RTdozXZcHeOH4PqiIgP8wYZGImra+ktKxzRw5P93m8
	 UQl5UmkaPL9UPQ0bND4u8MBtHC1xIFrkmeT3HLRZPpfbHxYYwa3P0dT/jDCnzSjo1rYqu
	 vH/fBiArtVFWVW+mFEgcr6IRYqNaqOIzNawq1WY1FbPJiPg9vsQzGdaqMRTYHSkUiEbl0
	 7banUQRtnYTDfqXepsShoirONIevfROJXhkuVcXxy+OUfuk5dndhuJ7pRwSyqWqTwJ4qn
	 2MA5YRBh8EHH5IX3/LwwveW7IoeVWCjjNNERVyreonrDdRx/OxJk27JfON3pQxlQDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850643;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WGJ2aL9eISqOOsoHC9A9IrF8+pg2ZOdORtcWHQ3wPsQ=;
	b=IOQjBBoH/cEbdifqsOY6yVOlRzkjhZ2+Ab3WiN+JTRjwNCx6vxORKmKaRQrYOqXCrkQd
	 u/SSHvPUxnRo84nkb78S094FIrBuuZkr5uXEVook9PH3JNSul0f0p3K0WmrEleOfUoD2Y
	 /Zw5b/GK/PB9+hYPjaLwSw38XCXcySZf1eQaAedwZwBcYoC1ITMf29OkuCoMjxThDBDII
	 z7c/wbIelhKPzvtXqCRPjKrJgy37FZOCuP87W3Qk9YO1Vn2e8cXUduoMCmaip3WatMtqi
	 XGrV53SI5iypBZI+P7UNCYRiIo6qhAfBQ7Gus7u16UqeuD9/NwdgxBszsivhjAU45Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4x26s18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDA9606A32E;
	Wed,  9 Dec 2026 21:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4x26s18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE3A1F00936;
	Wed,  9 Dec 2026 21:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850642;
	bh=WGJ2aL9eISqOOsoHC9A9IrF8+pg2ZOdORtcWHQ3wPsQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C4x26s18PqG4GB4FOV//7GOWDK4DfPAgAIJENL5NskuL39ECLVIWTDpx9R2SNHPF4
	 Hkil6+YmHq97ouVvFfCvbakYb5SsSNdpK14RZgMvZtsq60WqCQpmgrH/8RpZqb+oAH
	 +8h2BX8CkbwfWAWCMgGuQUDnOdu8tNYieYC8c3msWaPgQWIyr1fv19p5EDRQpnAGvw
	 05ZQH9IF4Rj/P7huGBGnJ2Azac20efpYPAJC174YnV4VQymtduamLZagnNPCHmYqlJ
	 zWKS2ew5Tu0Del/IWsG6bs9/8IetPOJNZGRLDlroKIStG3yfh6irFD+FU5qiqxwmJc
	 FHXKeD2vrvrzg==
Subject: Re: [PATCH net-next 04/33] selftests: can: add J1939 socket option
 and metadata tests
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:41 +0000
Message-ID: <179685064180.3148.16906443981724477028@kernel.org>
In-Reply-To: <20261208203310.3507667-5-mkl@pengutronix.de>
References: <20261208203310.3507667-5-mkl@pengutronix.de>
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

- [Low] The new tests errqueue_tx_completion, getsockopt_promisc and
  getsockopt_errqueue only pass on kernels that have commit f8308e0e3715…

--

selftests: can: add J1939 socket option and metadata tests

This adds a J1939 selftest for socket options and send metadata. It checks
the send priority on the wire via a CAN_RAW peer and reads option values
back with getsockopt. It also covers SO_J1939_FILTER, unconnected sendto(),
a wrong-family bind() and the SO_J1939_ERRQUEUE TX-completion ACK.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-4-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/testing/selftests/net/can/j1939_helpers.c
> index 593456f86e5c7..43d3a72d2f612 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.c
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -493,6 +493,65 @@ bool recv_cm_cmd_ok(int raw, uint8_t want_pf, uint8_t want_da, uint8_t want_sa,
>  	return frame->data[J1939_CM_CMD_OFF] == want_cmd;
>  }
>  
> +bool j1939_set_flag_ok(int s, int optname, int val)
> +{
> +	return setsockopt(s, SOL_CAN_J1939, optname, &val, sizeof(val)) == 0;
> +}
> +
> +bool errqueue_enable_ack_ok(int s)
> +{
> +	int tstamp_flags = SOF_TIMESTAMPING_TX_ACK;
> +
> +	if (!j1939_set_flag_ok(s, SO_J1939_ERRQUEUE, 1))
> +		return false;

[Severity: Low]

This isn't a bug in the code, but j1939_set_flag_ok() treats setsockopt()
as successful only when it returns exactly 0. sockopt_roundtrip() in
test_j1939_opts.c uses the same check:

	set_ok = !setsockopt(s, SOL_CAN_J1939, optname, &val,
			     sizeof(val));
	if (!set_ok)
		return -1;

That check only holds on kernels that have commit f8308e0e3715 ("can:
j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()").

Before that fix, j1939_sk_setsockopt_flag() in net/can/j1939/socket.c
returned the user value tmp. j1939_sk_setsockopt() passes that value back
unchanged for both SO_J1939_PROMISC and SO_J1939_ERRQUEUE, so setting
either flag to 1 makes setsockopt() return 1.

On such a kernel, errqueue_tx_completion fails at its first
ASSERT_TRUE(errqueue_enable_ack_ok(...)). getsockopt_promisc and
getsockopt_errqueue also fail, because sockopt_roundtrip(..., 1) returns
-1.

The commit message only says:

    [mkl: j1939_set_flag_ok(): remove workaround for fixed j1939 stack bug]

Could this note name f8308e0e3715? Then anyone running this selftest on an
older kernel, or backporting it, can tell that these three failures come
from a missing kernel fix and not from a broken test.

> +
> +	return !setsockopt(s, SOL_SOCKET, SO_TIMESTAMPING, &tstamp_flags,
> +			   sizeof(tstamp_flags));
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de
