Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610844;
	b=y5f7pEdXisvvnJ4n8+AxLqpc/2XSOTvVLegG6EatfeFB4+7psczCNIjKBwiOLi47x7h/
	 e0ThwajjrtjV1IXNGvjAAXdqiVDpRtl+7jBv5T6VWkNzk5r3wvmm+2/qZjpFkJr3J/Ytw
	 3YhwWF2L7EBo7kIAiWJdv6TKBillrWf1adm8aQ7yu7WaP5lML2Oe9tYJEg8H3ayPTOhnY
	 MN0Nx1PfJy9NQ/OFjLE8MAYd2h8BdL6qj6C9tBKv5KyvP2Z1hlc4uQvGbmKj4L8c7wEHB
	 of1BNCKinOtrW4YvrFewyhjgsWuoFDLq0P4UJEM/fToCysmoPsC6hIhL9LLsA3LMffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610844;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9akp6rkQ2qWo+LM17EA+LzekFd2e11/l6dyAkH29LUw=;
	b=gnuYtAzycz/Z5EXuBZHoFMZa91RV2x+bl9zfYNT1YxTAmvzPQVn1bFE5xb5xmVN9ED4D
	 D5tsh3w5XIwnWvOnM/yzLQmj3WJkrAo+t0GBMKO9owXT2Aig69TK8qdOn53BZxCaQ7zCR
	 A0ltqaZVXQlI+YgG07vwM4V8RBIo97m6i/X9FUepJwbl3IL7xHJDqw1PgtvOp0oBRHUmQ
	 ePjShs821wtdXdOddKcJLmqaOPWp8F66OUI5+RrtxSx1N1beb2NAY6fOgujegTftQIv7P
	 4EP1nKry92Ka3wfatA472+W+Q6akwVpFksKBfbZtZTkYxxcKCEn8vXFecDHUnOljVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNDI1iTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490B7606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNDI1iTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65851F00936;
	Mon,  7 Dec 2026 02:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610844;
	bh=9akp6rkQ2qWo+LM17EA+LzekFd2e11/l6dyAkH29LUw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VNDI1iTvXjaDyvabO972uq0FxIat2892eBT4eNR65PjAH9jKodH2WqoqjSycxl2P/
	 mSziNXFFSDvkokvedAEZU2V/MYRUFXXP4M4jsKyKC4+FhLUjnbtfanPwO673a0SXwZ
	 lj/evS0sVRJ91NaZs5ZLPTd1Kclsz02NJEGID7DE6hJB7ETqh9FHsyu1ylPW0hN52U
	 grInN1Fd6rLT8Re5+mnq1R5CTbUtjWlPAkBJQi9sYMEobgJLHWidmMvKw2v1XbLrct
	 I6IF1eYUXDOcXZ9HaxYvPGS8Nfi5wfsyb9gdXuWl6ZrP7ypSiTkfoKM59uVlbSxKwg
	 qasD/EGaTpOKA==
Subject: Re: [PATCH can-next v6 18/24] can: isotp: rename rx_lock as it has
 become state machine lock
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:34:03 +0000
Message-ID: <179661084339.3144.5942341248642588441@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-18-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-18-9d42c52a90df@hartkopp.net>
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

- [Low] The commit message's new description of sm_lock does not match
  the code, and the field comment it keeps is misleading.

--

can: isotp: rename rx_lock as it has become state machine lock

This commit renames rx_lock in struct isotp_sock to sm_lock and updates
all its users. The lock now serializes the rx path with the transfer
claim in isotp_sendmsg(), with isotp_rcv_echo() and with the tx shutdown
in isotp_release(). The comment in isotp_rcv() is updated to match.

> The timer callbacks run without sm_lock, as the timers are cancelled
> under sm_lock. Their state changes are limited to the timeouts to
> ISOTP_IDLE.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index ef57200bba8fd..6dcac294d8914 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -182,7 +182,7 @@ struct isotp_sock {
>  	struct tpcon rx, tx;
>  	struct list_head notifier;
>  	wait_queue_head_t wait;
> -	spinlock_t rx_lock; /* protect single thread state machine */
> +	spinlock_t sm_lock; /* protect single thread state machine */

[Severity: Low]

Is the commit message paragraph quoted above accurate for all of the
timer callbacks?

isotp_rx_timer_handler() and isotp_tx_timeout() (used by txtimer and
echotimer) do only time out to ISOTP_IDLE. isotp_txfr_timer_handler()
does more than that, and it runs without sm_lock:

net/can/isotp.c:isotp_txfr_timer_handler() {
    ...
	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
		      HRTIMER_MODE_REL_SOFT);

	/* cfecho should be consumed by isotp_rcv_echo() here */
	if (READ_ONCE(so->tx.state) == ISOTP_SENDING && !READ_ONCE(so->cfecho))
		isotp_send_cframe(so);
    ...
}

isotp_send_cframe() does the following:

  - advances so->tx.idx through isotp_fill_dataframe()
  - increments so->tx.sn and so->tx.bs
  - writes so->cfecho
  - calls can_send()

Its own comment already says this path is lock-free:

	/* zero'ed by init/isotp_rcv_echo(); reached lock-free via
	 * isotp_txfr_timer_handler() too, so use READ_ONCE()/WRITE_ONCE()
	 */

isotp_rcv_echo() reads and writes the same tx.idx, tx.bs and cfecho
fields while holding sm_lock.

The statement "the timers are cancelled under sm_lock" also leaves out
isotp_release(). It cancels all four timers after synchronize_rcu(),
without sm_lock held:

	synchronize_rcu();

	hrtimer_cancel(&so->txfrtimer);
	hrtimer_cancel(&so->txtimer);
	hrtimer_cancel(&so->echotimer);
	hrtimer_cancel(&so->rxtimer);

No actual race was found here. The txfrtimer path is safe because of the
order in which the state machine hands off control, not because of
sm_lock. isotp_sendmsg() cancels txfrtimer under sm_lock before it sets
ISOTP_SENDING, and txfrtimer is only armed from isotp_rcv_echo() in
ISOTP_SENDING.

Could the commit message mention the txfrtimer exception?

The field comment also seems worth adjusting. With the new state machine
lock name, the kept comment reads as if every state machine change is
serialized by sm_lock, and the txfrtimer path shows that is not true.
The field comment and the lock-free txfrtimer path are both unchanged at
the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net
