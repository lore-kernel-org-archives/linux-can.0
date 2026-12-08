Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767217;
	b=iYinWpQxai8KYGn5uXX1rJqkR5p3K/QwoJ47u2Lyl7KSDOrOtYqBJYBwnPgBuYjIJBIz
	 8fvvEeGjWzJRCRgeh+CIF1nx/E49AQBQFX+4JpX+Wh9sJn84ICdr7yqBfHwVPg6ONZIxg
	 zRof3B1eeyDFK3jGKAbSHA0IFN/MUt75UWGCOhk2crJSpMT/Ao1a/YdJqs3KRdfQyMxzP
	 U4GxD7oKw8DSDUh4gyalcln2eE9cCR+6LcQOtk8AVvv1UcnzRWPQy74lBRZbJ1NRNBED7
	 83pR9x4v038Gs75BKCjd51U7hefOOSDCVvtHRb9nV8CghBYWd99a9MNEdPlDC8fo/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QYpUq/tR1tZsVyCJgddVNpbXVL0NxkfXMC2JlPTxcV0=;
	b=Kbg5ViF1ehJBkK72egT4NQm0FE7GLeiSKM1RB9/JyIwUye4eiMfOhWFKZlJnVcDDpvB3
	 s4BP8kRtJ6jw8BvGZkeyQaV/Id090523tBya3PXOOfT+nC9lp6t/x3r0YIjX2qWv/1n9/
	 EmLPfJLJ+fXejf2LA16QUREwelhaCcA/NxeeClTB63b1oG8qCjeWs4RA2E3TJRGUYUQqd
	 DZnxRcceIxj9PCgHXYNzurin1+0FzwsSbm5aqFXfhkOgeCv13O8BYFe540o4X27Sqg4O/
	 1J0ermsDpO1VhCegRikI7QA+grqcR02Q1Aaw4dFRwBnvEHcvLssaOn2SbloNqokyDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLfCGlYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63803606A32F
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 22:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLfCGlYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092EB1F0092B;
	Tue,  8 Dec 2026 22:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767217;
	bh=QYpUq/tR1tZsVyCJgddVNpbXVL0NxkfXMC2JlPTxcV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WLfCGlYRkWq+AFnm3ZEyXh+NF4Nvfgaa24rQkzJbPTWQdWrkjWnpXE3FETscLs8Cz
	 klsXYfmMdvF8JbEdvefie9v3qEQ/0L9xOxqRkP1EqkHMbqoenABGEklWn27jyxvCJT
	 TdlY0oGIhpGCxRh0q2ifhto6ZzLPQJo4oQOBedv0ZT9yQZXz85mK7KFHx256YV+x4O
	 UN7F/cB4dY8qxMOtWUOaxF2ZLI3FlFX2VPIY1Su62t4/HmZr0Q7+a7Z/klJA5dwJb4
	 8XUiiq4Q5u47k4AasjgDO5pKGE9/ptT6mHIkYtSUQbFlNZ+BkqVDKVS5heIdcCs/qx
	 2Nd3XbknEXpwQ==
Message-ID: <sashiko-outbox-257574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 2/7] can: gs_usb: gs_update_state(): convert
 CAN state handling to can_change_state()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-2-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-2-11a4a1c62dc1@pengutronix.de>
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
Date: Tue, 08 Dec 2026 22:00:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] can: gs_usb: gs_update_state() breaks CAN_ERR_RESTARTED
  handling
- [Medium] can: gs_usb: gs_usb_state_get_by_hf() misparses overflow-only
  CAN_ERR_CRTL
- [Medium] can: gs_usb: unsynchronized can.state TOCTOU between
  gs_can_open() and RX URB
--

commit 34f6f0661fa718e72692166ed5eb9a068882bdea
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_update_state(): convert CAN state handling to can_change_st=
ate()

This commit converts gs_usb CAN state tracking from manual state updates
to can_change_state() by adding gs_usb_state_get_by_hf() and
gs_usb_should_handle_can_error() to parse and filter incoming CAN error
frames before updating the controller state.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 02a529f8b0f0a..242de037f39e1 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -508,29 +508,47 @@ static void gs_usb_timestamp_stop(struct gs_usb *pa=
rent)
>  	cancel_delayed_work_sync(&parent->timestamp);
>  }
> =20
> -static void gs_update_state(struct gs_can *dev, const struct gs_host_fra=
me *hf)
> +static void gs_update_state(struct gs_can *dev, const struct gs_host_fra=
me *hf,
> +			    struct can_frame *cf, enum can_state tx_state,
> +			    enum can_state rx_state)
>  {
[ ... ]
> +	if (cf) {
> +		canid_t can_id_mask =3D ~(CAN_ERR_BUSOFF | CAN_ERR_RESTARTED);
> +
> +		/* keep CAN_ERR_CRTL for RX/TX overflows */
> +		if (!(hf->classic_can->data[1] &
> +		      (CAN_ERR_CRTL_RX_OVERFLOW | CAN_ERR_CRTL_TX_OVERFLOW)))
> +			can_id_mask &=3D ~CAN_ERR_CRTL;
> +
> +		cf->can_id =3D le32_to_cpu(hf->can_id) & can_id_mask;
[ ... ]
> +	if (new_state =3D=3D dev->can.state)
> +		return;
> +
> +	/* some firmware does automatic CAN bus off recovery, account for this =
*/
> +	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
> +	    (dev->can.state =3D=3D CAN_STATE_BUS_OFF && new_state < CAN_STATE_B=
US_OFF)) {
> +		dev->can.can_stats.restarts++;
> +
> +		/* some firmware doesn't set CAN_ERR_RESTARTED, fixup */
> +		if (cf)
> +			cf->can_id |=3D CAN_ERR_RESTARTED;
>  	}
> +
> +	can_change_state(dev->can.dev, cf, tx_state, rx_state);
>  }

[Severity: Medium]
Does this break handling of standalone CAN_ERR_RESTARTED frames?

gs_usb_state_get_by_hf() only checks CAN_ERR_CRTL and CAN_ERR_BUSOFF, so
a CAN_ERR_FLAG | CAN_ERR_RESTARTED frame leaves tx_state and rx_state at
dev->can.state.  gs_usb_should_handle_can_error() still accepts it, then
gs_update_state() strips CAN_ERR_RESTARTED and returns early.

When recovering from CAN_STATE_BUS_OFF, dev->can.state stays stuck in
bus-off, can_stats.restarts is not incremented, and userspace receives a
bare CAN_ERR_FLAG frame.  Mapping CAN_ERR_RESTARTED to
CAN_STATE_ERROR_ACTIVE in gs_usb_state_get_by_hf() would fix this.

[ ... ]

> @@ -749,6 +767,81 @@ gs_usb_get_gs_can(const struct gs_usb *parent,
>  	return dev;
>  }
> =20
> +static void
> +gs_usb_state_get_by_hf(const struct gs_can *dev, const struct gs_host_fr=
ame *hf,
> +		       enum can_state *tx_state_p, enum can_state *rx_state_p)
> +{
> +	enum can_state tx_state, rx_state;
> +
> +	/* extract CAN state from frame */
> +	if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL | CAN_ERR_BUSOFF)) {
> +		const u8 err_crtl =3D hf->classic_can->data[1];
> +
> +		if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
> +			tx_state =3D CAN_STATE_BUS_OFF;
> +			rx_state =3D CAN_STATE_BUS_OFF;
> +		} else {
> +			if (err_crtl & CAN_ERR_CRTL_RX_PASSIVE)
> +				rx_state =3D CAN_STATE_ERROR_PASSIVE;
> +			else if (err_crtl & CAN_ERR_CRTL_RX_WARNING)
> +				rx_state =3D CAN_STATE_ERROR_WARNING;
> +			else
> +				rx_state =3D CAN_STATE_ERROR_ACTIVE;
> +
> +			if (err_crtl & CAN_ERR_CRTL_TX_PASSIVE)
> +				tx_state =3D CAN_STATE_ERROR_PASSIVE;
> +			else if (err_crtl & CAN_ERR_CRTL_TX_WARNING)
> +				tx_state =3D CAN_STATE_ERROR_WARNING;
> +			else
> +				tx_state =3D CAN_STATE_ERROR_ACTIVE;
> +		}

[Severity: Medium]
Can an overflow-only CAN_ERR_CRTL frame falsely reset the CAN state to
CAN_STATE_ERROR_ACTIVE?

If firmware reports CAN_ERR_CRTL_RX_OVERFLOW or CAN_ERR_CRTL_TX_OVERFLOW
without warning or passive bits in data[1] while dev->can.state is
CAN_STATE_BUS_OFF, both else branches set CAN_STATE_ERROR_ACTIVE.

gs_update_state() then calls can_change_state(), overwriting dev->can.state
and adding CAN_ERR_CRTL_ACTIVE to cf->data[1], and also counts a spurious
restart and sets CAN_ERR_RESTARTED on the overflow frame.  Preserving
dev->can.state when no state bits are set in err_crtl would avoid this.

> +	} else {
> +		tx_state =3D dev->can.state;
> +		rx_state =3D dev->can.state;
> +	}

[Severity: Medium]
Can this lockless read of dev->can.state race with gs_can_open() and
revert a running interface to CAN_STATE_STOPPED?

__dev_open() sets __LINK_STATE_START before gs_can_open() runs, so RX URBs
are processed while gs_can_open() is still in gs_usb_set_bittiming() before
setting CAN_STATE_ERROR_ACTIVE.  A buffered error frame without
CAN_ERR_CRTL or CAN_ERR_BUSOFF can then race as follows:

CPU0 (gs_can_open)                 CPU1 (RX URB callback)
__dev_open()
  set_bit(__LINK_STATE_START, ...)
gs_can_open()
  usb_submit_urb()
  gs_usb_set_bittiming()
                                   gs_usb_receive_bulk_callback()
                                     gs_usb_state_get_by_hf()
                                       tx/rx_state =3D CAN_STATE_STOPPED
  dev->can.state =3D
    CAN_STATE_ERROR_ACTIVE
                                     gs_update_state()
                                       can_change_state(..., STOPPED)
                                         <-- reverts dev to STOPPED

This reverts the running device to CAN_STATE_STOPPED, emits a CAN_ERR_CRTL
frame with zeroed state bits, and suppresses later state-error stats
increments.  A concurrent active-state frame can also trigger the "state
did not change" warning in can_change_state().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gs_usb-new=
-features-v2-0-11a4a1c62dc1@pengutronix.de?part=3D2
