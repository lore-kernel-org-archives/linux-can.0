Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997943;
	b=mOOAXFEVkWeeglTUuV6suXyjb83rbpvJFmLRDS2Ln+sIfhEffta/45PuI+r9GGsonLnz
	 QeRDEzQNfVfTMo+QDDb8JsGN2pO/8wk3qhKruUSkB2mSSlOC4Gmkn/alMd1V55NpWPSN1
	 2uDsPMLsr4+6/QgMpWF/++9s+HsB1G4/wx9iavUeekiUTlpyCN907y6IAhHULUGY+lPiP
	 Q7BORYm5XqDtjBihUTpR/uPMeoFV+0W2XSdpdIkXmFhNQOdBxOzu/RQnc5wCTN+wvgrKA
	 YHmOrJSHM56tsWRHbViRi6UPTFdpQKZ2URJethkXtdztWx2gtuS68yetBx2IKiC6TYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z/zK60AEr7r58JUXzw4cA5+9/hjR4hp6hUPn7pMLS8U=;
	b=P2MdY/84KoQCB04TC8B4xv6/BXrzCDcqepqSeSaj1tT6oNvjg0yXxpz9glwhrPaNitew
	 H+ThAl0rSIUqauyoev8De9lc2empNFZ/o19jIWN8pchcB9/WFiZGP0x3vxYQi3NybQxi3
	 1GISiJrlxXbOHwoAVMxOjGskYJGLvDNdacYOWfl4lMp1OwhZuda0zOHPL+D88C0Jm1dzN
	 K+xzkZEnBDDdkW97D7c15dNAx15Ci8ddOVH5j8DXt7Px1kWNKrGoGNwHGbMVlnXURrH7i
	 FhO8LS65hRecfOM/J51FjFUeF8UpPtQMvtkJ1QEgmXGMfjB6qb1fmYNEXGH2yuiL5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5IWi7KJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24963606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 14:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5IWi7KJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0D21F0093B;
	Fri, 11 Dec 2026 14:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997942;
	bh=z/zK60AEr7r58JUXzw4cA5+9/hjR4hp6hUPn7pMLS8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5IWi7KJfaAE5YJ/qPE4bC8uxNDqY3e5w8IZdz5siQHhYDrl4pYZyCNkbXFSD5Crt
	 GdywckrJ/qd5GBikd2AMjZLpsVmoz5tVlh99LHZxvEkzQvCkdB6T3Kcl6dlbG+9cUJ
	 ruxbSSp6r96HJMoP7+lyq/9peLFAKU38icl/W0bgpFEFzvALhAI6qKKvXY2FyzXJRK
	 ndPKGJITGJFwJZHagyGbuaovBnyhn/BnHZE+TYTyqi1YDPqylYY9fIfasVazUE+dwb
	 yK9RGwexKNqirvaEqvdktxMInjmy+c/amPfZkfdokQoqm5mWlbE8YEs2lZUms8v7bc
	 hltsB8J6Omr8w==
Message-ID: <sashiko-outbox-263610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] can: hi311x: Hold hi3110_lock across
 CAN_MODE_START in hi3110_do_set_mode()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211134857.3855305-4-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
 <20261211134857.3855305-4-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 14:05:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: hi311x: commit message omits close_candev() reorderings
--

commit b7589bcd885a032ab9d47a4c056fbee57c58f6fe
Author: Lee Jones <lee@kernel.org>

> can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode=
()
>
> hi3110_do_set_mode() calls hi3110_clean() and updates driver state
> without holding priv->hi3110_lock.  This races with
> hi3110_tx_work_handler(), which holds priv->hi3110_lock and can
> concurrently touch or free priv->tx_skb, leading to a double-free.
>
> Hold priv->hi3110_lock around hi3110_clean() and the restart state
> updates in hi3110_do_set_mode().
>
> Fixes: 57e83fb9b746 ("can: hi311x: Add Holt HI-311x CAN driver")
> Closes: https://sashiko.dev/#/bug/linux-5c2b4914-3107-4f02-ac3f-e3a852de8=
e89
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

[Severity: Low]
Should the commit message also describe the two close_candev() reorderings?

In hi3110_stop(), close_candev(net) is moved after priv->force_quit =3D 1 a=
nd
free_irq(spi->irq, priv) so hi3110_can_ist() finishes before
priv->can.restart_work is cancelled.

In hi3110_open(), close_candev(net) is moved after
mutex_unlock(&priv->hi3110_lock) on the error path to avoid an ABBA deadlock
with can_restart_work() -> hi3110_do_set_mode().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211134857.3855=
305-1-lee@kernel.org?part=3D3
