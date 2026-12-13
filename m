Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131573;
	b=cDxUrb6CbYXqIGSaZXfjkFjSY1dWe8I0AkYi16TSKAdpmecb+xUVVgdoQ6eTGSN34rDX
	 zIFP7ZVooZFYDffQmGhLxZmrHJkwgD+3b0ExFDraVxBvFhfx4FimXDVc2Igsho60k8eFW
	 8f4xtPfmJwUrtv/nndJSibHg6mIuodzFZR5cyipYs4iBzfdxp6Uen/aGiSgKymfgfYGOS
	 pgo4/gnCKfKaWebRYKNZDAB8m1XpYcu4o6RqZ7s8WQF4aT/uPYXdVTWm5IKZsl/osWyie
	 BgDYb5ovUkaa0sjTGQstSTrQ1eu7WAyrOehY37ocIsaz/AHnvWkysRPHfrMjBLnSy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131573;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+tP+t58z7To2LkP88pCzQVIzFVJ8czgHAF4seYxBdRo=;
	b=m2ph1rLHqtQ/yKaYsMKnVUBSZ7onEcTjj1ajC0WoVg/ehvuyCwrZ0yg5va1hGMrzT3ZA
	 ycm/8ok5wYso/rya1u+xgUyp/3H1vLsh5FdkkewT1bzR8aLl0t1WpC/EmYWTrzb3hxjUP
	 B6rKRu1CudhoX9kEd5GwvFzEAE6vggW1ZnvB994V7KzgEnbTxVZS2AhA4RhNaohu7CmUD
	 px0r80H4lQaUOqbnB49i5WAR/lXZJd+6BYAdIyKxNGBnhMp2FKKXl+PjhmaW+zqgE6Tfr
	 UXsoKdm0HMd3mcDebck5b8EmniAFvN1O+jrSgfqwF7GEbKF7yVwI+AUfZukGq51qEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9sK3Ufc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7059C606A32E;
	Sun, 13 Dec 2026 03:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9sK3Ufc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E7E1F01566;
	Sun, 13 Dec 2026 03:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131573;
	bh=+tP+t58z7To2LkP88pCzQVIzFVJ8czgHAF4seYxBdRo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M9sK3UfcivRMjEOi1V57oMBpgbEAkvZTqTnt46+CC7DISrD2n+KBh41EWy+XARe2G
	 kev3BNi30XceReQmRyTy2EsPCv5+9uvgcX859Z7VsNz1z/MsSTw5Lo6O4iemzPz8Ay
	 dHl7bGLr1o3XKgMRc6cTvH/Qv+xUrGdAGjJ7d5IZvTGsDxN9HgxuUT3tLCC64r5TRy
	 BK6+SQLpi5Ms7BSP3VYI3mSVBfGAQpT7SP6+Fb4xTFUD6AtO5QBaQOB6/pZlud63lU
	 YUrbY5OjYHaN+MHTUokuEkjdLVteqOVZdKGA6KThvIW+S1czO4uRlTIIeJUzW9jjQI
	 aeSNc/Eq1WBKA==
Subject: Re: [PATCH 06/10] can: f81604: Cancel clear_reg_work after
 unregistering URBs on close
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: heiko@sntech.de, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 davem@davemloft.net, peter_hong@fintek.com.tw, waltje@uwalt.nl.mugnet.org,
 akshay.bhat@timesys.com, akpm@linux-foundation.org,
 andriy.shevchenko@intel.com, casey.fitzpatrick@timesys.com, chbe@kvaser.com,
 1579567540@qq.com, gregkh@linuxfoundation.org, henning.colliander@evidente.se,
 jakob.unterwurzacher@theobroma-systems.com, extja@kvaser.com,
 johan@kernel.org, kernel@pengutronix.de, support@kvaser.com,
 loz@holmes.demon.co.uk, linux-can@vger.kernel.org, mkl@pengutronix.de,
 martin.elshuber@theobroma-systems.com, max@enpas.org, socketcan@hartkopp.net,
 paskripkin@gmail.com, pengpeng@iscas.ac.cn,
 philipp.tomsich@theobroma-systems.com, rdunlap@infradead.org,
 haas@ems-wuensche.com, mailhol@kernel.org, wg@grandegger.com, kuba@kernel.org
Date: Sun, 13 Dec 2026 03:12:50 +0000
Message-ID: <179713157061.3133.6285979617074631840@kernel.org>
In-Reply-To: <20261211134857.3855305-7-lee@kernel.org>
References: <20261211134857.3855305-7-lee@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but there is a
  data race on priv->echo_skb[0] during close that can double-free an…

--

can: f81604: Cancel clear_reg_work after unregistering URBs on close

This commit moves cancel_work_sync(&priv->clear_reg_work) in
f81604_close() so that it runs after f81604_unregister_urbs(). The goal
is to stop interrupt URB completions from re-queueing clear_reg_work
after it has been cancelled, which would lead to a use-after-free on
disconnect.

Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 4c3e22110a190..f5b29752e3537 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -1078,10 +1078,10 @@ static int f81604_close(struct net_device *netdev)
>  	f81604_set_reset_mode(priv);
>  
>  	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
>  	close_candev(netdev);
>  
>  	f81604_unregister_urbs(priv);
> +	cancel_work_sync(&priv->clear_reg_work);

[Severity: High]

Is this fix complete? close_candev() still runs before
f81604_unregister_urbs(), and close_candev() is the call that cancels
priv->can.restart_work:

close_candev()
    cancel_delayed_work_sync(&priv->restart_work);
    can_flush_echo_skb(dev);

The interrupt URB is still live between those two calls. Suppose it
completes with F81604_SJA1000_IRQ_EI set in isrc and
F81604_SJA1000_SR_BS set in sr. Then f81604_handle_can_bus_errors()
computes CAN_STATE_BUS_OFF. That differs from the CAN_STATE_STOPPED
which f81604_set_reset_mode() just stored:

	if (can_state != priv->can.state) {
		...
		if (can_state == CAN_STATE_BUS_OFF)
			can_bus_off(netdev);
	}

If restart_ms is set, can_bus_off() re-arms the work that
close_candev() just cancelled:

	if (priv->restart_ms)
		schedule_delayed_work(&priv->restart_work,
				      msecs_to_jiffies(priv->restart_ms));

Nothing cancels restart_work after that. f81604_disconnect() only calls
unregister_netdev() and free_candev(), and ndo_stop is not called again
on an interface that is already down.

If the device is disconnected before the timer fires,
can_restart_work() runs against the freed netdev private area.

If the timer fires first, can_restart() calls
priv->do_set_mode(dev, CAN_MODE_START) without checking
netif_running():

can_restart_work()
  can_restart()
    f81604_set_mode(CAN_MODE_START)
      f81604_start()
        f81604_register_urbs()

That resubmits the interrupt URBs on a closed interface. Those URBs can
call schedule_work(&priv->clear_reg_work) after f81604_close() has
already run cancel_work_sync(). Wouldn't a later disconnect then hit
the same clear_reg_work use-after-free that this commit describes?

The interrupt payload comes from the USB device. Disabling IER in
f81604_set_reset_mode() does not stop a report that is already in
flight.

Could f81604_unregister_urbs() be called before close_candev(), with
cancel_work_sync(&priv->clear_reg_work) after it? With that order, no
URB completion could re-arm either restart_work or clear_reg_work.
Later patches in the series don't change f81604.c, so this window is
still open at the end of the series.

[Severity: High]

This is a pre-existing issue, but can close_candev() here double-free
echo_skb[0]?

close_candev()->can_flush_echo_skb() runs while the interrupt URB and
any in-flight bulk-out URB are still submitted. The flush checks, frees
and clears the slot without a lock:

	for (i = 0; i < priv->echo_skb_max; i++) {
		if (priv->echo_skb[i]) {
			kfree_skb(priv->echo_skb[i]);
			priv->echo_skb[i] = NULL;

At the same time, URB completion context can consume the same slot:

  - f81604_read_int_callback()->f81604_handle_tx() calls
    can_get_echo_skb(netdev, 0, NULL), or can_free_echo_skb(netdev, 0,
    NULL) in one-shot mode.

  - f81604_write_bulk_callback() calls can_free_echo_skb(netdev, 0,
    NULL) for any error status other than -ENOENT, -ECONNRESET or
    -ESHUTDOWN, for example -EPIPE.

If both sides see echo_skb[0] as non-NULL before either one clears it,
the skb could be freed twice, or freed while netif_rx() is still using
it.

The reordering suggested above, with f81604_unregister_urbs() before
close_candev(), would also close this window.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org
