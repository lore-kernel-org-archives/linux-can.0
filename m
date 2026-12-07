Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663060;
	b=zUSOPm9xQVyHy3v2CIa+zkk+H/jLi6bsFlG53xUXVKSAwW0Pa5mICqRvgsJGJINDIJ41
	 w+Yyv1D+bOGjGbVvnkubAxPiQNe8FZGVNTKknvHD0XR5ttwWTV0DDWyYIyXu1S+wxaZgE
	 hc6v6TsUL26EBI1qWMGu2O6YCSKlFEx3or0GH0r9Xg84vmYoL51KWJ3gPAB0gSpVQdIRC
	 sAbFi4bnpl6w9Ccq2pBIbzGQy8JaelREXLbiscHRvLGvLUzmz3X/oPoEUAdL96m7zVOVz
	 KzBsahtugRvpuH+qBQmlBgYeDftQgeifW8fG3zSCNSKL/+hTWUghI3Y2/ES2L5tWRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SfinChnkayxYXbKDKvvZX0UDC2pTRI5+0te9a9gfpTU=;
	b=IswpaqrvR3JeIyzr5Nwvw0wTy2TM+HpUNlb9v40icINsQMXJDHxTfpkqne20uTQLdBck
	 LldSALwWKVZ4OfXHdUrdEX6ZLwB/NmtozhtPnU6qmplmzQbHH4t8Y6bBA0c60V/PosZ7P
	 peumiX33UCH1v6zsznhwasIpnNWcCBQ8M7Q/L10bRM5ddUtE6rvKys4bRIMd11RQ/zRdh
	 +6zUimZZ6kWj2vUln5gGLtSAadV6tTjiGPzRCIHgcvX/TPoD1/b5Y+uxLIB4uxyagZbTO
	 QzoSgy3VN5fIxDK53DsW7P80Fg+BtX+tTn+8UU0jnrD/Q0ls0RYa/V3ghXmY1qdFZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwfiDisk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EF9606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 17:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwfiDisk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8291F0093B;
	Mon,  7 Dec 2026 17:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663060;
	bh=SfinChnkayxYXbKDKvvZX0UDC2pTRI5+0te9a9gfpTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwfiDiskrp58TJHrnQuPgRpYoiI+9KFDT9D0bV+aHXa9t/8OUQSUDQubArrOfia3M
	 klaKdDNEKHXVqO7d2f/IsDIIMJz/pfBA8iXoIdrXZcpecEi5Hayr82oH9kNCYHuPUH
	 dyfWq9f5Crcl/0hk4z8reBeba5nEOV0Kd8Xes9Rqs5z4USS8yqnqM52JmEM///EnfT
	 JJg1LYBrM8sMenTTZbso1OZ1ZTz79qYeEE9kCKGpa8CEE37Z1oddY3biNl9R+xdtoA
	 ykRzb+eLmd+Sj8v409sFZjMQVqT9Gj1qHr5R5IJY1FClT/4bNfilJVQTBWWuAb+rH5
	 dmZS+gn0Q8IBw==
Message-ID: <sashiko-outbox-254537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is
 not started
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr>
References: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:04:19 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] can: peak_usb: NULL deref and race on time_ref in timestamp
  decoders
- [Medium] can: peak_usb: missing release/acquire ordering on
  PCAN_USB_STATE_STARTED
- [Medium] can: peak_usb: synchronize_rcu() under RTNL in
  peak_usb_ndo_stop()
- [Medium] can: peak_usb: decode TS records before
  peak_usb_init_time_ref()
--

commit ffc2620c7da8060ae38a818ad304f1af264a20d2
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: ignore the records of a channel that is not started

This commit checks PCAN_USB_STATE_STARTED in the PCAN-USB Pro and
PCAN-USB FD record decoders and waits for active RX callbacks with
synchronize_rcu() in peak_usb_ndo_stop(). It also decodes RX URBs on
multi-channel adapters regardless of whether the channel that owns the
URB is started.

Link: https://lore.kernel.org/r/179633953785.3146.2072007949033451924@kerne=
l.org
Link: https://lore.kernel.org/r/sashiko-outbox-252922@kernel.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/c=
an/usb/peak_usb/pcan_usb_core.c
> index 95c1454b41160..47e5356d8755e 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -263,14 +264,26 @@ static void peak_usb_read_bulk_callback(struct urb =
*urb)
> =20
>  	/* protect from any incoming empty msgs */
>  	if ((urb->actual_length > 0) && (dev->adapter->dev_decode_buf)) {
> -		/* handle these kinds of msgs only if _start callback called */
> -		if (test_bit(PCAN_USB_STATE_STARTED, &dev->state)) {
> +		/* handle these kinds of msgs only if _start callback called.
> +		 * The RX URBs of a multi-channel adapter also carry the
> +		 * records of the other channels, and its decoders check that
> +		 * the channel each record is for is started: decode them
> +		 * whatever the state of the channel that owns the URB, else
> +		 * the records of its siblings would be dropped while it is
> +		 * being opened or closed. peak_usb_ndo_stop() waits for the
> +		 * end of this RCU read-side section once its channel is no
> +		 * longer started.
> +		 */
> +		rcu_read_lock();
> +		if (dev->adapter->ctrl_count > 1 ||
> +		    test_bit(PCAN_USB_STATE_STARTED, &dev->state)) {
>  			err =3D dev->adapter->dev_decode_buf(dev, urb);

[Severity: High]
Can decoding multi-channel URBs before PCAN_USB_STATE_STARTED is set race
with peak_usb_init_time_ref() and dereference a NULL time_ref->adapter?

While the per-channel record decoders now check PCAN_USB_STATE_STARTED,
pcan_usb_fd_decode_ts() and pcan_usb_pro_handle_ts() update
usb_if->time_ref unconditionally. On close, peak_usb_ndo_stop() unlinks
RX URBs before dev_stop() disables calibration and timestamp messages,
leaving cm_ignore_count at 0 and allowing stale timestamp records to
remain in the bulk IN FIFO.

On reopen (when dev_opened_count is 0), peak_usb_start() submits RX URBs
before calling dev_start():

CPU0 (peak_usb_start)             CPU1 (URB completion)
usb_submit_urb(urb, ...)
                                  peak_usb_read_bulk_callback()
                                    dev_decode_buf()
                                      pcan_usb_fd_decode_ts()
dev_start()
  peak_usb_init_time_ref()
    memset(time_ref, 0, ...)
                                        peak_usb_set_ts_now()
                                          peak_usb_update_ts_now()
                                            time_ref->adapter->ts_used_bits
                                              <-- NULL pointer dereference
    time_ref->adapter =3D adapter

This data race corrupts usb_if->time_ref and causes a NULL pointer
dereference in URB completion context if peak_usb_update_ts_now() reads
time_ref->adapter while memset() has cleared it.

[Severity: Medium]
Can timestamp records arriving on initial open also trigger a NULL pointer
dereference before peak_usb_init_time_ref() has ever run?

pcan_usb_fd_init() and pcan_usb_pro_init() allocate usb_if with
kzalloc_obj() without calling peak_usb_init_time_ref(), leaving
usb_if->time_ref.adapter NULL. In peak_usb_start(), RX URBs are submitted
before TX URB allocation and synchronous USB commands inside dev_start()
complete, so if enough calibration or timestamp records arrive in that
window to drain cm_ignore_count to 0 and wrap ts_dev,
peak_usb_update_ts_now() dereferences time_ref->adapter->ts_used_bits
while time_ref->adapter is still NULL.

[ ... ]

> @@ -636,6 +649,14 @@ static int peak_usb_ndo_stop(struct net_device *netd=
ev)
>  	struct peak_usb_device *dev =3D netdev_priv(netdev);
> =20
>  	clear_bit(PCAN_USB_STATE_STARTED, &dev->state);
> +
> +	/* the RX URBs of a sibling channel may be decoding a record for
> +	 * this one: wait for them to see that it is no longer started, so
> +	 * that no bus-off record re-arms the restart work after
> +	 * close_candev() has cancelled it
> +	 */
> +	synchronize_rcu();

[Severity: Medium]
Should this use synchronize_net() instead of synchronize_rcu()?

peak_usb_ndo_stop() always runs under rtnl_lock(), so an unconditional
non-expedited synchronize_rcu() stalls all RTNL operations system-wide for
a full grace period on every channel close, and sequentially for every
open channel during peak_usb_disconnect(). synchronize_net() automatically
uses synchronize_rcu_expedited() when rtnl_is_locked() is true while
keeping the same RCU synchronization guarantee.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_fd.c b/drivers/net/can=
/usb/peak_usb/pcan_usb_fd.c
> index cb5c457756dab..8a4253ebb8aa0 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_fd.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_fd.c
> @@ -547,6 +547,12 @@ static int pcan_usb_fd_decode_canmsg(struct pcan_usb=
_fd_if *usb_if,
>  	if (!dev)
>  		return -EINVAL;
> =20
> +	/* ignore the records of a channel that is not started: not opened
> +	 * yet (maybe not even registered) or already closed
> +	 */
> +	if (!test_bit(PCAN_USB_STATE_STARTED, &dev->state))
> +		return 0;

[Severity: Medium]
Do the PCAN_USB_STATE_STARTED flag transitions need release and acquire
ordering?

peak_usb_start() publishes startup with an unordered
set_bit(PCAN_USB_STATE_STARTED, &dev->state) right after
pcan_usb_fd_start() resets pdev->bec.txerr and pdev->bec.rxerr with plain
stores. On the reader side, the relaxed test_bit() checks in
pcan_usb_fd_decode_*(), pcan_usb_pro_handle_*(), and
peak_usb_read_bulk_callback() provide only a control dependency, which
does not order subsequent loads on weakly ordered architectures.

A concurrent RX decoder can therefore observe stale pdev->bec counters,
dev->can.ctrlmode, or netdev->ifindex =3D=3D 0 in alloc_can_skb(), or have
fresh error counters overwritten by reordered zeroing stores. Adding
smp_mb__before_atomic() before set_bit() in peak_usb_start() and using
test_bit_acquire() in the decoders and peak_usb_read_bulk_callback() would
order the publication properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-peak_usb_n=
ot_started-v1-1-ba95ea384ee9@peak-system.fr?part=3D1
