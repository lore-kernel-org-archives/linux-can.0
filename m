Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764568;
	b=q71XeyVVDQbUOuh8PqEDVz87qUXgr0Eo94i26RM53YJS5tVrRmh+1qAgJ0jMyCeASiN7
	 O0+HzPNM64vpjnd7MGRJ+YaIb+HwiL7/T2yaMr+Qf8s9bqh9Osyyw4oVocuYtUO1HsLP3
	 3MsFbWAgWucdGGR4LNkHhIm4Y2V/dZ2DZCJ/+if025+0S+s0JrDHCsRBu58GtcVK4tupf
	 sUCRMgFFtnmSUJHldS7ddGVDSppbdZg107Sm4wxhu8ArPfvZcH6SHG50X0oizTjVs7FpY
	 A+wJNNEhDWc7tMKZoA0zJQcdiN4IBhUPzyidrwsjzKswReAWBuNo8fuH/Oy9ib9rS8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IR+bc4yfrZahKmoE3DRHp2Ed0R39VUjmNK6JCXObLtE=;
	b=FmF7p3UXPy/Bxly8+miezN/i1VQT8As62Ls6JUcNbl3eX3YNXTqwFbo9KBwkexzn7xcP
	 mLFpiF8jbVWV/viT1wCVCxXaoiqOgOhWrXT5OyfiST514HBTkjR2oXGGWuUsepyl15Kgy
	 0v59L4i9XnKJIv/aJkkbRL9woTyqEAaIJK9AjD6h4k5jHiCG5Xnhzwcs58Wkz5ZoHvEqB
	 9zLYDk0HHFQydHKmX+r8U4Kpxm/0e2bAfqtfY7jerPe8sj27JOpkHWSGut47VKyHXc5nU
	 VCiGx5Ev/jrxaw4zTI8VQjG9KsDuOTymQqTPquGvXJtOEpBfUDsM2Shq4w2IWIt0yPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dc/0T5bO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE9C606A31A;
	Sun, 20 Dec 2026 11:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc/0T5bO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BAB71F000D9;
	Sun, 20 Dec 2026 11:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764568;
	bh=IR+bc4yfrZahKmoE3DRHp2Ed0R39VUjmNK6JCXObLtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dc/0T5bOw4+WVtkHX8TtU3HM/K9tV5K5peJrKIyXDP1y/4Oeg0cg7gNeVkf9ulyUB
	 fDcB14vVuUR13kNA2fAnxUZvZy2od13FZ0kzMKEM0vC4rW9E95QRGD7JQfm9qOpA8R
	 dCm7zRWZCdtY5K+a+Gx3z8MVBQBjkS0fVAA9lO0LJm2qkjVRPHlp4K7VOeoUm+vQWH
	 xgAaqjksKatyfLqOJk9FtIvv72l4RLJ7Dm47blWaTM4S37StiYkjhR31Z1ap7a37Nz
	 I7M5ni6piOMRl2WDqrrjWuq8g3nZSNdA9Tf75gz7pA2p3dafFM+E2mwS5owcBkg63Y
	 3KmcMLqD743xA==
Message-ID: <sashiko-outbox-280277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 1/2] can: dev: export can_flush_echo_skb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261220105501.3650171-2-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
 <20261220105501.3650171-2-angelo.compagnucci@gmail.com>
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
Date: Sun, 20 Dec 2026 11:02:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: dev: exported can_flush_echo_skb() should use
  dev_kfree_skb_any()
- [Low] can: dev: exported can_flush_echo_skb() lacks locking and BQL
  documentation
--

commit 9735ce8a240aad7e1e314176f529f2f4e04a9499
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: dev: export can_flush_echo_skb()

This commit exports can_flush_echo_skb() with EXPORT_SYMBOL_GPL() so
CAN drivers can flush queued echo skbs directly.

> diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
> index 738d5968dfa68..382ca332b51b1 100644
> --- a/drivers/net/can/dev/skb.c
> +++ b/drivers/net/can/dev/skb.c
> @@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
>  		}
>  	}
>  }
> +EXPORT_SYMBOL_GPL(can_flush_echo_skb);

[Severity: Low]
Should can_flush_echo_skb() switch from kfree_skb() to
dev_kfree_skb_any() now that it is exported to drivers?

Every other exported echo skb helper in drivers/net/can/dev/skb.c uses
dev_kfree_skb_any() or dev_consume_skb_any().  Calling kfree_skb() from a
hardirq handler or under spin_lock_irqsave() hits
DEBUG_NET_WARN_ON_ONCE(in_hardirq()) in skb_release_head_state().

[Severity: Low]
Should can_flush_echo_skb() gain a comment documenting its locking and
BQL expectations before being exported?

Unlike sibling helpers can_put_echo_skb() and can_get_echo_skb(),
can_flush_echo_skb() has no function comment.  Calling it without
quiescing or serializing TX submission and completion races on
priv->echo_skb[] and can cause a double free or use-after-free.

In addition, can_flush_echo_skb() updates tx_dropped and
tx_aborted_errors without reporting flushed frame lengths, so BQL-enabled
drivers must also call netdev_reset_queue() to avoid leaking in-flight
byte accounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220105501.3650=
171-1-angelo.compagnucci@gmail.com?part=3D1
