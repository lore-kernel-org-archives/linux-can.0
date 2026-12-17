Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531412;
	b=YCpR1olHVzcxTotdEmVndMPxa9HUqaYm3Tq/IwAYUwz1NemBkYZp8m1S/EHbB+FJ232u
	 9d4FcBiDXFlKXcKuI7LBQBwLEE7A1vnR68voU+5146qsLfMHkpaeGhjgEuh7nLF1eQDCS
	 QJSMOGd5AzXeC0GhIMCzCJbGbX78QIeXjiPJxvaUyOk8U40rWZ3vqccpyDJnlTnRhvgK4
	 kKufLqfv5grMlA8tGSAZIo53+nC9U7dGOPMicdAMv8wFPkTO4GNrpJ6jo9PQ0uuRCNmLs
	 HSiZXnFVHB+VCUYQMFwCabEcXV2vV9PQIJ3hMnm4HSuVk4YVCwyPK6PDf9hq+06aTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531412;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=m0sZHzwWNbRzsSTXP8BSj9V8iPHZp2Q9tbJMiQ3WUkg=;
	b=3WwVj1wnqt6Q3l9aHSWtmvpdXBL8nXQOjIAggGX1dgJLuN+ug2COyW729M8Z6Y3yfp5G
	 6owlQPI7XrI72taC95rJk6ymvy3r1dF+e15+cXyMMPQan4FVzR7zvzPMtGpUKL+0FRPo1
	 +593PJiIea70p3QfK0s6Aqb4VgvuCwvmGUC0Wn2XXaCmorPw3AqKqEmAZsidFGDD156Yw
	 ho4gCF+i40t6BhCx+jH0m7ysM0HJdb3Hs6lHspYfwvQ3yQ+33R7sQYSbRO/v+JBWXsCFT
	 oaQ7Vcz2qroRgTNH0+jhdb+A1fnUKrD9Y6T4C1NtpfNUYHWkN5fAAqKIBzgRRtNKWvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hp2zxd73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7C9606A31D;
	Thu, 17 Dec 2026 18:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hp2zxd73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE7E1F000DE;
	Thu, 17 Dec 2026 18:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531412;
	bh=m0sZHzwWNbRzsSTXP8BSj9V8iPHZp2Q9tbJMiQ3WUkg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Hp2zxd738p5XmW2po4pUFqJJqdVdSUpR9eMYTDErc09xDUg3AdaUJjse8J1LkJecM
	 w9O45i1PNRd6VDQYSLHzoKKjEE7GWKjMrZkg9qGcf98CvikmcAiBTkPy+tDyXlzZEw
	 IIYXIikgrRRLCvJdnu2MUYoHj+vW9leKGmIxCLLZvKL3/Wob3w8R025f5EmcnBgb60
	 0CeAboiAA7q0yxC5TJT6Af3s6zEzMtywbVPCnhI3cqLRe71QeVrxjO12xQmbr5mYsL
	 YVX6//7Ug+lcRgDBrMPE5G8sk8QK/iBrnFvMSMSHWIO+l3aejrCKJeFz5o89WGxfxZ
	 +N0hj25DUMj8w==
Subject: Re: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off
 restart before closing the device
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:50 +0000
Message-ID: <179753141057.3144.3651399345083771000@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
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

- [Low] The commit message relies on a guard from another patch in the
  series but never says so.

Pre-existing issues:
- [High] Pre-existing at this revision: on bus-off,
  rkcanfd_handle_state_error_int() calls rkcanfd_chip_stop() ->…

--

can: rockchip_canfd: cancel bus-off restart before closing the device

This patch adds a close_candev_cancel_restart_sync() call at the start of
rkcanfd_stop(). Pending bus-off restart work is now cancelled before the
IRQ is freed and the controller is stopped. The cancellation inside
close_candev() stays, and is meant to drain restart work queued late by a
racing bus-off IRQ.

> A bus-off IRQ can pass the scheduling check before close, then queue
> restart work after the early cancellation. The final cancellation after
> free_irq() drains that late work so it cannot survive close.

[Severity: Low]
Is this description complete? The final cancel inside close_candev()
only waits for the late work to finish. The work can still run anywhere
between the new early cancel and that final cancel, for example after
free_irq() and rkcanfd_chip_stop_sync().

The late work does nothing only because of the netif_running() check in
can_restart():

drivers/net/can/dev/dev.c:can_restart() {
    ...
	if (!netif_running(dev))
		return -ENETDOWN;
    ...
}

It also relies on the gate in can_bus_off():

	restart = priv->restart_ms && netif_running(dev);

Both checks come from the earlier patch in this series, "can: dev: check
netif_running() before bus-off recovery".

Without those checks, the late work would call
can_restart()->rkcanfd_set_mode(CAN_MODE_START)->rkcanfd_chip_start() and
rkcanfd_chip_interrupts_enable(). That restarts the controller after
free_irq() and re-arms the timestamp work. pm_runtime_put() then turns
off the clocks while that work still reads registers, which is the
failure this commit is meant to fix.

Could the commit message name this dependency explicitly, rather than
only referring to "the scheduling check"? Could the Cc: stable tag also
carry a "# depends on" note for it? The close_candev_cancel_restart_sync()
helper patch is already marked as a prerequisite.

The netif_running() patch has its own Cc: stable tag, so it will likely
be picked up anyway. Without it, a backport of this patch would still
build but would leave the fix incomplete.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
> index 1cae86973da5a..59a79fe057e66 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-core.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
> @@ -758,6 +758,7 @@ static int rkcanfd_stop(struct net_device *ndev)
>  {
>  	struct rkcanfd_priv *priv = netdev_priv(ndev);
>  
> +	close_candev_cancel_restart_sync(ndev);
>  	netif_stop_queue(ndev);
>  
>  	rkcanfd_chip_interrupts_disable(priv);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. It
showed up while looking at the restart path. Can the bus-off restart
re-initialise the timestamp delayed_work while it is still armed?

On bus-off, rkcanfd_handle_state_error_int() runs in IRQ context and
does:

rkcanfd_handle_state_error_int()
  rkcanfd_chip_stop(priv, CAN_STATE_BUS_OFF)
    rkcanfd_timestamp_stop()
      cancel_delayed_work(&priv->timestamp);

That cancel is not synchronous. If rkcanfd_timestamp_work() is running
on another CPU at that moment, it re-arms itself:

	timecounter_read(&priv->tc);

	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);

The later restart then runs:

rkcanfd_chip_start()
  rkcanfd_timestamp_init()
    INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
  rkcanfd_timestamp_start()
    timecounter_init(&priv->tc, &priv->cc, ktime_get_real_ns());
    schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);

If INIT_DELAYED_WORK() runs on a timer that is still pending and
schedule_delayed_work() follows, can the same timer be added to the
timer wheel twice and corrupt its list? timecounter_init() also races
with timecounter_read() in the work that is still running.

Later patches in this series appear to fix this:

- INIT_DELAYED_WORK() moves to probe time in
  rkcanfd_timestamp_work_init().
- The bus-off path switches to disable_delayed_work(), protected by
  timestamp_active and timestamp_lock.
- rkcanfd_set_mode() calls synchronize_irq() and
  rkcanfd_timestamp_stop_sync() before rkcanfd_chip_start().

The relevant patches are "can: rockchip_canfd: serialize TX with bus-off
and restart", "can: rockchip_canfd: prevent timestamp work from rearming
after bus-off" and "can: rockchip_canfd: serialize timecounter timestamp
conversion".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com
