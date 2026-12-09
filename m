Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787168;
	b=bhBfC5B42Xl67slLjiIg/C4DpEPEEq7Yf5BYC+kSWUSoporyPlUDNd+O8YHFQQ4Che+q
	 7BwX4v3qzKALkRGjLLbmEBM4yDaktGBkOjVcbhb3rg30cfK5eu6pCzuOsF/jUBTqQiN/I
	 fFKfVmJjyMQ1Y+glYIKZ3IXcx7s4EfRdCVoM3iLaBQfgG/liMsR9YIDlVd1uRcztEVlA1
	 nPBvJRbzRrzMXWqVtJC7PRpX97Wm2wskik/baX08eXxEqprMo1BuLbtfHvpxJDNqYzmL1
	 LSPnO7KHiSMgkqcA5JNv7TuYPVIFGjMivxw3XssPIc7LfDKcczKDnCcqDhdkLrMPkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787168;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1OGvdzJ0JjM18B/2tDY7Zfq2tpKA4FlL7ddwluQoOaY=;
	b=gDWZdFqU9bvTdRaGjueMw/dcRYzdRXT+uXvRt4xYB4UKh4LVljGWP6/I1/yD66uP6OqM
	 i9dn6M1o/Jjj51fUFai2u95FovQ6ZA4YUL/as7Rj9Kb5DjqKJcXEaWRHTqjpfqSrjHclT
	 nqR4PgZhmXP7961f1VczGXw1/rliKcFC/hmCtwOkkaflCbDygpcPEiyGoux1ukJHPmsH6
	 ++y70dL5uPNCY71L9xFThJeU87v8U0FQCrqi7B+N0n44/z3P4TXPOxYhVs+DZdTLFikWU
	 5cPP/MQiFRnnY2O3JKZiQvetnw5rKdAofr/tuL0aTVPXGzJ3pvPJjhLWFugdxIYxl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gHCWG/UK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACF6606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHCWG/UK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02F621F00936;
	Wed,  9 Dec 2026 03:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787168;
	bh=1OGvdzJ0JjM18B/2tDY7Zfq2tpKA4FlL7ddwluQoOaY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gHCWG/UKHXz7VTZtctRqMJe9P9iURwZ9Z3YE6wvsbsdUsV3ZlM+I7bfuTcxrpXoiN
	 0H5edZ/gfAoBvluvtzJvXe2+ds8lkZ3AENrLJmF3ew6jMmFrtGog1rxLnwetYIJsED
	 23K4bY79a8tKXG8jLF48eXkdTkl39u6ah2+eJ2wAmnkuOJtAxzMzrTqzLohWZtzekz
	 HX46yo0z3Iu7ycC9SxCZ6CGKjhiHKlgP/gcyzkn2r9+4UHBDv8c2vLrvg3H3aZ+us4
	 y4U7QMLhxt5GaosncJNEhBqE7bmqFOGQm2YgLBh0/vJB5EYwxcr11yqxErUmV+BRg3
	 PcvDMHqOrYshA==
Subject: Re: [PATCH can-next v7 18/24] can: isotp: rename rx_lock as it has
 become state machine lock
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:47 +0000
Message-ID: <179678716759.3144.6929263796911932901@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-18-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-18-7f0eff3b5354@hartkopp.net>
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

- [Low] The commit message's reason why the hrtimer callbacks can run
  without so->sm_lock leaves out what the callbacks actually do.

--

can: isotp: rename rx_lock as it has become state machine lock

This patch renames so->rx_lock to so->sm_lock. The lock now also
serializes the claim of a transfer in isotp_sendmsg(), the local echo
handling in isotp_rcv_echo() and the tx shutdown in isotp_release(). The
comment in isotp_rcv() is updated to match, and the commit message
explains why the hrtimer callbacks can run without the lock.

> The timer callbacks run without sm_lock. The timeout handlers only
> change the state to ISOTP_IDLE. The txfrtimer handler only sends the
> next CF in ISOTP_SENDING, and the txfrtimer is cancelled under sm_lock
> before a new transfer is claimed.

[Severity: Low]
This isn't a bug, but does this paragraph fully describe what the
callbacks do without the lock?

isotp_txfr_timer_handler() in net/can/isotp.c re-arms echotimer every
time it runs, whatever the value of tx.state. Only after that does it
check for ISOTP_SENDING:

net/can/isotp.c:isotp_txfr_timer_handler() {
    ...
	/* start echo timeout handling and cover below protocol error */
	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
		      HRTIMER_MODE_REL_SOFT);

	/* cfecho should be consumed by isotp_rcv_echo() here */
	if (READ_ONCE(so->tx.state) == ISOTP_SENDING && !READ_ONCE(so->cfecho))
		isotp_send_cframe(so);
    ...
}

Because of this lock-free re-arm, isotp_sendmsg() has to cancel
txfrtimer before txtimer and echotimer:

	/* txfrtimer's callback re-arms echotimer lock-free: drain it first */
	hrtimer_cancel(&so->txfrtimer);
	hrtimer_cancel(&so->txtimer);
	hrtimer_cancel(&so->echotimer);

The timeout handlers also do more than change the state to ISOTP_IDLE.
Without the lock, isotp_tx_timeout() also:

- writes the tx_result slot through isotp_set_tx_result()
- sets sk->sk_err = ECOMM
- calls sk_error_report() and wake_up_interruptible()

isotp_rx_timer_handler() sets sk->sk_err = ETIMEDOUT and calls
sk_error_report() before it resets rx.state.

The code itself looks fine. The cancel order in isotp_sendmsg() drains
the echotimer re-arm, and an echotimer that fires in IDLE returns
HRTIMER_NORESTART right away.

Could the commit message mention the unconditional echotimer re-arm in
the txfrtimer callback, and the other lock-free side effects of the
timeout handlers?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net
