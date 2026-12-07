Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610839;
	b=YFsJIMVaB6jHAkPMGfFTpcKbQi9uw7cl7SdBq5t8rC+naRrUkkQGoG1a6WkQZcyah3UR
	 IdrONVoXbzGK60mbwrVMbpLFvaTTx8nOxzdGKQSdrPCKh+f6I8qWdu33BcZjZJXEcDciD
	 cUUFBBGyrU4yUU+0VVwWg6drV2yHR2Ri7jFJrQDdcW+J0mNm9VbFzyWUBK/zml0VqzEO4
	 Mu6/gIRKl5fKLLvKk9eDAhNwzsn3/9KoZX0N3W1b0Wu8T804NmKvRRbLHCQylqKmjsZa2
	 tCJDnoYlDJnSMmyX8eCydu944fIempsrOUsgx9YKQLdSPg/VauXTtMtRnHyF0GK5PKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610839;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VsN6av4BjSd9o3BjDehNmiAz8YxAxl7LVIXsi9P3KvM=;
	b=zpykaIpQDT/8mVTQPMmC11X5DURJSPiidLTnq9X10vqiUgqUE8++wf6c5TBH6z5kKmKz
	 +owMmCs2htGwDhlKwyv9zH/gerul3byOvpu33EAr0xpbcOYZfsNAeXOYyImIZlMYbsR4p
	 MW2w+fzbnCynsBCF09z3ON+XUddxr0L4SrPG+5fvUXMfzEvJb7rRZBJIXAI8HAwMLxeiX
	 itn4+uIGygqG0HMPo/dOdDKGabsxkyyBu7GVOIe3+0J2x4bTqeypaoQ0Ja3bpT1i1hhBl
	 mEB93fIgGOTDptLwcC1Fd7JgI9k5eMJDFakEu6pYblBELN08twU5u9Z+lu9KgfzFkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/J/55DY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8012E606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/J/55DY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E141F00936;
	Mon,  7 Dec 2026 02:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610839;
	bh=VsN6av4BjSd9o3BjDehNmiAz8YxAxl7LVIXsi9P3KvM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R/J/55DYYhZgniZnzNmPxhJgUYcmWCZdTN88tOT3JyoIqot+xX0f9OuKL3fdNJvVK
	 YD+9AYxRfzFQUraFBJQt7kSmbaVNyKXmr3B4DD6UWyK+tTpc3+1scqDndsIG4mSSgo
	 CZIjbKK1W8zrpNR7pAs7L26ahks08dUoYlLTCi5gGQVnZ4QmRru6+ac2AkfI12inNQ
	 eiRZFqAvMNeKasU2SppQR/2JzJFs8iWxMDIhmHWo164vEBrbpPiw9qQoBWX5szETS2
	 D+7e/q5yOVbiXoyblyX9wj+wYQ1mgBLC1PR/9AIryAZfySXOFG02OsBgRSUSjnMvtQ
	 yig4Is5/71VSA==
Subject: Re: [PATCH can-next v6 08/24] can: isotp: add N_As timeout monitoring
 for SF/FF/CF
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:33:58 +0000
Message-ID: <179661083831.3144.5031920241554035716@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-8-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-8-9d42c52a90df@hartkopp.net>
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

- [Low] The commit message presents the old behaviour of net/can/isotp.c
  as a defect and carries Reported-by: and Closes: tags, but it neither…

--

can: isotp: add N_As timeout monitoring for SF/FF/CF

With this patch, every SF, FF and CF transmission in net/can/isotp.c is
supervised by the local echo with a 1 s N_As timeout. The FC timeout
(N_Bs) now starts at the FF tx confirmation, not at the FF tx request.
ISOTP_FC_TIMEOUT and ISOTP_ECHO_TIMEOUT are replaced by a single
ISOTP_TIMEOUT of 1 s.

Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/

> The FF with flow control was not supervised at all and the FC timeout
> was started with the transmission request of the FF, so that a delayed
> transmission of the FF shortened the time for the FC of the receiver.

[ ... ]

> Reported-by: Wentian Ye <yewentian395@gmail.com>
> Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>

[Severity: Low]
Is this patch meant to be a fix?

The commit message calls the old behaviour of isotp_sendmsg() a defect.
It also carries Reported-by: and Closes: tags. Yet there is no Fixes:
tag, and no note that this is not a fix.

The old code in isotp_sendmsg() started so->txtimer with
ISOTP_FC_TIMEOUT when the FF was requested for transmission. That
behaviour seems to go back to the original ISO-TP code (e057dd3fc20f).
On a busy bus, or with a low priority CAN ID, it could cause a spurious
-ECOMM.

The other patches in this series state how they should be classified.
"can: isotp: do not send FC.OVFLW in listen mode" has a Fixes: tag and
Cc: stable. Others say "no bug fix" or "there is no Fixes tag" and give
the reason.

The patch also changes user visible timing:

  - the local echo timeout for SF/CF drops from 2 s to 1 s
  - the N_Bs timeout now starts at the FF echo, so after a delayed FF
    transmission it ends later

Could the commit message either add a Fixes: tag or say that this is
not a fix? That would show whether it is meant for net or net-next,
and whether it should go to stable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net
