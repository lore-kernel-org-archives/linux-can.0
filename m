Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850645;
	b=QS5Gycinv68XNUQH3OpufD3vpxl6zcpmBTVp19+QY4paFccdlkmiVjeIu5Ds7oE8dU9g
	 OfcIJV9wNUSfZVzdMinhBbuakcc6TkruBoHx//k9AxUb5wirrbAhp988DQL6jw8wM9N+0
	 LSqXSPu3ZPMPGMDzAnVMB52rO8ahAhxa+GSTKsnLoKxCRrpmLK9ESanG66Fm4fH8oQKC1
	 nLqCd94ptrkpoWHOZMqPqImAf9zH7+u2HkSyIPbIER6AqgN6vyD62vz16MLe2NN5YWbx9
	 V2RVEtTSXrjyvPUlYMGZfTX5p3VAlqHaHsQ00rAnRxg8lzq7BfNKMdIYjXaovMuFFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850645;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J/r/n54PUPQSz6XcLBQPUdJUV6Lj8f+b84xZprPRxWk=;
	b=P3F+T1vUoxLBStuwFDD08k3N9stP2Me6LrwyIczxXNXYG6Pq+4fM7RTDzkG6gelBfo+c
	 bFycupCjg2lLwNBCWKaWBtTlPnl5AHnM5dC8KW60IlqGtbCMIygI7zgJl0tTXVifl5Xaa
	 EviGgUgnigHz38Hf11ClzBeUgtnAJmOxAstszO4QEY12Bf8nKHhitR3b2L/8iyEgPPcuA
	 v20+5dRiZqZvF7c2007zht+KL/7tabDEpmShvoIDE+VqGebihzHrC1jXdgyvaq/dGA5SE
	 i561H5rAmnQi+Ipl86SQ5oxiamL18BFLLdCdUXlPY8LrQm+PNVqWCxGwxgJI7pMWFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2fDCwR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2666606A323;
	Wed,  9 Dec 2026 21:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2fDCwR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F9331F0092B;
	Wed,  9 Dec 2026 21:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850644;
	bh=J/r/n54PUPQSz6XcLBQPUdJUV6Lj8f+b84xZprPRxWk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V2fDCwR1GbsTtDYjMwpQR4fV2E6FzpqAXuXcx228ROeXkZqlxToUNB6vxZFXbLneN
	 5/Z3aO0XnbE0/Ab7ObVPwbFlObBaDd0IPnAQ/IgIZ0n8z7jlnGcnxjpbtcoiOjAygA
	 tgxul76ex3bxmZfZws5baGlzLIOxa0QLgcXyfRQmUVIfTcG+LkgyqqNOql9gfRpetM
	 bgW5bRpKiZ0dGAX7/0w4xjQFdzQSx5hqYKstSJ+fp4pQ3B1ltbNlruhqkfzy59TO9A
	 1S8THCpFKy6SuTHkFhHKK5mfEkDCX7uZLuy1YHajx2+qzgBEfO3z/leiXqmaKwqVss
	 YqsxZXZ6pT92g==
Subject: Re: [PATCH net-next 15/33] can: isotp: add the frame transmission
 time to the CF broadcast gap
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:43 +0000
Message-ID: <179685064385.3148.13209647154390905720@kernel.org>
In-Reply-To: <20261208203310.3507667-16-mkl@pengutronix.de>
References: <20261208203310.3507667-16-mkl@pengutronix.de>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message of "can: isotp: add the frame transmission
  time to the CF broadcast gap" contradicts its own trailer tags twice.

--

can: isotp: add the frame transmission time to the CF broadcast gap

This commit adds the frame transmission time (frame_txtime) to the
consecutive frame gap in CAN_ISOTP_CF_BROADCAST mode when
CAN_ISOTP_FORCE_TXSTMIN is set, so that it matches the flow control mode.
It also corrects the documented unit of the CAN_ISOTP_TX_STMIN and
CAN_ISOTP_RX_STMIN socket options in iso15765-2.rst from microseconds to
nanoseconds.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-6-9048c0f3919d@hartkopp.net

> This aligns the CF gap of the CAN_ISOTP_CF_BROADCAST mode with the
> ISO 15765-2 behaviour and is no bug fix.

[ ... ]

> As the uAPI header isotp.h has always documented the stmin values in
> nanoseconds, there is no Fixes tag for the documentation.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without flow control")
> Fixes: 67711e04254c ("Documentation: networking: document ISO 15765-2")

[Severity: Medium]
Do these two Fixes tags contradict the commit message body?

The body says the CF broadcast change "is no bug fix", but the trailer
has a Fixes tag for 9f39d36530e5.

The body also says "there is no Fixes tag for the documentation", but the
trailer has a Fixes tag for 67711e04254c. That is the commit that added
iso15765-2.rst.

Stable tooling uses Fixes tags to pick backport candidates. The change in
isotp_sendmsg() alters timing that users can see on sockets that use
CAN_ISOTP_CF_BROADCAST together with CAN_ISOTP_FORCE_TXSTMIN:

    so->tx_gap = ktime_set(0, so->frame_txtime);
    if (so->opt.flags & CAN_ISOTP_FORCE_TXSTMIN)
        so->tx_gap = ktime_add_ns(so->tx_gap,
                                  so->force_tx_stmin);

Before this patch the gap was force_tx_stmin. Now it is frame_txtime plus
force_tx_stmin. With the default CAN_ISOTP_DEFAULT_FRAME_TXTIME set in
isotp_init(), each consecutive frame gap gets 50 us longer unless
CAN_ISOTP_FRAME_TXTIME_ZERO is used.

The Fixes tags also come after the author's Signed-off-by. They would
normally go before it.

If this change is not meant for stable, should the Fixes tags be dropped?
If it is meant for stable, could the body explain why a backport is
wanted?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de
