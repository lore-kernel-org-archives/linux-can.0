Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997297;
	b=tSHr9LR+8nMBY3ywne4/bSSMob/iCxdja1GNuQFXtedqiAegOlI+4U0fhmJ1BF99G9BA
	 VB/QE5eu2TvWrJX9ODMvc7BF8absBuqm0BOzwozwNkEKDA0ZzKrFTDSVhLSOcBWyI6M0A
	 R+dzHZZb3hbZNE6EfgxS6Tir7+MTWq9ErPOZxudSnE/p+Rgh6JcRGK2rvSBR47mfN7J4v
	 f/12rQTE9m37exeenxmi9evVsPCTs5i9PSqxcvQjBS+kkjElWjqQbXMZD2YPfc7Jhdbvu
	 x3vbm5IU3t1c/02KwZ0n64JpQw52WsSgArKUJnFNfChRnGFiyRvmraYLGJfJP32zsrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997297;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l/PXphFPuk5tO5eElz1ShlIl+WlxNxgmJfxfbVUcN6g=;
	b=He27J/WKI+WBaWlnKvmL3s+L3/w5mqhQHYOn1Of0i6d66LGTieaeA7XTfnAqhfH4z7cn
	 Llp+WAHvaM0u6RwIfA6kXV9hPjaE57uB6s14qeGITDjc/vBurWqZcezrQsJVXvaluBpBq
	 J3o6nyRwyD7oryYUfkqA7Y3GqzQymehUsw57MWNWsQC23K4opRxj5YSU6HvtVR23VTYB6
	 bQQhWLDllOtIDpE8d24Ydn6oHcD4vZu0bvJ0xmMSNGA642Kla3skK74Ikv2zXLkYiwtF3
	 CGOt+q6zKSbfRB8/PJiOO64J2RlBnkGYPAiTCPLGOdRiFftKNtLcSwo0rgURG5VKGfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caHVJaJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E992B606A31A;
	Wed, 23 Dec 2026 03:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caHVJaJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF451F000D9;
	Wed, 23 Dec 2026 03:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997296;
	bh=l/PXphFPuk5tO5eElz1ShlIl+WlxNxgmJfxfbVUcN6g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=caHVJaJzgoatg5zVxeuILFMxa2OwLK/M3bcRNkFd7anamMgtaVHrcXz8huvkS9YRH
	 VQBUKgRgbLt9Zy4kFs90pp9uUAcuok5np4LFinHAV5A/Xr4EjchCWVFEz9Voaz/duv
	 I/8vfZvkCSE1riTp8BGni5axAYp4n21o5AV7t+JZc70en9ewQugknxqUU9DsMUe328
	 h2Dn9Rrbs7QIlClEw1jhk5iRc0uCjKjRqDAA1Hp4M/6Y3zblMZnThG0GP03xncIT3Q
	 faLmdxwObcKOWycfMAbWdykqs4UOQ27tB7WOuBe5fjr9vJp5QV9YdeKlWHsTZqJwvT
	 PlDDQZs73CsBA==
Subject: Re: [PATCH v8 2/6] can: flexcan: disable all IRQ lines in
 flexcan_chip_interrupts_enable()
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org,
 ciprianmarian.costea@oss.nxp.com, haibo.chen@nxp.com, eballetb@redhat.com,
 andra.ilie@nxp.com, larisa.grigore@nxp.com, conor.dooley@microchip.com,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 03:41:35 +0000
Message-ID: <179799729554.3130.4283241226421825659@kernel.org>
In-Reply-To: <20261221-flexcan-s32-v8-2-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-2-8c9c843df9ea@pengutronix.de>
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

- [Low] The commit "can: flexcan: disable all IRQ lines in
  flexcan_chip_interrupts_enable()" fixes a real race but has no Fixes:…

Pre-existing issues:
- [Low] flexcan_chip_interrupts_disable()
  (drivers/net/can/flexcan/flexcan-core.c, lines 1567-1576) writes…

--

can: flexcan: disable all IRQ lines in flexcan_chip_interrupts_enable()

On multi-IRQ platforms (S32G2, MCF5441X), this patch disables the boff,
err and secondary-mb IRQ lines in addition to the primary one while
flexcan_chip_interrupts_enable() writes the CTRL and IMASK registers.
Before this, only dev->irq was disabled around those writes.

> Disable all registered IRQ lines around the IMASK/CTRL writes. This
> also fixes the resume path, which calls this function.

[Severity: Low]

Should this patch have a Fixes: tag, and maybe a stable Cc?

Before this patch, flexcan_chip_interrupts_enable() guarded only dev->irq.
Two later commits added more IRQ lines:

  d9cead75b1c6 ("can: flexcan: add mcf5441x support") added the boff/err
  lines with FLEXCAN_QUIRK_NR_IRQ_3.

  8c652cf030a7 ("can: flexcan: Add quirk to handle separate interrupt
  lines for mailboxes") added the secondary mailbox line with
  FLEXCAN_QUIRK_SECONDARY_MB_IRQ.

Neither commit extended the disable_irq()/enable_irq() pair.

MCF5441X and S32G2 both set FLEXCAN_QUIRK_BROKEN_PERR_STATE. On those
parts, a handler on the boff/err lines can reach flexcan_do_state(),
which calls flexcan_error_irq_enable() or flexcan_error_irq_disable().
Both of those rewrite all of CTRL from reg_ctrl_default. That write can
collide with the CTRL write in flexcan_chip_interrupts_enable(), and the
ERR_MSK setting chosen by the state workaround can be lost.

The previous patch in the series, "can: flexcan: use dedicated IRQ
handlers for multi-IRQ platforms", carries Fixes: d9cead75b1c6. This
patch applies and works without that one. Without its own tag, stable
kernels that contain either commit would not pick it up.

The commit message also names only the resume path. Could it mention
flexcan_open() and the bus-off restart in flexcan_set_mode() as well?

flexcan_set_mode() {
    case CAN_MODE_START:
        err = flexcan_chip_start(dev);
        ...
        flexcan_chip_interrupts_enable(dev);
}

State handlers are most likely to be running during that restart.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index 11045496fcdc6..1d1aff644e1b3 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -1540,14 +1540,28 @@ static void flexcan_chip_interrupts_enable(const struct net_device *dev)

[ ... ]

>  	enable_irq(dev->irq);
> +	if (quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
> +		enable_irq(priv->irq_secondary_mb);
> +	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
> +		enable_irq(priv->irq_boff);
> +		enable_irq(priv->irq_err);
> +	}
>  }
>  
>  static void flexcan_chip_interrupts_disable(const struct net_device *dev)

[Severity: Low]

This is a pre-existing issue and was not introduced by this patch.
flexcan_chip_interrupts_disable() writes IMASK2, IMASK1 and CTRL without
disabling or synchronizing any IRQ line, on both single-IRQ and multi-IRQ
platforms:

flexcan_chip_interrupts_disable() {
    ...
	priv->write(0, &regs->imask2);
	priv->write(0, &regs->imask1);
	priv->write(priv->reg_ctrl_default & ~FLEXCAN_CTRL_ERR_ALL,
		    &regs->ctrl);
}

Suppose a state handler is already running on another CPU on a
BROKEN_PERR_STATE part:

flexcan_irq() / flexcan_irq_boff() / flexcan_irq_berr()
  -> flexcan_do_state()
    -> flexcan_error_irq_enable() / flexcan_error_irq_disable()

Its CTRL write is based on reg_ctrl_default, which includes
FLEXCAN_CTRL_ERR_STATE. Could that write land after the one in
flexcan_close()? If so, the error/state sources would be armed again
while the driver thinks they are masked.

The impact looks small. In flexcan_close(), free_irq() synchronizes with
the handler right afterwards. flexcan_chip_stop_disable_on_error() then
freezes and disables the module. In flexcan_suspend(), flexcan_chip_stop()
runs before flexcan_chip_interrupts_disable(). At worst there could be a
brief spurious interrupt on a shared line between free_irq() and the chip
stop.

The disable path has had no IRQ guard since commit 1c5e6dbe4c4f.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-flexcan-s32-v8-0-8c9c843df9ea%40pengutronix.de
