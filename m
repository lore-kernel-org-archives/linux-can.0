Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771633;
	b=hWe/84iTzotwozyaI0P/e9JQsBgLilv9J0d2kD5bichu7lShcA+RIkXNrY5qFOkXxAZf
	 ORN25FhArFvRSI8w+/iE6ESceH3m8k9v58Q8jcq6LB7D6Pwm7KmS3Hpc6R2faVV1zkJAR
	 S0faVx/C5f93Dj+HP+XNNsOKoNTN4O7ly0RsW+4xHZ36LELDWx4W7qTUWnTgrQdOgVBIn
	 U6OkU1kPKMq1fBtN9B/tgmAqtAtDM5Of5BWyBAxLwaEqSfn14PzFmzGD2LurxCcCOBN1Y
	 QvaojuoDq7tpJ4BVwV72hjQkvxhQFG3sRq5Fu2jZtjNZqjvFLqiWySx9NSS94x3qj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lxGe0/d72EtraBww+3xAhPFNhEsI1jk+bZj9LpBUBXM=;
	b=FghrgN9zex7/rKQ1mE9ju9kIai8JTCc+YnEs031w0l13twqxOrgcauelpJWg43zpVOUy
	 2nBrRW6xtBH4Ar9ALSW+hLK5nCFMMWVMcp0Ej8O/jiBxNMjqNokhn4L87vS5c6GewOVh9
	 DpA6yXTaOO9cB4gVL+R6ucNcfHzuXtjQjTmErTF5PmMb/G3C4JlwGjZcANa2WdCIGZbN/
	 m1ngrvvVWxde7ZyF2j3Yg4G6xDVFS1SNmCLhYNYUfTMi4zjMA+fR4je0IX1YmZh1QvQZv
	 OncRSjzfFTKIjMKwgqowptP0LKfZwhV8FN8eiRGulBVqNwwKRmbCIJopk4TyEUGoH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4GNQPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6C5606A334
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 23:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+4GNQPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D013C1F00936;
	Tue,  8 Dec 2026 23:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796771633;
	bh=lxGe0/d72EtraBww+3xAhPFNhEsI1jk+bZj9LpBUBXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+4GNQPmiZH2g5aySm0qJzDfio5g5tjqSBlH5helhkiGRoz66kVPK5gwW5BBIPYzT
	 e5e3lYjNFzux+cgxRtPjhbEwym1V8W4P4kak3lNi1UPYOtuHxjcaDvY6FeIAc7EZuo
	 8iRv/mPAUs9IQzX5kac2PYBanx16qQV++uvEZHmpLkTtaNRTM3uHlM66FF8HSvsyv5
	 q6DuW41s9YOv6NLOJj8cAEDuPOHjwzhd2a9le6aTdasTyEKTX5/sXjNjjfjgLKtur+
	 2XrX8PC5dHM3c5khbB3zbyPzSYChUPWONXg7Blw8vnMVsAdZkQeQmYOzBSRLK/70cW
	 rJprVCP1F3qBQ==
Message-ID: <sashiko-outbox-257652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 7/7] can: gs_usb: implement CAN bus off
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-7-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-7-11a4a1c62dc1@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 23:13:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] can: gs_usb: missing TX state cleanup and queue wake in
  gs_usb_set_mode()
- [High] can: gs_usb: echo_skb UAF/double-free race during can_restart()
- [High] can: gs_usb: restart_work races with teardown in gs_can_close()
- [Medium] can: gs_usb: gs_usb_set_mode() leaves CAN_STATE_BUS_OFF
  across CAN_MODE_START
- [Medium] can: gs_usb: shared RX URB can arm restart_work after
  close_candev()
- [Low] can: gs_usb: gs_usb_should_handle_can_error() accepts
  CAN_ERR_RESTARTED
- [Low] can: gs_usb: unreachable return 0 statement in gs_usb_set_mode()
--

commit d42f13448dfdbf3d3a3bfe5a2010a20a2c363258
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: implement CAN bus off recovery

This commit adds support for host-controlled CAN bus-off recovery using
GS_CAN_FEATURE_BUS_OFF_RECOVERY and GS_USB_BREQ_BUS_OFF_RECOVERY.  When the
device advertises this feature, gs_usb wires up do_set_mode to
gs_usb_set_mode(), enables the feature flag in gs_can_open(), and invokes
can_bus_off() in gs_update_state().

Link: https://github.com/candle-usb/candleLight_fw/pull/317

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index de493ceac4143..eabfc097c36f9 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -569,8 +575,9 @@ static void gs_update_state(struct gs_can *dev, const=
 struct gs_host_frame *hf,
>  		return;
> =20
>  	/* some firmware does automatic CAN bus off recovery, account for this =
*/
> -	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
> -	    (dev->can.state =3D=3D CAN_STATE_BUS_OFF && new_state < CAN_STATE_B=
US_OFF)) {
> +	if (!(dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY) &&
> +	    (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
> +	     (dev->can.state =3D=3D CAN_STATE_BUS_OFF && new_state < CAN_STATE_=
BUS_OFF))) {

[Severity: Low]
Should gs_usb_should_handle_can_error() also gate its CAN_ERR_RESTARTED che=
ck
on !(dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)?

If a device supporting GS_CAN_FEATURE_BUS_OFF_RECOVERY sends a frame with
CAN_ERR_RESTARTED and no state transition or other error bits,
gs_usb_should_handle_can_error() still returns true.  gs_update_state() then
strips CAN_ERR_RESTARTED and returns early, leaving gs_usb_receive_bulk_cal=
lback()
to deliver a bare CAN_ERR_FLAG frame with zeroed data to userspace.

> @@ -579,6 +586,13 @@ static void gs_update_state(struct gs_can *dev, cons=
t struct gs_host_frame *hf,
>  	}
> =20
>  	can_change_state(dev->can.dev, cf, tx_state, rx_state);
> +
> +	/* If device supports explicit CAN bus off recovery by the host, use de=
fault CAN bus off
> +	 * handler. Otherwise the device will recover itself.
> +	 */
> +	if (new_state =3D=3D CAN_STATE_BUS_OFF &&
> +	    dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
> +		can_bus_off(dev->netdev);
>  }

[Severity: High]
Can calling can_bus_off() here race with in-flight USB URBs and cause a
use-after-free or double free on dev->can.echo_skb[]?

When can_restart() runs (either from restart_work or IFLA_CAN_RESTART), it
calls can_flush_echo_skb() without locking while gs_usb still has active RX
and TX URBs:

CPU0 (kworker)                    CPU1 (<softirq>)
can_restart()                     gs_usb_receive_bulk_callback()
  can_flush_echo_skb()              skb =3D dev->can.echo_skb[id]
    kfree_skb(priv->echo_skb[id])
    priv->echo_skb[id] =3D NULL
                                    gs_usb_get_echo_skb(dev, skb, hf)
                                      gs_usb_set_timestamp(...)
                                        <-- use-after-free

With hardware timestamps enabled, gs_usb_set_timestamp() writes to the freed
skb's hwtstamp, and __can_get_echo_skb() can queue and double free it if it
reads the slot before NULL is stored.  An in-flight TX URB error in
gs_usb_xmit_callback() -> can_free_echo_skb() can similarly race with
can_flush_echo_skb() to double free the same skb.

[Severity: High]
Now that can_bus_off() schedules dev->can.restart_work, can restart_work ra=
ce
with teardown in gs_can_close()?

gs_can_close() only calls close_candev() (which runs
cancel_delayed_work_sync(&priv->restart_work)) at the very end, after
usb_kill_anchored_urbs(&dev->tx_submitted) and gs_cmd_reset(dev):

CPU0 (gs_can_close)               CPU1 (kworker)
usb_kill_anchored_urbs(&tx_sub)
  gs_usb_xmit_callback()          can_restart_work()
    can_free_echo_skb(...)          can_flush_echo_skb()
                                      <-- double free
gs_cmd_reset(dev)
                                    netif_carrier_on(dev)
                                    gs_usb_set_mode(CAN_MODE_START)
close_candev(netdev)
  cancel_delayed_work_sync(...)

During interface down or USB disconnect while restart_work is armed, this c=
an
double free echo skbs or send GS_USB_BREQ_BUS_OFF_RECOVERY and re-enable the
carrier on an already-reset channel.  Cancelling restart_work (once RX
callbacks can no longer re-arm it) before killing TX URBs and resetting the
device would avoid this.

[Severity: Medium]
On multi-channel devices, can a shared RX URB arm restart_work after
close_candev() has already run?

Because parent->rx_submitted stays active while another channel is open, an
open failure on a second channel calls close_candev() while __LINK_STATE_ST=
ART
is still set (__dev_open() clears it only after ndo_open returns):

CPU0                              CPU1 (<softirq>)
__dev_open(can1)
  set_bit(__LINK_STATE_START)
  gs_can_open(can1) /* fails */
    close_candev(can1)
                                  gs_usb_receive_bulk_callback()
                                    netif_running(can1) /* true */
                                    gs_update_state()
                                      can_bus_off(can1)
                                        schedule_delayed_work(...)
  clear_bit(__LINK_STATE_START)
gs_usb_disconnect()
  unregister_candev(can1) /* !IFF_UP, skips close_candev */
  gs_destroy_candev(can1)
    free_candev(can1)
                                  can_restart_work()
                                    <-- use-after-free

Because IFF_UP was never set on can1, unregister_candev() does not call
close_candev() again, leaving restart_work armed across free_candev().  A
similar race exists in gs_can_close() when a channel uses a noqueue qdisc a=
nd
another channel remains open.

[ ... ]

> @@ -1456,6 +1473,27 @@ static int gs_usb_get_state(const struct net_devic=
e *netdev,
>  	return 0;
>  }
> =20
> +static int gs_usb_set_mode(struct net_device *netdev, enum can_mode mode)
> +{
> +	struct gs_can *dev =3D netdev_priv(netdev);
> +
> +	switch (mode) {
> +	case CAN_MODE_START: {
> +		struct gs_device_bus_off_recovery bus_off_recovery =3D { 0 };
> +
> +		return usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_BUS_OFF_RECOVERY,
> +					    USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
> +					    dev->channel, 0,
> +					    &bus_off_recovery, sizeof(bus_off_recovery),
> +					    USB_CTRL_SET_TIMEOUT, GFP_KERNEL);
> +	}

[Severity: High]
Does CAN_MODE_START leak dev->tx_context[] slots and leave the TX queue
permanently stopped after bus-off recovery?

Bus-off occurs during active transmission, when up to GS_MAX_TX_URBS frames
are in flight and gs_can_start_xmit() has stopped the queue via
netif_stop_queue().  can_restart() flushes dev->can.echo_skb[] and calls
netif_carrier_on(), which does not clear the driver-stopped queue state, wh=
ile
gs_usb_set_mode() neither unlinks dev->tx_submitted, resets dev->tx_context=
[]
and dev->active_tx_urbs, nor calls netif_wake_queue().

If the device discards pending TX frames on bus-off so no TX echoes return,
those tx_context[] slots and active_tx_urbs counts are permanently leaked a=
nd
TX remains wedged until the interface is closed and reopened.  Conversely, =
if
the device echoes pre-bus-off frames after recovery, gs_usb_receive_bulk_ca=
llback()
increments tx_packets with zero tx_bytes for frames already flushed and
counted as tx_dropped and tx_aborted_errors.

[Severity: Medium]
Should gs_usb_set_mode() transition dev->can.state out of CAN_STATE_BUS_OFF
on CAN_MODE_START?

can_restart() turns carrier on before calling do_set_mode, but leaving
dev->can.state at CAN_STATE_BUS_OFF lets a second manual IFLA_CAN_RESTART
pass can_restart_now()'s priv->state !=3D CAN_STATE_BUS_OFF check while car=
rier
is already on, hitting the "carrier is OK?" error, emitting duplicate
CAN_ERR_RESTARTED frames, and running can_flush_echo_skb() concurrently with
live TX and RX.  Additionally, if the controller recovers and re-enters
bus-off without delivering an intermediate non-bus-off error frame,
gs_usb_should_handle_can_error() and gs_update_state() drop the new
CAN_ERR_BUSOFF frame because dev->can.state is already CAN_STATE_BUS_OFF,
breaking subsequent can_bus_off() and restart_ms recovery.

> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is this trailing return 0 unreachable since both switch branches return
directly?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gs_usb-new=
-features-v2-0-11a4a1c62dc1@pengutronix.de?part=3D7
