Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937454;
	b=aR0owavq86RZf9ugW6YKHsASJY98V7dEN5G8zHUsJ9eBQqPh/wLqgFRi0n3HPQpEicYW
	 hhzCYVBgLohjYdnkJCfXL9MdmYGT3r57VWJabMsLiXWk+Bx1iDhH0tXXUJLrebwPfJK1v
	 5+n2LFlDbJf0IQ2yX85WWUivfZYYFWDPtOIgxHirTSSHbFkJos309He7errlL3yLt17yO
	 yrEr/QEFhc4Q6E7sV6KYFmFPhJt03nQgQ6mTWjcPdRyekSCk45MFMbYwHthmrXS5YrBE4
	 CAxZjc+pjuvD0s41lZeRcWb0giIZ86eMKXBrRpLjNn2BAg9JTrdegXHLh+2lf/yTWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BRzj+AbsWxuXWPfu1GfU8ojCsgGVH/THQaYdt+inCr4=;
	b=gAe1tVU1nHN98yJS9GQYOD4IiFigWG38Nbun2o+Ub6AfZyi8Ax+Cna9xFQAL9kAO1/TC
	 e+PTU4pi2JqdhhQ3SpU9biSIn+rRhOxyBucwiPV0Za/RkLh5mv4odQlQm1S4vhog6SXUD
	 QaxV1G1Zs5DsHT5SherrTyRuRTipZjh5TcK81pszZhllHc0H+u4mY4XjquBzCcGLqF5HH
	 ttRtqZh1DSYc9heZ8gZTX8OxOzDTpgFQagWbwtARGIM+l7QijVhPQSdEsq13JtibrBsBk
	 ex9Iqw6fSL7fLRdXUOvfsLVw0edthBFs3M2khs3DChNyrEIXrqXAt5xJPsuSqbi/8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z05d/evg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5D9606A31A;
	Tue, 22 Dec 2026 11:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z05d/evg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED97A1F000D9;
	Tue, 22 Dec 2026 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937454;
	bh=BRzj+AbsWxuXWPfu1GfU8ojCsgGVH/THQaYdt+inCr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z05d/evgLM+iGKAvml2iCvIr17opZa4at7jUHg5Vb1fcZp6ANFVj4uEj6MQ152pyi
	 vHOG5dVLHOlqMybkeSWiTtR068ThPLfX/TUskbJJ8ExhWqTBL5MZtNe7I9+kkx4b1A
	 uXq2SZ4kb4OXwkzzAtcaWO8/CglZUbakUAUj67dIyZhR+h6nYOsQ+s/kZrSo2Y90Lo
	 K19cGOZPlDMEKVGb6GcSL1Wp63f0JLFxXTafiw8jatOihP7HpgrItl14QyvMUVyN5M
	 y1NvxUtbC6KGHtScLr9UUkgceIHwAQ9eZZzY519HOWn3bzoeKGOk91RZHonM3FF04l
	 /hKTY28rrNR1w==
Message-ID: <sashiko-outbox-284175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v4 1/2] can: dev: export can_flush_echo_skb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-can@vger.kernel.org, linux-sunxi@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
 <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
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
Date: Tue, 22 Dec 2026 11:04:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: dev: can_flush_echo_skb() uses kfree_skb() instead of
  dev_kfree_skb_any()
--

commit 8330696a8cf986f50cff756b17fa754a7c34f246
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

can: dev: export can_flush_echo_skb()

This commit exports can_flush_echo_skb() for use by CAN drivers and adds
kernel-doc describing its caller requirements.

> diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
> index 738d5968dfa68..33c1d2e5e9f29 100644
> --- a/drivers/net/can/dev/skb.c
> +++ b/drivers/net/can/dev/skb.c
> @@ -24,6 +24,19 @@ MODULE_AUTHOR("Wolfgang Grandegger <wg@grandegger.com>=
");
>   * the IFF_ECHO remains clear in dev->flags. This causes the PF_CAN core
>   * to perform the echo as a fallback solution.
>   */
> +
> +/**
> + * can_flush_echo_skb() - Free all the pending echo skbs
> + * @dev: CAN network device
> + *
> + * Each freed skb is counted in tx_dropped and tx_aborted_errors.
> + *
> + * The caller must make sure that no xmit and no TX completion use the
> + * echo skbs at the same time. A driver with BQL must also call
> + * netdev_reset_queue().
> + *
> + * Context: Process or softirq context.
> + */
>  void can_flush_echo_skb(struct net_device *dev)
>  {
>  	struct can_priv *priv =3D netdev_priv(dev);
> @@ -39,6 +52,7 @@ void can_flush_echo_skb(struct net_device *dev)
>  		}
>  	}
>  }
> +EXPORT_SYMBOL_GPL(can_flush_echo_skb);

[Severity: Low]
Should can_flush_echo_skb() use dev_kfree_skb_any() instead of kfree_skb()
now that it is exported to drivers?

can_flush_echo_skb() still calls kfree_skb(), which is forbidden when
in_hardirq() or irqs_disabled().  A driver in process or softirq context
holding spin_lock_irqsave() to serialize against TX completion would match
the documented context while violating that contract.

All other exported echo skb helpers in drivers/net/can/dev/skb.c use
dev_kfree_skb_any() or dev_consume_skb_any().  Switching to
dev_kfree_skb_any() and updating the Context line to "Any context." would
keep the API consistent and safe under spin_lock_irqsave().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222105708.1119=
102-1-angelo.compagnucci@gmail.com?part=3D1
