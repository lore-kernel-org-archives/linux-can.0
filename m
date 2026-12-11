Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999144;
	b=5elIhTBZwr/vXPm3vDdLrLf6stuuDfcw1jlniHtmCHAQg2652xPZznoGDMGPA/hikRwE
	 vfvLOqVFJ3b49OlveCIl2EG1oVXFe2ItmHAgoVK0UAR/wMdT1Rqh04nBJ1kocyqTPpRYK
	 0vhglmrHhvcy5H8aI1kFl/BFqMMZvMHyqcmb0f8LO/iUYUjA8RGa8qS/l712QUOYwCoC9
	 96hA2KqROh+ORPHbVgPfLqlDITroQ9NX8cvUqbHZAcXWyqCxdL1O35IbTxtJfI17Ld1mj
	 W84GHNYuPtRYzeOouzefw+mzBPsIYTHchXq6tRNGz/pXSx/aUSZaNEV6wRWQ6UejPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999144;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SdPIwTJnIARkPXPEbX8qpbCoiW4N1+roTm+j/Iop+Ko=;
	b=iwu+1lkhOb1+Mblk08d+zc8MBJw2Q08rFlTR1a+OTldVOIHH8xBD81vvs6R+fNCYkatK
	 fcXSaCqxw97xLywHZeLLbbpxZ1DyadQsdBBu8igkL7pbpD0crTFS3nDaiO9MprpYWTZ8k
	 6PxML0SasprvtQkES8METRbSTNLg35XcT05f2oUxXuo/Pu0Jr5+ODMr7/zsBXgCh4y+Mb
	 dMS0Wukz8GnYoCMo2oOZ2yPkO6/RmJlyXFrkFPX5utrmwwYI3cB66mKwsymwkGy8VGHqN
	 t8E/7TqECaSpJrGvDBOqJStuE3L3TgGqCgyjieIxNUHiMtQTVgMamPxVQNc/VrfaKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPXjsZsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9984E606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 14:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPXjsZsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A941F01562;
	Fri, 11 Dec 2026 14:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999144;
	bh=SdPIwTJnIARkPXPEbX8qpbCoiW4N1+roTm+j/Iop+Ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPXjsZsazNbsAijuUUsg4Y8tGv7Zy+BxDgPJNdVnQs5l4/uFQ+VMjoURbZJLM46On
	 yest0fyF0fgIpyCMAxtZ50GB5QqsJv+vMjPj/eG0lN1bkir++SvpKQr9ms0UIR82ch
	 z0poTqxIjK4tTL9sQc/hlrTUCDji/JWZoBly9zEMoRGTWYTJMmnXm/2CBxi/jSfouK
	 90pAe9f2m90SrjYpx5eb/WHw0//IcIWYdQ0CQ5ZZAm4Kc1kL4ZkfN/OXnNynyc364z
	 7xvazOu7cbHX+HecWhBgrxlHOJzEXUAP6eujY3CoMphApbejNRjAtlcH+KcQURYucV
	 VKRzQNgVxIrgg==
Message-ID: <sashiko-outbox-263669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 3/8] can: gs_usb: gs_update_state(): convert
 CAN state handling to can_change_state()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-3-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
 <20261211-gs_usb-new-features-v3-3-7aa56a3ee16f@pengutronix.de>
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
Date: Fri, 11 Dec 2026 14:25:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] can: gs_usb: gs_usb_state_get_by_hf() misparses overflow-only
  CAN_ERR_CRTL
- [Medium] can: gs_usb: CAN_ERR_RESTARTED dropped or stripped in
  CAN_STATE_ERROR_ACTIVE
- [Medium] can: gs_usb: dev->can.state race can overwrite
  CAN_STATE_STOPPED on close/open
- [Low] can: gs_usb: gs_update_state() leaks unvalidated data[1] without
  CAN_ERR_CRTL
--

commit 68439d767fae975b8e7b3a71d197b73602fdea91
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_update_state(): convert CAN state handling to can_change_st=
ate()

This commit converts CAN state tracking in gs_usb from manual state updates
to can_change_state(). It adds gs_usb_state_get_by_hf() and
gs_usb_should_handle_can_error() to parse CAN state from incoming error
frames and drop redundant state error frames.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index a5de7f804fe0c..922149f6df036 100644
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
> +			    struct can_frame *cf, const enum can_state tx_state,
> +			    const enum can_state rx_state)
>  {

[ ... ]

> +		/* clear CAN state information, will be set consistently by
> +		 * can_change_state() below
> +		 */
> +		const u8 data_mask =3D ~(CAN_ERR_CRTL_RX_WARNING | CAN_ERR_CRTL_TX_WAR=
NING |
> +				       CAN_ERR_CRTL_RX_PASSIVE | CAN_ERR_CRTL_TX_PASSIVE |
> +				       CAN_ERR_CRTL_ACTIVE);
> +
> +		memcpy(cf->data, hf->classic_can->data, CAN_ERR_DLC);
> +		cf->data[1] &=3D data_mask;
> +	}

[Severity: Low]
Can this leak unvalidated bits from hf->classic_can->data[1] into cf->data[=
1]
when CAN_ERR_CRTL is not set in hf->can_id?

If a device sends a frame without CAN_ERR_CRTL (such as CAN_ERR_RESTARTED
recovering from bus-off) with non-zero bits in data[1] positions 0, 1, or 7,
can_change_state() sets CAN_ERR_CRTL in cf->can_id and ORs into cf->data[1],
exposing those bits as overflow or reserved controller flags.

Zeroing cf->data[1] unless CAN_ERR_CRTL is set in hf->can_id (and keeping
only the overflow bits when it is) avoids this.

[ ... ]

> @@ -752,6 +770,82 @@ gs_usb_get_gs_can(const struct gs_usb *parent,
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
> +	if (!(hf->can_id & cpu_to_le32(CAN_ERR_CRTL | CAN_ERR_BUSOFF | CAN_ERR_=
RESTARTED))) {
> +		*tx_state_p =3D dev->can.state;
> +		*rx_state_p =3D dev->can.state;
> +
> +		return;
> +	}

[Severity: Medium]
Could an in-flight gs_usb_receive_bulk_callback() race with gs_can_open()
error rollback or multi-channel gs_can_close() and overwrite
CAN_STATE_STOPPED?

Snapshotting dev->can.state here lets even non-state error frames (such as
CAN_ERR_BUSERROR) clobber CAN_STATE_STOPPED via can_change_state():

CPU0 (gs_can_open)                CPU1 (gs_usb_receive_bulk_callback)
WRITE_ONCE(can.state, ACTIVE)
usb_control_msg_send() ...
                                  gs_usb_get_gs_can() /* < STOPPED */
                                  gs_usb_state_get_by_hf()
                                    /* snapshots ACTIVE */
/* control transfer fails */
WRITE_ONCE(can.state, STOPPED)
                                  gs_update_state()
                                    /* new_state !=3D STOPPED */
                                    can_change_state()
                                      priv->state =3D ACTIVE
                                      <-- overwrites CAN_STATE_STOPPED

On single-channel open failure, usb_kill_anchored_urbs() runs after
CAN_STATE_STOPPED is written and dev->can.state is not reset afterward. On
multi-channel open failure or close (when another channel is open and a
noqueue qdisc skips synchronize_net()), RX URBs are not killed at all.

This leaves a closed or failed-to-open interface reporting an active state
and defeats the CAN_STATE_STOPPED guard in gs_usb_get_gs_can(). The plain
reads and writes of dev->can.state here and in can_change_state() also form
data races with WRITE_ONCE() in gs_can_open() and gs_can_close().

[ ... ]

> +	} else {
> +		if (err_crtl & CAN_ERR_CRTL_RX_PASSIVE)
> +			rx_state =3D CAN_STATE_ERROR_PASSIVE;
> +		else if (err_crtl & CAN_ERR_CRTL_RX_WARNING)
> +			rx_state =3D CAN_STATE_ERROR_WARNING;
> +		else
> +			rx_state =3D CAN_STATE_ERROR_ACTIVE;
> +
> +		if (err_crtl & CAN_ERR_CRTL_TX_PASSIVE)
> +			tx_state =3D CAN_STATE_ERROR_PASSIVE;
> +		else if (err_crtl & CAN_ERR_CRTL_TX_WARNING)
> +			tx_state =3D CAN_STATE_ERROR_WARNING;
> +		else
> +			tx_state =3D CAN_STATE_ERROR_ACTIVE;
> +	}

[Severity: Medium]
Does this misparse overflow-only CAN_ERR_CRTL frames as
CAN_STATE_ERROR_ACTIVE?

If firmware sends CAN_ERR_CRTL with only CAN_ERR_CRTL_RX_OVERFLOW or
CAN_ERR_CRTL_TX_OVERFLOW in data[1] while dev->can.state is warning,
passive, or bus-off, both else branches return CAN_STATE_ERROR_ACTIVE.

gs_update_state() then resets dev->can.state to CAN_STATE_ERROR_ACTIVE and
injects CAN_ERR_CRTL_ACTIVE into cf->data[1] via can_change_state(). From
CAN_STATE_BUS_OFF it also spuriously increments can_stats.restarts and sets
CAN_ERR_RESTARTED.

Preserving dev->can.state when err_crtl has overflow bits without any
warning, passive, or CAN_ERR_CRTL_ACTIVE bits avoids this.

[ ... ]

> +static bool
> +gs_usb_should_handle_can_error(const struct gs_can *dev, const struct gs=
_host_frame *hf,
> +			       enum can_state *tx_state_p, enum can_state *rx_state_p)
> +{
> +	gs_usb_state_get_by_hf(dev, hf, tx_state_p, rx_state_p);
> +
> +	/* If the CAN error counters do not show a value of 0, some firmware ve=
rsions repeatedly
> +	 * send CAN status error frames, even if the CAN status does not change=
. Handle changes in
> +	 * CAN status only.
> +	 */
> +	const enum can_state new_state =3D max(*tx_state_p, *rx_state_p);
> +
> +	if (new_state !=3D dev->can.state)
> +		return true;
> +
> +	/* handle RX and TX overflow */
> +	const u8 err_crtl =3D hf->classic_can->data[1];
> +
> +	if ((hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) &&
> +	    err_crtl & (CAN_ERR_CRTL_RX_OVERFLOW | CAN_ERR_CRTL_TX_OVERFLOW))
> +		return true;
> +
> +	/* handle TX timeout */
> +	if (hf->can_id & cpu_to_le32(CAN_ERR_TX_TIMEOUT))
> +		return true;
> +
> +	/* handle CAN bus errors */
> +	if (hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_T=
RX |
> +				     CAN_ERR_ACK | CAN_ERR_BUSERROR))
> +		return true;
> +
> +	return false;
> +}

[Severity: Medium]
Will this drop CAN_ERR_RESTARTED frames when dev->can.state is already
CAN_STATE_ERROR_ACTIVE?

If a preceding CAN_ERR_BUSOFF frame was missed, gs_usb_state_get_by_hf()
returns CAN_STATE_ERROR_ACTIVE for CAN_ERR_RESTARTED, so new_state equals
dev->can.state and standalone restart frames return false here without
incrementing can_stats.restarts.

For combined error frames that match another check, gs_update_state() still
masks CAN_ERR_RESTARTED out of cf->can_id and returns early on
new_state =3D=3D dev->can.state before restoring CAN_ERR_RESTARTED or
incrementing can_stats.restarts.

Checking CAN_ERR_RESTARTED here and accounting for it before the early
return in gs_update_state() preserves restart notifications and statistics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gs_usb-new=
-features-v3-0-7aa56a3ee16f@pengutronix.de?part=3D3
