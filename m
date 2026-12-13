Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131570;
	b=KHdwz1JJP3FomWTj7E8FiZaU7/sZFCK/H1aUhT9J/tQrGBdAVXOBsWpViFLofjhyffX1
	 Q9sRyCJyJMyvKsAqbpBLwOqayJBDfLTCNMURQM6jN7zYCuS1pPO8tpn0WhLn6OxzA5cGO
	 l9Ia7CMCD5jDAWft0etP4rg+qni/KkeUiYvId2RRWoOzthIGRcGyunD6NdO/L6kworyIE
	 u+AgX4Bw2vJISlchpUHIxXBE7WehCVs6e0cHNASy9hkwJEGjqAbF5Xt8xoP0wo4eJZG+s
	 GYEmG83LAv1tEnzi+I6w0ZjJRHev60yXDBCg7FPldRSiysYH1JGCp2aPLTbCNu7aLDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=abaxXIYlhYe5Qigk6l94qRjnL4/YYoYS7Gh1WNSa4Lc=;
	b=v2vzE3QSuTbV+oaaB1loyKE3wVClxStT8NnEX/zJUjMtS16wkIFYeo8/yk9M5k8Kp5ip
	 0rg0Wd2a/pibVo6Pl1w+KJ/ftSCjP2rh8fE/7LbkAGwpv3l0Mq3ZrVvWfZgIqFZRMo5eC
	 h7DZEe09foIR1f9pz4V43R4x07G1VZf/DAANRhTxdR9fPXpVj6uR33azeQM/nz6UAv4Ri
	 duCegj/ZMaoNcNxQRisDdZQa6/ZjECd6CQQvTZ28X8DRNCsOo1rJrds6g4kFncHUliami
	 68h/U/SUQwCB51Q335Aayo50AdNF16WTZ1YVcfQZTGAE6Niq2J0u+RVN8SyFmL+s51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRtTpyYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92888606A32C;
	Sun, 13 Dec 2026 03:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRtTpyYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2E31F01565;
	Sun, 13 Dec 2026 03:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131570;
	bh=abaxXIYlhYe5Qigk6l94qRjnL4/YYoYS7Gh1WNSa4Lc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LRtTpyYz+CFbBSn6vsz9tiqZFIDQpOXdbaqQRsclrU6a2xGa6xYPoXPcvMGA0ACwq
	 D15dtO8izP+G+FWr9lqynmAdchqfMFeHKGaTdjwLUdEGEsDD39kafJ913sPm3Nk00u
	 QddJ7pvo4eT+JQcLHbpvOnh8e54s1qN29lwb8GLENnbcYttlzDMQAWC+Aqp8F0fxB5
	 USGkT37GBW+FxkaNS4SVAGTY60MWlN9BQqk8oEpe8Rv9ngoAI/iyMkzcTMhm3qyUS9
	 WJO3VwjjTNtkvbg44TUSQIJkhclHOTSd/6cpaT7v6dYDKd9eQt16EzE88xYjJ7V8Rx
	 AVnO5SXeXAuEg==
Subject: Re: [PATCH 05/10] can: f81604: Cancel clear_reg_work on
 f81604_start() failure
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
Date: Sun, 13 Dec 2026 03:12:48 +0000
Message-ID: <179713156802.3133.17547772447516849723@kernel.org>
In-Reply-To: <20261211134857.3855305-6-lee@kernel.org>
References: <20261211134857.3855305-6-lee@kernel.org>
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

- [Low] Discarded under the series rule.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but every bus-off
  recovery adds another full set of URBs.
- [Medium] This problem wasn't introduced by this patch, but when
  f81604_set_normal_mode() fails, the error branch in f81604_start()…

--

can: f81604: Cancel clear_reg_work on f81604_start() failure

This patch adds a cancel_work_sync() of priv->clear_reg_work to the
f81604_set_normal_mode() error path in f81604_start(). The call comes after
the URBs have been killed. The goal is to stop a pending clear_reg_work from
running after disconnect has freed the device.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index fa14b6839e053..4c3e22110a190 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -826,6 +826,7 @@ static int f81604_start(struct net_device *netdev)
>  	ret = f81604_set_normal_mode(priv);
>  	if (ret) {
>  		f81604_unregister_urbs(priv);
> +		cancel_work_sync(&priv->clear_reg_work);

[Severity: Low]
This error path kills the URBs first and then cancels the work, which looks
right. Should f81604_close() use the same order? At this commit it still
cancels the work before it kills the URBs:

drivers/net/can/usb/f81604.c:f81604_close() {
    ...
	netif_stop_queue(netdev);
	cancel_work_sync(&priv->clear_reg_work);
	close_candev(netdev);

	f81604_unregister_urbs(priv);
    ...
}

The interrupt URB can complete between cancel_work_sync() and
f81604_unregister_urbs(). If it does, f81604_read_int_callback() calls
f81604_handle_can_bus_errors(), which can queue the work again:

	if (priv->clear_flags)
		schedule_work(&priv->clear_reg_work);

f81604_disconnect() then calls unregister_netdev() and free_candev(). That
frees priv while clear_reg_work may still be queued.

The commit message only claims to fix the start failure path. The next
patch in the series, "can: f81604: Cancel clear_reg_work after unregistering
URBs on close", moves cancel_work_sync() after f81604_unregister_urbs(), so
this race is gone by the end of the series.

>  		return ret;
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but should this error path also
put the controller back into reset mode?

f81604_set_normal_mode() can fail after the chip has already left reset:

	if ((tmp & F81604_SJA1000_MOD_RM) == 0) {
		priv->can.state = CAN_STATE_ERROR_ACTIVE;
		...
		return f81604_sja1000_write(priv, F81604_SJA1000_IER,
					    ier);
	}

If that IER write fails, the chip stays in operating mode and can.state is
left at CAN_STATE_ERROR_ACTIVE. On the -EPERM path, the last MOD write in
the retry loop is never read back either.

f81604_close() starts with f81604_set_reset_mode(), but this branch has no
equivalent step. Can the controller stay active on the bus, ACKing frames
and taking part in error signalling, while open or restart reports failure?

The next f81604_start() calls f81604_set_reset_mode() first, so the state
recovers on the next open.

>  

[Severity: High]
This isn't a bug introduced by this patch, but does every bus-off restart
add another full set of URBs to priv->urbs_anchor?

f81604_set_mode() is the do_set_mode hook. can_restart() calls it from
restart_work when restart-ms > 0, and from a manual "ip link set canX type
can restart":

can_restart()
  f81604_set_mode(CAN_MODE_START)
    f81604_start()
      f81604_register_urbs()

f81604_start() calls f81604_register_urbs() unconditionally. Nothing on the
bus-off path kills the URBs submitted at open time. can_bus_off() only
turns the carrier off and schedules restart_work.
f81604_read_bulk_callback() and f81604_read_int_callback() keep
resubmitting whatever the CAN state is:

resubmit_urb:
	usb_anchor_urb(urb, &priv->urbs_anchor);
	ret = usb_submit_urb(urb, GFP_ATOMIC);

So each restart allocates and submits another F81604_MAX_RX_URBS bulk-in
URBs with their buffers, plus another interrupt URB with int_data. These are
only released by usb_kill_anchored_urbs() at close or disconnect.

Events are not processed twice, because each extra interrupt URB on the
endpoint receives a different transfer. The problem is that the URBs keep
piling up.

If a bus keeps going bus-off with restart-ms set, can memory and host
controller queue usage grow without bound while the interface stays up?

If a later restart fails, this error branch (and the one in
f81604_register_urbs()) kills every anchored URB, including the ones from
open time. Would the interface then stay up with no RX or interrupt URBs?

Nothing later in the series changes f81604_set_mode() or f81604_start() in
this respect.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211134857.3855305-1-lee%40kernel.org
