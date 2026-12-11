Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986583;
	b=LLMGFSSZsF7Rh+pqIiKhh1K4JjcMAyyA23r+MXQVyVHIOMeyMMRzpFdx7n6HxLS5ITsP
	 JHqK1vuPHm/XwnLSRKq0oZ6xEMw3lw2iKACq/HFi69JDhjHTJoU92T1rJW7vT8GQAjVxg
	 CT5KZQlbSm5BrAIl9jZl/Sttpr9rBXUboanrcfIekIBZnZt6T5mVCQ4eqX6I6nLYqM8+n
	 ekb4oeo35OfENPFnBylkHWSJpFCLN5tIt6ISRJevD1vr3GGTnfbztwatSXEukbcnMQzP/
	 9P0eBeBro+tSWCKHSgb7w1IRng6MaV9FObkPTdLGZ3+6wruboBwqzhbWCmzMUkM3tbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RdXQHqEVzT8fW1aVYZdNqsvL3ojnTk6hDTrNb++9Oc=;
	b=145Z1eIMxqkgBsoDHcuXKF63q55cbRHblCqDO/X4EiBHyiwlrLgEVOhHx4o/3scUpHui
	 Jn/g177wE3SSdq1MCckKQPmSl/dbpKaSyG2UM4/RCWlBqhQ6PhaNi1g01Lj7lM7RpMeCp
	 PLevYtRXIhQ+4M+bUUibAsKlECHiSunjU9nrlXr27T+fpYb3UN2M4iHRH20ePMJ1+mvNh
	 ppZtUiz+kkgjfBHJ7w8clOQah325SzmmRuz7QadkHLTPfBbVyd0O50UyffWODJMzmwJzN
	 4fek91IsUHtlHXKzGzhASg1DPi5NJIKEKZr26hzoMI0Z/ztopPuvycPlsQgdh5+S0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhLvGaZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808FD606A31D
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 10:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhLvGaZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CADB41F0092B;
	Fri, 11 Dec 2026 10:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986583;
	bh=5RdXQHqEVzT8fW1aVYZdNqsvL3ojnTk6hDTrNb++9Oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhLvGaZBz2KbNpkZz0MC/kTT6OGejPPElpBkBLu3ICSXjoa5GpEj/Ru1JCN9kC9va
	 EYtDRjqN/d8WRVhU6E+ZFJrlRXMCjVMJYiqjPdp7IHhjXIUNOF/0CcG3mJtUr1LH2R
	 XxOn5IGIeToTJDHV5OQO35LNRQhPmURjiO09rLJci8H/qlojuvEe/yqB4l7DLeJFOv
	 Wz+xk10iWJM7DSLMiAwv19dSug3Y3UK+NeVTMLewQ4tpi8+w1UqLRVR0LHc/RWHCrA
	 JneayINQ2oZC8ANNQoaFkOVLSPgraDyvnDYBZjijS9piP9BxBjjCIzeGzWcITbGuwC
	 OQMSHk/GoLu2g==
Message-ID: <sashiko-outbox-263181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <8aa223d1-6feb-4e5f-8d60-d5959815f443@I-love.SAKURA.ne.jp>
References: <8aa223d1-6feb-4e5f-8d60-d5959815f443@I-love.SAKURA.ne.jp>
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
Date: Fri, 11 Dec 2026 10:56:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: j1939: unused ECU helpers and missing lockdep check on
  j1939_ecu_put()
--

commit aeec629ad7664eac2b0e1ff45af8c00191c5d1c6
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix possibility of list corruption in __j1939_ecu_release()

This commit wraps j1939_ecu_put() in j1939_ac_fixup() with priv->lock
held for write and adds j1939_ecu_assign_name() so j1939_ac_recv() can
copy ecu names under a read lock without taking a reference.

> diff --git a/net/can/j1939/address-claim.c b/net/can/j1939/address-claim.c
> index ca4ad6cdd5cbf..3a4fa93c0f0aa 100644
> --- a/net/can/j1939/address-claim.c
> +++ b/net/can/j1939/address-claim.c
> @@ -94,10 +94,12 @@ int j1939_ac_fixup(struct j1939_priv *priv, struct sk=
_buff *skb)
>  		if (!ecu)
>  			return -ENODEV;
> =20
> +		write_lock_bh(&priv->lock);
>  		if (ecu->addr !=3D skcb->addr.sa)
>  			/* hold further traffic for ecu, remove from parent */
> -			j1939_ecu_unmap(ecu);
> +			j1939_ecu_unmap_locked(ecu);
>  		j1939_ecu_put(ecu);
> +		write_unlock_bh(&priv->lock);
>  	} else if (skcb->addr.src_name) {
>  		/* assign source address */
>  		addr =3D j1939_name_to_addr(priv, skcb->addr.src_name);
> @@ -247,24 +249,15 @@ static void j1939_ac_process(struct j1939_priv *pri=
v, struct sk_buff *skb)
>  void j1939_ac_recv(struct j1939_priv *priv, struct sk_buff *skb)
>  {
>  	struct j1939_sk_buff_cb *skcb =3D j1939_skb_to_cb(skb);
> -	struct j1939_ecu *ecu;
> =20
>  	/* network mgmt */
>  	if (skcb->addr.pgn =3D=3D J1939_PGN_ADDRESS_CLAIMED) {
>  		j1939_ac_process(priv, skb);
>  	} else if (j1939_address_is_unicast(skcb->addr.sa)) {
>  		/* assign source name */
> -		ecu =3D j1939_ecu_get_by_addr(priv, skcb->addr.sa);
> -		if (ecu) {
> -			skcb->addr.src_name =3D ecu->name;
> -			j1939_ecu_put(ecu);
> -		}
> +		j1939_ecu_assign_name(priv, skcb->addr.sa, &skcb->addr.src_name);
>  	}
> =20
>  	/* assign destination name */
> -	ecu =3D j1939_ecu_get_by_addr(priv, skcb->addr.da);
> -	if (ecu) {
> -		skcb->addr.dst_name =3D ecu->name;
> -		j1939_ecu_put(ecu);
> -	}
> +	j1939_ecu_assign_name(priv, skcb->addr.da, &skcb->addr.dst_name);
>  }

[Severity: Low]
Can j1939_ecu_unmap() and j1939_ecu_get_by_addr() be removed now that
their last callers are gone?  Both contradict the write-lock contract:
j1939_ecu_get_by_addr() returns a refcounted ecu without priv->lock, and
j1939_ecu_unmap() unlocks ecu->priv->lock after j1939_ecu_put(ecu).

In j1939_ac_fixup(), j1939_ecu_get_by_name() takes and drops
read_lock_bh(&priv->lock) right before write_lock_bh(&priv->lock).
Using j1939_ecu_find_by_name_locked() under write_lock_bh(&priv->lock)
avoids double locking and removes the last j1939_ecu_get_by_name() user.

Also, j1939_ecu_put() lacks lockdep_assert_held_write(&ecu->priv->lock)
(and a _locked suffix), so lockdep will not catch future callers that
drop a reference without holding priv->lock for write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8aa223d1-6feb-4e5f-=
8d60-d5959815f443@I-love.SAKURA.ne.jp?part=3D1
