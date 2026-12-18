Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602516;
	b=zHcT5lggac/Bv9MJWuvMw90ldUYKu8ZQuDE8qZpo4CGWCkfc8L4hpDwGYks6zJ9DC7xh
	 6CJjhv6JUwvHuO9LgXqrYWrAPetwNMitqGllJwpsp/KsmhTdc9ZSGXkH3zcYkil2ZVFzH
	 ND3brlft6g1Ky14sX6mpKoqL7hsP9YA9c7/2M2b/RKz7umUuHdH8gYSIGNWOD5KChmmSG
	 ZjAQc2BTkWVnKa33xXobdal1Jnn6OOc8ufMKSkfrZLh4Rw5hJmqduxnICVBOzYWp+Gd2W
	 W/B5jZCW2+DT7frt+BIQRYKfrWALxTQGzbIvNKYB02bicV7bWueb/1jPhOXuW+VDUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yXs6GkUg3o7jZ/s+rFox2xIpmUJ+coaJBbOSks3gsXs=;
	b=tEqZtttpgPL9rroAIvZCVghVqZX7xfuICRYD8MJrB+/FukWJdunPwufopF1wo7wZlyzK
	 SOBBMpAiWRSCrjq2wxllu0b/44l9hm2suv4AhQgk7sKSgkP8dkSgPJg1gHyIjwtOtOyou
	 zuaihW9YCrJLCxWtAVGIeL4e6h4AWGsWUoaTh1BslLxdKxjsHXYRORxLE8Zmvd1ghtcD5
	 sks428pu4UvX+ySucRERCTxWvGFqra8yJdCmNM4lQXmCYLX68NyHu4c7lRGTKr+7jHUNS
	 nkYagPnvz96u8qUc0jSy97uTOoyM3fCI212kD13Rj/Elhi/1gRb3mn9hmnjxKTBk5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6S9ym3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133CF606A32D
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 14:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6S9ym3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B13E41F000DD;
	Fri, 18 Dec 2026 14:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602515;
	bh=yXs6GkUg3o7jZ/s+rFox2xIpmUJ+coaJBbOSks3gsXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n6S9ym3Flr0vVyzdf+2T9tRJGTKnhINT848DlWQMjLR9aesxtB7p+D5PkPw83phsa
	 dP1ewUvOK3zxO1ZZojaFY3Abo8Lg7WYsyJI0vEPrEXDPkQCUpmJIi5Edsb2fWN0LGt
	 euEOH/F41V1437OfEEPXc6e1SAnr7gWU1Fr58C8nHrIU+E55aQLjINT+Ldg+Nty2T5
	 Eq7p9uATDjdPCHoqhpD+Vrs/RyEm70b2YxaQzgLzboU8bUQw7K2xIS/Ovtrrv7+6nq
	 jbu+KJ8Jzmzry0CpMqWZYwJtVS3zE7enF5AH6BtFXf/PCtae/9P4RFE8IBz8Q8j/32
	 xJ6sLYgpY0+6g==
Message-ID: <sashiko-outbox-277845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 13/16] can: esd: acc_start_xmit(): avoid
 use-after-free of skb after can_put_echo_skb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218102036.781628-14-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-14-mkl@pengutronix.de>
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
Date: Fri, 18 Dec 2026 14:01:55 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] can: esd: incorrect endianness handling in acc_txq_put() [1]
--

commit 8af5c137078b2b5f157c450016bfdc7326cf669e
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: esd: acc_start_xmit(): avoid use-after-free of skb after can_put_echo_=
skb()

This commit splits acc_txq_put() into acc_txq_put() and acc_txq_start() so
that acc_start_xmit() loads the CAN payload into the controller before
calling can_put_echo_skb(), avoiding a use-after-free of skb->data.

Link: https://patch.msgid.link/20260929-esd-fix-skb-deref-v2-1-542e3e19fb25=
@pengutronix.de

> diff --git a/drivers/net/can/esd/esdacc.c b/drivers/net/can/esd/esdacc.c
> index 73e66f9a3781c..05d41ed34a02e 100644
> --- a/drivers/net/can/esd/esdacc.c
> +++ b/drivers/net/can/esd/esdacc.c
> @@ -62,14 +62,17 @@ static void acc_resetmode_leave(struct acc_core *core)
>  	acc_resetmode_entered(core);
>  }
> =20
> -static void acc_txq_put(struct acc_core *core, u32 acc_id, u32 acc_dlc,
> -			const void *data)
> +static void acc_txq_put(struct acc_core *core, u32 acc_dlc, const void *=
data)
>  {
>  	acc_write32_noswap(core, ACC_CORE_OF_TXFIFO_DATA_1,
>  			   *((const u32 *)(data + 4)));
>  	acc_write32_noswap(core, ACC_CORE_OF_TXFIFO_DATA_0,
>  			   *((const u32 *)data));

[Severity: High]
This problem wasn't introduced by this patch, but doesn't acc_txq_put()
reverse the CAN payload byte order [1] on big-endian systems?

acc_txq_put() reads data with a native u32 cast and writes it via
acc_write32_noswap(), which wraps iowrite32() in esdacc.h.  Because
iowrite32() converts to little-endian, big-endian CPUs byte-swap each
32-bit word, corrupting transmitted CAN frame payloads.

[1] https://sashiko.dev/#/bug/linux-af35807e-b071-459d-b0c7-96a543cdcdd9

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102036.7816=
28-1-mkl@pengutronix.de?part=3D13
