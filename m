Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861851;
	b=E/jSczaNV8UZvvSzuBtOk9PXBLaCtI73jKtO4cFalZE4IX1+6woRcWRonXnGwhF9uEUQ
	 RtkZQ0mAUqCfIVKg65lYY1UEK6wBl8PpF8dkiQmBevM72EQ+A1175CqVc0GW7Osbldzuy
	 MEMd3YZKc387MuUOfmjvgIDcrsQc46ZcbO9viyKqXTZARz6oQi0BmZy+/tna0vB4kEa+E
	 CfX8vgxVIgwiKmDJ78wX3HN/CDGEUIeNE/wOgDXi6e+mD4CMxSURKhrMgsRkcc/HvzQB2
	 RUWAREouDI8F6Fzk9+q0dy9KIUoh1jNV4tFs4s2mn7E+xqT//RbR4CTp3sct8o6SHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ApPQC2VQRgKG6FKiHIdV30SkpmCV2JqQlPNa7pCkifE=;
	b=BuSJCRWW6iruXbAKYaOxDTQetiijE5zZ1BBcQaYhf88rnDigdcYkHNR1w7FwvCM2OVzP
	 fi+XvAg57pNnO/xVot8CUiTRMA9oPMntAKA+RMoSFV09zpBFhFSKgmTNx0Q/JLY0A588G
	 0IwsuJM4cZ4I8KZ4+xQoZ7CSJIHPQTcCY1w+0USsbgapfUBLJQKYxhuKY7E+RppLIS6kv
	 TvEWZBhFSzaAwqjIDsuFlMyyVhpmfYqt29Iym8KeDH+ChwrVlDBLZbqaCR7XH5NIrtosK
	 GgIRFkHUR9P1aCXcVbbSg4wzcmcuz5s3Oa4dsZfDot3v+3J7kI9IyloxAC1kwpmg6Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aB+0PSA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08425606A31A;
	Mon, 21 Dec 2026 14:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aB+0PSA3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472B21F000D9;
	Mon, 21 Dec 2026 14:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861850;
	bh=ApPQC2VQRgKG6FKiHIdV30SkpmCV2JqQlPNa7pCkifE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aB+0PSA3WaoJSzxKGquZp7gG1REvxZ5cNUAzp9neEtOILuffNmyYi3yMoAq3lXFwW
	 90Gh+f3R4CI1bUsSV7QVs0pBQqzyPGzhDZUsnExRhF54u9HUJE06ozNZk/tjOoFNqQ
	 jymT4kgc5PCBsnxTqt07dBv/WuqTj8fUief0weZASRyrsBtUAkIBCcoX9YZ7/eCGB8
	 pGqreHxIrVmfAHBkXJAake0IqBaStsX/uSIc8sFQzDVfYYpFu5EhhhTqCxiAzC74Dd
	 Ooqnghwybbag3WGclKbc0Kcmd93PBkXL10mZg9L6jhgFsPARsbnltynw7NuHCpj7cs
	 vbNBNEl/T4NAw==
Message-ID: <sashiko-outbox-281767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] can: flexcan: split rx/tx masks per mailbox IRQ
 line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-3-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
 <20261221-flexcan-s32-v8-3-8c9c843df9ea@pengutronix.de>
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
Date: Mon, 21 Dec 2026 14:04:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: flexcan: duplicate flexcan_read_reg_iflag_rx() and _tx()
  wrappers
--

commit 1a18d6a7acc6d147f34c8e84f49cd86db99df95e
Author: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

can: flexcan: split rx/tx masks per mailbox IRQ line

This commit splits the mailbox RX and TX masks between the primary and
secondary mailbox IRQ lines on platforms with FLEXCAN_QUIRK_SECONDARY_MB_IRQ
by passing an explicit mb_mask parameter to flexcan_do_mb().

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index 1d1aff644e1b3..3716a208082ea 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -968,14 +974,16 @@ static inline void flexcan_write64(struct flexcan_p=
riv *priv, u64 val, void __io
>  		priv->write(lower_32_bits(val), addr);
>  }
> =20
> -static inline u64 flexcan_read_reg_iflag_rx(struct flexcan_priv *priv)
> +static inline u64 flexcan_read_reg_iflag_rx(struct flexcan_priv *priv,
> +					    u64 rx_mask)
>  {
> -	return flexcan_read64_mask(priv, &priv->regs->iflag1, priv->rx_mask);
> +	return flexcan_read64_mask(priv, &priv->regs->iflag1, rx_mask);
>  }
> =20
> -static inline u64 flexcan_read_reg_iflag_tx(struct flexcan_priv *priv)
> +static inline u64 flexcan_read_reg_iflag_tx(struct flexcan_priv *priv,
> +					    u64 tx_mask)
>  {
> -	return flexcan_read64_mask(priv, &priv->regs->iflag1, priv->tx_mask);
> +	return flexcan_read64_mask(priv, &priv->regs->iflag1, tx_mask);
>  }

[Severity: Low]
Can flexcan_read_reg_iflag_rx() and flexcan_read_reg_iflag_tx() be collapsed
into a single helper now that both take an explicit mask?

Both wrappers have identical one-line bodies forwarding to
flexcan_read64_mask(priv, &priv->regs->iflag1, mask), and each is only call=
ed
once in flexcan_do_mb().  A single flexcan_read_reg_iflag() helper, or call=
ing
flexcan_read64_mask() directly, would avoid the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-flexcan-s3=
2-v8-0-8c9c843df9ea@pengutronix.de?part=3D3
