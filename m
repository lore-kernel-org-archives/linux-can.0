Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606165;
	b=pWCSPjMsWB2ZIbUcbq1evrPiMS9IpzEHyJhfObIRdt8xZqV2ZPZkuUya7nXpALnjc1Vc
	 8UZpwReCqdbdwwH33OM+OMtMXRNdQT++9wrZkanqWPZ1P1NHxGPtzuBxIDnkEThDAzp+m
	 gmmYQ67UpAbKvdYaatDIr8ejK2Ev0Rx8fxilG1YdECpeR8JqlH8igGcfh6BM7UPGoirxj
	 UZkLSZ0i4b9OxyKlITbHARHts3ycLS5HP/TJu61Xx9Q/qhfrfOpHTDfY2ECBo+kcB3/UU
	 iNYQb2EdFY0zT3vKHaqdz23A+EwMzmWo+Nr41Kec3gX1UQDs2NyVfsL51grEzol3mWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606165;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=r3/xI9xTrg9H6K0uA1rv9iCeNKDY0d5sGKa+0mbmrLs=;
	b=hBd1YSG23p8fuP64JfdK4c7BfPL3+0vBTCowypRNl0vokvOIke370AjnNXN4Wc735JrW
	 kSjFpzLgVHLwG0ZNMW7HVDZHDItgw2/MsHXdyQrXefc5+pGR1pqaP87hP4Hg60iS7ko9c
	 9iNpcVnaDR1TIJzOEhA+XOe72C5tHcD+Vwk57IOiT6SbBHFHVbCl97ptfc8/+vysmpfo9
	 cp+b3/3NozX/9lQUsLC7N7FnTfR5Cfo45c82P1CQigddo9Fce/+/YHqTc72f9qRkUBI+u
	 P/pjLJ3PlZHVYAHe9ZyfMvj3YVwdWpZ+ZAkIMHSybYaOKfAdcioCvjF+7XsC8yaF/Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JBg7DdFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC4606A336
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 15:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JBg7DdFv
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9FF80200044;
	Fri, 18 Dec 2026 16:02:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797606157;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=r3/xI9xTrg9H6K0uA1rv9iCeNKDY0d5sGKa+0mbmrLs=;
	b=JBg7DdFvS6Y7I/H9UGxRvP6sjwuKocfd4m6HyX7bEfWPK6Tn5WR3IN8rmLHdHWp1W4L5LQ
	+7KzTm2ucE/s/MwPF5pxwB9tqBHtgArbvFdpO+QqvX0Q0D27vjlz0sOLrsFo0VH2+KLqyc
	HE1DPt+tQgeWFCqdw7KsSlo/pSnyw0wiC0a4a/dz33QjX1jpQwdqKNtBvsrtwIaYr+Wgd+
	S/JLDdVBoq/aiGSHim5S99ixuv4nlg80R6dJI7dLZMalMHYOLZO5nEEjpnoAUJafNz1+55
	//oAfnYvIFR6/47QJlKcGCPE057nsX7lyUEKBzKtDE+G7zv7WOtJ84ovG2nMbw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797606157; a=rsa-sha256;
	cv=none;
	b=C+k+KL78QZ/9RBHSAIgp/4/OrtW03m531aF7hRsayQVIlIXRQsj57+XVSOW7OvnGAX6aYo
	cc+bTrBysHo4zrzkCcflRRp+yJzowuZ1f1Iu3xw5G3QltQ4a9EhE28/0MYUcuQ+F2zDXOf
	18NI08TGzQjmmswoqGWHBRzrGd2hZq1I8Vbt4/XGvalczy/NmML3xLfUdWK89cMRkDIR3V
	tWwoiHJrTCTtTRhCy65Rl0LVWKsfAPX6GODjmgsqAfsCdMuhPrPNS4BzcxlFVRgKf3r5x6
	07iGdSFEywP6VMqf4Uk/6N/T47ljwTBlOBWrJcwlvnmn63Tp0mNE2oFX974CGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797606157;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=r3/xI9xTrg9H6K0uA1rv9iCeNKDY0d5sGKa+0mbmrLs=;
	b=Yd8FWfX37Gz6+8/Wr7Mo80ZDGfO9zw+H76yKmbPlcxYqJGAT9QF/bPyJV4+jwjWPB8fSjt
	P31ae7zCbCjLX1Arypkp04+Rzo6w44BqluwTXJ4mV/CYlmCp4CdtYPI+7E/5PaLMAvdoWa
	3+Nw4ZJbTA03wa6Q72RXqxrI9F7hPF5096iJ3eUszUawdZSHcvX6o8Zjigy8tGPrVATONN
	zVk0xabGgOVRjfca5Rqm2YTZzIAqi/BiWZwu7fqzKadnt8w+kV2D6ZvNT7ZNo5tVGQMJ7l
	62/PK9n1nIOBzN9PbdDnQ72HuPzFL4MQVXESHH1nRQ+LN5vhV9ermizRvHOEyQ==
Date: Fri, 18 Dec 2026 16:02:37 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 15/16] can: kvaser_usb: validate command format
 before parsing in hydra receive path
Message-ID: <20261218-ancient-influential-teal-4136b4-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-16-mkl@pengutronix.de>
 <sashiko-outbox-277847@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="wp7zgyuhojhmt75t"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277847@kernel.org>


--wp7zgyuhojhmt75t
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 15/16] can: kvaser_usb: validate command format
 before parsing in hydra receive path
MIME-Version: 1.0

On 18.12.2026 14:01:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] can: kvaser_usb: unratelimited dev_err() in hydra
>   read_bulk_callback()
> --
>
> commit 94e548de982c69746aaa1453884707c706920677
> Author: Cen Zhang (Microsoft Security FORGE Labs) <cenzhang@linux.microso=
ft.com>
>
> can: kvaser_usb: validate command format before parsing in hydra receive =
path
>
> This commit adds receive-path command length and format validation for
> Kvaser USB hydra devices in kvaser_usb_hydra_wait_cmd() and
> kvaser_usb_hydra_read_bulk_callback() to reject malformed or undersized
> extended commands.
>
> Link: https://patch.msgid.link/20260910135000.34796-1-cenzhang@linux.micr=
osoft.com
>
> > diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/driver=
s/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> > index 5b4c82bee084b..7274c10b978c1 100644
> > --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> > +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
>
> [ ... ]
>
> > @@ -2091,27 +2168,61 @@ static void kvaser_usb_hydra_read_bulk_callback=
(struct kvaser_usb *dev,
> >  	spin_lock_irqsave(usb_rx_leftover_lock, irq_flags);
> >  	usb_rx_leftover_len =3D card_data->usb_rx_leftover_len;
> >  	if (usb_rx_leftover_len) {
>
> [ ... ]
>
> > +		err =3D kvaser_usb_hydra_cmd_size_rx(cmd, usb_rx_leftover_len,
> > +						   &cmd_len);
> > +		if (err || cmd_len < usb_rx_leftover_len) {
> > +			dev_err(&dev->intf->dev, "Format error\n");
> > +			card_data->usb_rx_leftover_len =3D 0;
> > +			spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> > +			return;
> > +		}
>
> [ ... ]
>
> >  		if (remaining_bytes + usb_rx_leftover_len =3D=3D cmd_len) {
> > +			if (kvaser_usb_hydra_verify_cmd_size(cmd, cmd_len)) {
> > +				dev_err(&dev->intf->dev, "Format error\n");
> > +				card_data->usb_rx_leftover_len =3D 0;
> > +				spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> > +				return;
> > +			}
> > +
> >  			kvaser_usb_hydra_handle_cmd(dev, cmd);
> >  			usb_rx_leftover_len =3D 0;
> >  		} else {
> > @@ -2123,11 +2234,17 @@ static void kvaser_usb_hydra_read_bulk_callback=
(struct kvaser_usb *dev,
> >  	spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> >
> >  	while (pos < len) {
> > +		int err;
> > +
> >  		cmd =3D buf + pos;
> >
> > -		cmd_len =3D kvaser_usb_hydra_cmd_size(cmd);
> > +		err =3D kvaser_usb_hydra_cmd_size_rx(cmd, len - pos, &cmd_len);
> > +		if (err && err !=3D -EAGAIN) {
> > +			dev_err(&dev->intf->dev, "Format error\n");
> > +			return;
> > +		}
> >
> > -		if (pos + cmd_len > len) {
> > +		if (err =3D=3D -EAGAIN || pos + cmd_len > len) {
>
> [ ... ]
>
> > @@ -2145,6 +2262,11 @@ static void kvaser_usb_hydra_read_bulk_callback(=
struct kvaser_usb *dev,
> >  			break;
> >  		}
> >
> > +		if (kvaser_usb_hydra_verify_cmd_size(cmd, cmd_len)) {
> > +			dev_err(&dev->intf->dev, "Format error\n");
> > +			return;
> > +		}
> > +
> >  		kvaser_usb_hydra_handle_cmd(dev, cmd);
> >  		pos +=3D cmd_len;
> >  	}
>
> [Severity: Medium]
> Should these four new dev_err() calls use dev_err_ratelimited() instead?
>
> kvaser_usb_read_bulk_callback() invokes dev_read_bulk_callback() in atomic
> URB completion context and unconditionally resubmits each RX URB via
> usb_submit_urb().  A faulty or malicious USB device sending a stream of
> malformed extended commands can flood the kernel log and console.
>
> The first two calls also log while holding usb_rx_leftover_lock with IRQs
> disabled, risking IRQ-off stalls and softlockups on slow consoles.
>
> Both kvaser_usb_hydra_wait_cmd() and kvaser_usb_leaf_read_bulk_callback()
> already use dev_err_ratelimited() for this message.  Unlocking
> usb_rx_leftover_lock before logging would also avoid printing with IRQs
> disabled.

Good point.

I'll send an incremental patch to "net", probably next year, that
converts to dev_err_ratelimited() and released the spinlock before
printing the message.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--wp7zgyuhojhmt75t
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayVLBQAKCRDMOmT6rpmt
0uSeAP93q1i9Cy7GKMPttV2/7+ZfM9t9J5MGZwDVUJvlz5U0sAEA6bHxNXoPfzn5
0q9UIZ5kZ2OLjyWJ4Ko6Wf8mzQhXww8=
=Ys9q
-----END PGP SIGNATURE-----

--wp7zgyuhojhmt75t--
