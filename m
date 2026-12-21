Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862011;
	b=yBBNO8oHQGLouxZXJTcdQlwkuqXy4WTR4LUt9o9SsjAXTqu56jeYmgTeVy8H5kRzqEU9
	 LDLaG2dMKGEavIyIV560Ds1PjZDd5ALc3PUQL1O8ujerRYnv5zjrolQn8358vlbpv86WZ
	 579dWx1JGPDIM/HQ6zkrqQRIUVhuHHmQFuHyVqBWvlYjWuHwMihF1n1zqaT7ED9NAisqf
	 WPTLgK1g7Q00FH6weuM/Lmlf8qDM6fdmDONvhsnvAoYyChmxuWbBS01a/ldrC45GPtxIS
	 nLZ7pwrBW1Ka+GPgY8DO4EcTNK/H28gQuaAVa1n4O1VeX5rf5VihT+T9oNDqZlDsU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G+YG6y532lo8j9Xpe5o/4LJUk6rRcnyDk9DhaU3q8fs=;
	b=qz1l7Ufs+iHpfrptfq8xkQ00CwcGzrdYXDZrOiaARim3LC2UIPOBCdYzTi2t6jgVisFY
	 9y8o2F1Z5bzczAiGvhP7iRWMGkDhLlHC9abx2DHSPxdCG1sCwfQ0qsXN9LRw0k1Vu+dBq
	 4ms9gYcu2V6vxRXXXpnL2B7zEHuvFkR4yqSyAXyne5cj8Oo0/dLyqohbeLdNM4RJjsprr
	 WFwDNH9UMMMOwCifvgd8+n0tExPDrGkMxo7f/yShFxKk4Yu7A/gFaZiNL4rlPMnKmuqpy
	 eNSxwtCJ1yUnF/PZEW6qIbNluVULmqub1Q+CSDz60kg5hsIR4Aj9iFG3uUdox0PThLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afAiDsu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCBC606A333;
	Mon, 21 Dec 2026 14:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afAiDsu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDCE1F000DA;
	Mon, 21 Dec 2026 14:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862010;
	bh=G+YG6y532lo8j9Xpe5o/4LJUk6rRcnyDk9DhaU3q8fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=afAiDsu1DkCutv8nIymrdKAOwLPdMluuOnVnn5IkzxbLKTx1xxcevuLYQbMxKYBe1
	 zXqiBf78yfXkWkvLVEsREawVCU5a4H7O4Ik29krR2dmLXylgx/5wjaU1sU/+85mi3X
	 +kqUVGrJd5BIJvwHhHxGuZWF+XNvLioDdoimN2fQ6hnxnk0OazyqYtp13J5i0meLrn
	 RtROF4fgSRGlFYugiYGbWMF3sbhzRI/S5NmSt/TIXR/5t+8gat1b3VO5+VKYH59vwR
	 /eYDV2gPxYkURkLtDGBc9zZSKRYayr3ozHe9yypiT21UdDR4KuTUbxl1SsrIJHrhBP
	 km3+durkE0Sow==
Message-ID: <sashiko-outbox-281773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
 <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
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
Date: Mon, 21 Dec 2026 14:06:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] can: flexcan: double regs->esr read in flexcan_irq() breaks
  berr reporting
- [High] can: flexcan: flexcan_irq_mb() skips state polling, breaking
  error recovery
- [Medium] can: flexcan: redundant regs->esr MMIO read in flexcan_irq()
--

commit 2b296edc391cd38420e6ae99837ebd5ccc404498
Author: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

can: flexcan: use dedicated IRQ handlers for multi-IRQ platforms

This commit splits flexcan_irq() into separate helpers for mailbox,
state change, and bus error events, and registers dedicated IRQ handlers
for multi-IRQ platforms while keeping flexcan_irq() for single-IRQ
platforms.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index ee737d8bf5c67..11045496fcdc6 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -1199,6 +1229,68 @@ static irqreturn_t flexcan_irq(int irq, void *dev_=
id)
>  		}
>  	}
> =20
> +	return handled;
> +}
> +
> +/* Combined IRQ handler for single-IRQ platforms */
> +static irqreturn_t flexcan_irq(int irq, void *dev_id)
> +{
> +	struct net_device *dev =3D dev_id;
> +	struct flexcan_priv *priv =3D netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled =3D flexcan_do_mb(dev);
> +	handled |=3D flexcan_do_state(dev);
> +	handled |=3D flexcan_do_berr(dev);
> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}

[Severity: High]
Does calling flexcan_do_state() before flexcan_do_berr() break bus error
reporting?

In FlexCAN hardware, the FLEXCAN_ESR_ERR_BUS bits in regs->esr are
cleared on read.  flexcan_do_state() reads regs->esr first and ignores
those bits, so the second read in flexcan_do_berr() sees them as zero
and skips flexcan_irq_bus_err().

This regression drops bus error frames and error counter updates when
CAN_CTRLMODE_BERR_REPORTING is enabled on single-IRQ platforms, and can
also lose them on multi-IRQ platforms if flexcan_irq_boff() reads
regs->esr before flexcan_irq_berr().

flexcan_do_state() also toggles FLEXCAN_CTRL_ERR_MSK under
FLEXCAN_QUIRK_BROKEN_PERR_STATE before flexcan_do_berr() clears
FLEXCAN_ESR_ERR_INT, changing single-IRQ behavior despite the commit
message.

Reading regs->esr once and passing the value to both helpers would
preserve the clear-on-read bits.

> +
> +/* Mailbox IRQ handler for multi-IRQ platforms */
> +static irqreturn_t flexcan_irq_mb(int irq, void *dev_id)
> +{
> +	struct net_device *dev =3D dev_id;
> +	struct flexcan_priv *priv =3D netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled =3D flexcan_do_mb(dev);
> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}

[Severity: High]
Can skipping flexcan_do_state() in flexcan_irq_mb() leave the controller
stuck in CAN_STATE_ERROR_PASSIVE or CAN_STATE_ERROR_WARNING?

FlexCAN hardware raises no state-change interrupt when error counters
decrease during recovery, and flexcan_do_state() disables
FLEXCAN_CTRL_ERR_MSK upon entering CAN_STATE_ERROR_PASSIVE when bus
error reporting is off.

When the bus recovers via error-free frames on MCF5441X or S32G2, only
mailbox interrupts fire.  Without state polling in flexcan_irq_mb(),
priv->can.state stays stuck in error passive (or error warning with
FLEXCAN_CTRL_ERR_MSK left enabled) after error counters drop to zero.

> +
> +/* Bus error IRQ handler for multi-IRQ platforms */
> +static irqreturn_t flexcan_irq_berr(int irq, void *dev_id)
> +{
> +	struct net_device *dev =3D dev_id;
> +	struct flexcan_priv *priv =3D netdev_priv(dev);
> +	irqreturn_t handled;
> +
> +	handled =3D flexcan_do_berr(dev);
> +
> +	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_BROKEN_PERR_STATE)
> +		handled |=3D flexcan_do_state(dev);
> +
> +	if (handled)
> +		can_rx_offload_irq_finish(&priv->offload);
> +
> +	return handled;
> +}

[Severity: Medium]
Is the extra MMIO read of regs->esr here and in flexcan_irq() avoidable?

Both flexcan_irq() and flexcan_irq_berr() (with
FLEXCAN_QUIRK_BROKEN_PERR_STATE set, as on MCF5441X and S32G2) call
flexcan_do_state() and flexcan_do_berr() back to back, each issuing its
own uncached priv->read(&regs->esr) and write to &regs->esr.

This adds an extra ESR MMIO read on every single-IRQ interrupt and every
multi-IRQ bus error interrupt compared to the previous single read and
combined write.  Reading regs->esr once in the top-level handlers and
passing it down would avoid the extra hardirq MMIO access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-flexcan-s3=
2-v8-0-8c9c843df9ea@pengutronix.de?part=3D1
