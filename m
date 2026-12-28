Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454371;
	b=AohnMWwLNVlxwu2quW9QolopKHh3BFIp0g+gbOK3Eu2Hb0W8SuXIFGW5R9S0cxBSuz/M
	 Fd8DaVp6GU65gJQ5KgA668tFUts/FiF7ozcIZbdb7151n/j6kRonwFmwZCJDpudtuvzMc
	 vqycRxvHsDh/no2ZCP7HWiyzwb1RMFlu4+kqWkziYhlueMDBc1Vz9tNxWdyN+5xOyu0/U
	 YYy59+dhtCty7Yrh6lQ8CiBz8Y366ft9L+/jbKoN8XVPZ0Gf3eO6BM81kqHpCc9kgqspX
	 ehYEb23J0Y3n6yx5tzyESiOOmGhFGJeQLpSBrSQjDTT340lk87pi/SxhNM1+dUG0AJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454371;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ts1NBQpI/lL96Y6Rypf+Z4ydt0AQ1jYcTSuMW1rpcjA=;
	b=Tjdrs8/SwpbG8BNOrOxaa4UjGK6CuQbj63vU5VFWRFyBJd4TH+7CuyaWrAf/o5SB3Oj7
	 dXIVSf5doZgaWOfgW+8fLroyNp/vVSYi4uuhH1gBfg2A0ZWdIiB7g/28LUOp3mdD/I2ip
	 kVZ/gdxlwTPkISlPbztqbtyv2X1kM09arPyCUPC5L2B6p50/ndz+/0Vf4uW4WmnuaM1yr
	 ChtSiShG3EbCxKrTI8MJ/OR/EeRq8b2UlYI2TrGcs5emWZQ2Gqm4R4AF1xP4qUN96t+aP
	 OryuS0JtP8Oq1GXwiEllyEA95N/wIxFcFtbYJuRdyKjQWjYmeHyFYU1rreJeoAJUDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aG/zaGU4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D610C606A682;
	Mon, 28 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG/zaGU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41D41F000E8;
	Mon, 28 Dec 2026 10:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454371;
	bh=Ts1NBQpI/lL96Y6Rypf+Z4ydt0AQ1jYcTSuMW1rpcjA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aG/zaGU4pL8m4f3o/SGxFqgGN4VxFL8a2mIStuNXvWRo4oNXLR8BA56q+gaQilsYA
	 TR2OFS8ri59wZ3u+NtfYAW4+EU3wc8NZnBMFFKqIGriExrrymStKn6bLKRZs48ymEk
	 E8mx7HHJXOlrZzUNdGMGRRGWtNK/YMd5PG/bKlCi0uRGQduLZ/3ccddpKCJceMuLO9
	 BbEr7WsPUpY+iF+4QoXejFzZ09aGwljRTlDkwOg9g0HlF81uM1bm5ZKH6r0S41bqry
	 3zndkPDre1yq+YPddxePW578pQ4qJ1KbXH6IRmy1y0SQ2oTxPMjCcbYr640v4CThH6
	 NQPyOFOrBMtpQ==
Subject: Re: [PATCH can v4 3/3] can: gw: document CGW_FLAGS_CAN_IIF_TX_OK
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Mon, 28 Dec 2026 10:39:30 +0000
Message-ID: <179845437051.3130.2933305664925447858@kernel.org>
In-Reply-To: <20261226213526.238269-4-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-4-benjamin.aregger@kognetwork.ch>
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

- [Low] The new CGW_FLAGS_CAN_IIF_TX_OK text in
  include/uapi/linux/can/gw.h says that without the flag "the rule skips…

--

can: gw: document CGW_FLAGS_CAN_IIF_TX_OK

This commit documents the CGW_FLAGS_CAN_IIF_TX_OK flag in the can-gw uapi
header, including that routing loops across network namespaces are not
detected. It also updates the comment in vxcan_xmit() to name every field
that is changed in the copied skb extension.

> diff --git a/include/uapi/linux/can/gw.h b/include/uapi/linux/can/gw.h
> index e4f0957554f37..bfbbea179348a 100644
> --- a/include/uapi/linux/can/gw.h
> +++ b/include/uapi/linux/can/gw.h
> @@ -177,6 +177,14 @@ enum {
>   * load time of the can-gw module). This value is used to reduce the number of
>   * possible hops for this gateway rule to a value smaller then max_hops.
>   *
> + * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
> + * Allow sending a CAN frame back to its incoming interface, the first one
> + * it appeared on since it last entered this network namespace. Without this
> + * flag the rule skips such frames without counting them, and a rule with the
> + * same source and destination interface is rejected. A frame that enters

[Severity: Low]
This isn't a functional problem, but is "skips such frames without counting
them" accurate for all of these frames?

In can_can_gw_rcv(), two counted checks run before the can_iif check:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (csx->can_gw_hops >= max_hops) {
		/* indicate deleted frames due to misconfiguration */
		atomic_inc(&gwj->deleted_frames);
		return;
	}

	if (!(gwj->dst.dev->flags & IFF_UP)) {
		atomic_inc(&gwj->dropped_frames);
		return;
	}

	/* is sending the skb back to the incoming interface not allowed? */
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;
    ...
}

For example, take the default max_hops of 1 (CGW_DEFAULT_HOPS) and these two
rules:

  can0 -> can1 with CGW_FLAGS_CAN_ECHO
  can1 -> can0 without CGW_FLAGS_CAN_IIF_TX_OK

A frame received on can0 is sent on can1 with can_gw_hops = 1 and can_iif
still set to can0. Its echo on can1 then matches the second rule, whose
destination is the incoming interface of the frame.

Wouldn't that frame hit the max_hops check first and be counted in
deleted_frames, which cgw_put_job() reports to userspace as CGW_DELETED? If
hops remain but the destination is down, it would be counted in
dropped_frames instead.

The hop limit check also doesn't look at the flag, so setting
CGW_FLAGS_CAN_IIF_TX_OK alone would not get the frame in this example sent
back to can0.

Could the text say something like "skips such frames without counting them,
unless the hop limit is reached or the destination is down", and also note
that max_hops applies regardless of the flag?

> + * another namespace via vxcan starts there with a new incoming interface and
> + * hop counter. Routing loops across namespaces are therefore not detected.
> + *

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226213526.238269-1-benjamin.aregger%40kognetwork.ch
