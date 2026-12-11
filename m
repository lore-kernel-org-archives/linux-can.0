Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980900;
	b=5io0XyC0CC/azkTe4HK7V7BWrZuzUnYUEEdeDYtw8B+lXAwtWpGmsMPpJtbZP4+VAM0N
	 SDxa6z1I9WthgdzaupV1vCS7TsvJ9NC+PKRxaMc1r6pdoeYqIo502LlVRuqbQvQMtNY41
	 isUbBz6jVzxuSnpsDDlgbIORhvmzaJ4N59+mUpKxT1Mbg57mRj/JvXFypI92vxT1ttoFO
	 2CiaIRvAGx3ceYMjtjTeRO63G6Wfvo0gXFeqebZKW+7SfaU34Yv9hhwqPzrvAxu/k/X0F
	 g3CmTOuOod2ZNvTXvp6OPqT4DvGmzNc+EGObc18L29LBYRRw3lIRimcAtNB5kgJTU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pFjk/7OidkAqamyyEpc8/+cd4rEIfXiMLRBxOMtc4Co=;
	b=0jnwXbaC5GbONZV/f5mcrvl0kMQddqWxZWsEKo+kYhgKBxO4UKb6EmT2fcx6m3juEqK5
	 YlBPBtBKWrwAjdHETERXX3+Ev9IMkbVUUBrdKs75s2gfovdkxue8Yv/FuZGC3o0dDGHXC
	 AtnFT8hbGG1+LHyyZDm8amLDcxHpR2pRXtKnA72gB49dY3RNXWgoKgcSIDkXzOEGbPiEv
	 heKMwHKso3J40KeBQKLvfZrBFxQG2Bk3U0wvr0oNEAh4Xd9A7cwj3wuXMnno9uwRS7gtt
	 1NaHtd9xuueoDegLIROEiy1IIDvzOaGzpn4TRLQTVWl0s/+S6w0rxNUDc6RuV51cEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gayUgvmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B70606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 09:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gayUgvmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0FF51F0092B;
	Fri, 11 Dec 2026 09:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980900;
	bh=pFjk/7OidkAqamyyEpc8/+cd4rEIfXiMLRBxOMtc4Co=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gayUgvmJUf4sbYhSWQ8SfuEEG9cuxojb3JXscrUE6NOdAh1V7J1Qp7tLPs4SExuHy
	 G6cVQy9O2LBM651dPFKTYEOmfBtZ6npagaw+PF639ikG9d6MR36MNCYudu+vEqHvMZ
	 9ZjCfHn6KofaKvBChjZI4pS3I6s4C23jAKwFJ51rYs6Xyy3zVcYqSRMQlr95B5XdtN
	 TYemyuy+XqnWfRJPb0QAZo+bsvgoWeXHhPqh1Hqbr+1mJqaxjcsX5lt8UWqKXq2K+u
	 3BOJJMcF3P0Xec8a2rTBbHA5A1Sc8eMGGE3aIwf3f7Vc+ZUNxvw2yAdzCem9XLFesT
	 JEWqEMAdN9Lew==
Message-ID: <sashiko-outbox-262992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: kvaser_usb: reject TX acknowledges for idle
 contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
References: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 09:21:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: kvaser_usb: side effects execute before rejecting
  spurious TX acks
--

commit d2a37b9856e85d91212893ceb03a736a2b63dab4
Author: Liu Chao <liuc63@xiaopeng.com>

can: kvaser_usb: reject TX acknowledges for idle contexts

This commit checks context->echo_index against dev->max_tx_urbs in
kvaser_usb_hydra_tx_acknowledge() and kvaser_usb_leaf_tx_acknowledge() so
spurious TX acknowledges for idle contexts are dropped before indexing
priv->can.echo_skb[].

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/=
net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> index 687911d764ded..558ec6feb713a 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> @@ -1213,6 +1213,14 @@ static void kvaser_usb_hydra_tx_acknowledge(const =
struct kvaser_usb *dev,
> =20
>  	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
> =20
> +	if (context->echo_index =3D=3D dev->max_tx_urbs) {
> +		spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
> +		dev_err_ratelimited(&dev->intf->dev,
> +				    "Spurious TX acknowledge (transid %u)\n",
> +				    transid);
> +		return;
> +	}
> +
>  	skb =3D priv->can.echo_skb[context->echo_index];
>  	if (skb)
>  		skb_hwtstamps(skb)->hwtstamp =3D kvaser_usb_hydra_ktime_from_cmd(dev->=
cfg, cmd);

[Severity: Medium]
Can a spurious TX acknowledge still trigger kvaser_usb_hydra_one_shot_fail()
before this check rejects it?

Earlier in kvaser_usb_hydra_tx_acknowledge(), the CMD_EXTENDED branch calls
kvaser_usb_hydra_one_shot_fail() when KVASER_USB_HYDRA_CF_FLAG_OSM_NACK or
KVASER_USB_HYDRA_CF_FLAG_ABL is set.  That injects a CAN error frame via
netif_rx() and increments tx_errors and arbitration_lost for an idle contex=
t.

Since one_shot_fail and is_err_frame are only used after
spin_unlock_irqrestore(), moving the CMD_EXTENDED handling after the
idle-context check avoids these side effects.

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c b/drivers/n=
et/can/usb/kvaser_usb/kvaser_usb_leaf.c
> index 909d0e919653f..97fa0d7225c3e 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
> @@ -1069,6 +1069,13 @@ static void kvaser_usb_leaf_tx_acknowledge(const s=
truct kvaser_usb *dev,
> =20
>  	spin_lock_irqsave(&priv->tx_contexts_lock, flags);
> =20
> +	if (context->echo_index =3D=3D dev->max_tx_urbs) {
> +		spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
> +		dev_err_ratelimited(&dev->intf->dev,
> +				    "Spurious TX acknowledge (tid %u)\n", tid);
> +		return;
> +	}
> +
>  	skb =3D priv->can.echo_skb[context->echo_index];
>  	if (skb)
>  		skb_hwtstamps(skb)->hwtstamp =3D hwtstamp;

[Severity: Medium]
Does kvaser_usb_leaf_tx_acknowledge() still clear CAN_STATE_BUS_OFF before
this check drops a spurious acknowledge?

Earlier in the function, the bus-off auto-restart block runs when
priv->can.restart_ms is set and priv->can.state =3D=3D CAN_STATE_BUS_OFF,
injecting CAN_ERR_RESTARTED, incrementing restarts, calling
netif_carrier_on(), and setting CAN_STATE_ERROR_ACTIVE.

Moving that block after the idle-context check prevents spurious acknowledg=
es
from falsely recovering the interface from bus-off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211090612.1807=
248-1-zhugl3@xiaopeng.com?part=3D1
