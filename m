Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836779;
	b=XkiCLbsm/5ND7/V30dIGO+lEg5WSy3ga1g4UBJr+z6ypm7Qkie/2V/FhYZmS2tQt+JyK
	 Hf0KcdJcZfwdiCo6isTaIrbZQzWUZRz5BOKhKcZyZDel2Cr0OS1UF4qI89AnnHbabhTyF
	 MUL+36oD3nI839IZ3lSOAFt9cH4dR1XkleHODM8J2U4pyKvk2L72QgeJh4WJn8/AHHhbb
	 CtmgvM1+iQD1Jmwqlzkia78h4/h5chyYoGXcgrf8BdiapawrdpJw1bBR+Emfw57TGLG2o
	 wvxOu/NEcSP6piF7p46+5pBGeAJnUM5i6PZ7irDvdCDfpb10vO39OdIo4jGg2Zi3FIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836779;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1HQLMwjvje68gxwQQfb1Jfswa0p7r3ElC9T+8No5wdQ=;
	b=VvNl05ohQ3PPodYgRFrXlf4BRk1SnJ7w4goXcPuAJiApF186eBmv8vbYxjYI8S7qw3gp
	 o76nP6sHjxDuaw8PGRA74u7v9ayPyMsMzZLAki5pZIt5Fo5Et9NDl1Gnfs8LzrWRUr8vg
	 Tyl5ia6QoHy2aI4zbq9RUEKvsWQc8wfmhcPHMs72RoGszw1ijNOkHhQgciRwqtZd5lKRE
	 JYE2dVqF6rE5KR71edzB20RwPA/jAQSBHHqkTKKMaZrIEwdpRd9LJnMCs0iW8YsN2cQkV
	 u4xoPXSfDYor+T/WTf1CwS68Zftg2UiSOgOHIloSjKoTbly/CadNaOSmHgUnEX36mSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWW3TN2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D4F606A684
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 20:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWW3TN2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486E91F000D0;
	Fri,  1 Jan 2027 20:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836778;
	bh=1HQLMwjvje68gxwQQfb1Jfswa0p7r3ElC9T+8No5wdQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OWW3TN2rWD1n6XaAQJcmI2WbOTnbS3bsKjIgs4ZHei/gqO3dw7uiMOe7J7disojMQ
	 RAxAslqOlWYcY6OCovEdSLxmDtOEYYgsn/CXMKt7ynbMnIv7ZC4+UDLICKxIkP1rH+
	 /3LZTN3kGIIECN3gRq/s+7vdZRzVFqHZ1xnKsgdzyJ/HspuYW5vPAOUiqHF06HohBX
	 DGNKxjcJ0yqLkd7sbFhaScJTplZY0pog736HDBIX5LbRuZvllpboDqmVr74hOVqj2x
	 o7UyozxvHaGFOZP56C8h+VmXwSuXCVbJO4UXj0HN9F1pIe7kGZ3HNF9aRbve9DiNhf
	 f7g+wunSqyUsQ==
Subject: Re: [PATCH v21 1/4] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: robin@protonic.nl, o.rempel@pengutronix.de, kernel@pengutronix.de,
 socketcan@hartkopp.net, mkl@pengutronix.de, dev.kurt@vandijck-laurijssen.be,
 linux-can@vger.kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 20:52:57 +0000
Message-ID: <179883677780.3130.1065609222875825861@kernel.org>
In-Reply-To: <1a17fb7b-ef22-4058-9c6d-291eee536fc3@I-love.SAKURA.ne.jp>
References: <1a17fb7b-ef22-4058-9c6d-291eee536fc3@I-love.SAKURA.ne.jp>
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

- [Low] The patch adds a comment above j1939_ecu_put() in
  net/can/j1939/bus.c saying the caller must hold ecu->priv->lock for…
- [Low] In j1939_ac_fixup() (net/can/j1939/address-claim.c), the comment
  'hold further traffic for ecu, remove from parent' used to sit inside…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but an ECU that is
  unmapped while a local socket still references it keeps its old…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_ecu_unmap_by_name() (net/can/j1939/bus.c) does not cancel or…
- [Low] This problem wasn't introduced by this patch, but
  j1939_ecu_unmap_by_name() (net/can/j1939/bus.c) keeps returning…
- [Low] This problem wasn't introduced by this patch, but the comment
  'return both when failure & when successful' after…

--

can: j1939: fix possibility of list corruption in __j1939_ecu_release()

This commit stops j1939_ac_recv() and j1939_ac_fixup() from dropping an ECU
reference without priv->lock held for write, which could corrupt the ECU
list. It adds two helpers, j1939_ecu_assign_name() and
j1939_ecu_unmap_by_name(), that do the lookup and the assign or unmap under a
single lock hold. It also makes j1939_ecu_find_by_addr_locked() static and
removes helpers that are no longer used.

> diff --git a/net/can/j1939/address-claim.c b/net/can/j1939/address-claim.c
> index ca4ad6cdd5cbf..404bcdbaf9064 100644
> --- a/net/can/j1939/address-claim.c
> +++ b/net/can/j1939/address-claim.c
> @@ -84,20 +84,14 @@ int j1939_ac_fixup(struct j1939_priv *priv, struct sk_buff *skb)
>  
>  	/* network mgmt: address claiming msgs */
>  	if (skcb->addr.pgn == J1939_PGN_ADDRESS_CLAIMED) {
> -		struct j1939_ecu *ecu;
> -
>  		ret = j1939_ac_verify_outgoing(priv, skb);
>  		/* return both when failure & when successful */
>  		if (ret < 0)
>  			return ret;

[Severity: Low]
This isn't a problem introduced by this patch, but should the "return both
when failure & when successful" comment in j1939_ac_fixup()
(net/can/j1939/address-claim.c) be removed or corrected?

The function returns here only when ret < 0. When j1939_ac_verify_outgoing()
succeeds, execution continues into j1939_ecu_unmap_by_name(), which can itself
return -ENODEV if the source NAME is zero or has no registered ECU.

> -		ecu = j1939_ecu_get_by_name(priv, skcb->addr.src_name);
> -		if (!ecu)
> -			return -ENODEV;
> -
> -		if (ecu->addr != skcb->addr.sa)
> -			/* hold further traffic for ecu, remove from parent */
> -			j1939_ecu_unmap(ecu);
> -		j1939_ecu_put(ecu);
> +		/* hold further traffic for ecu, remove from parent */
> +		ret = j1939_ecu_unmap_by_name(priv, skcb->addr.src_name, skcb->addr.sa);

[Severity: Low]
This isn't a bug, but is the comment still accurate in j1939_ac_fixup()
(net/can/j1939/address-claim.c) now that it sits above an unconditional call?

It used to be inside the "if (ecu->addr != skcb->addr.sa)" branch. It now
reads as though every outgoing address claim unmaps the ECU, but when a NAME
re-sends a claim for the address it already holds, the helper does nothing:

net/can/j1939/bus.c:j1939_ecu_unmap_by_name() {
    ...
	if (ecu && ecu->addr != addr)
		j1939_ecu_unmap_locked(ecu);
    ...
}

The helper's name and signature also suggest "unmap this name at this
address", while addr means "do not unmap if the ECU already has this address".

Could the comment mention the condition, and could the meaning of addr be
documented at the helper?

> +		if (ret < 0)
> +			return ret;
>  	} else if (skcb->addr.src_name) {
>  		/* assign source address */
>  		addr = j1939_name_to_addr(priv, skcb->addr.src_name);

[ ... ]

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..7fb7c8c574f0b 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -34,6 +34,7 @@ static void __j1939_ecu_release(struct kref *kref)
>  	j1939_priv_put(priv);
>  }
>  
> +/* Caller must hold ecu->priv->lock for write, for __j1939_ecu_release() calls list_del(). */
>  void j1939_ecu_put(struct j1939_ecu *ecu)
>  {
>  	kref_put(&ecu->kref, __j1939_ecu_release);

[Severity: Low]
This isn't a bug, but could the rule in this new comment above j1939_ecu_put()
(net/can/j1939/bus.c) be checked by lockdep as well?

j1939_ecu_put() has no assertion. j1939_ecu_unmap_locked(), which writes
ent->ecu and ent->nusers and then calls j1939_ecu_put(), only has:

	lockdep_assert_held(&priv->lock);

That assertion is also satisfied by a read lock. All current callers of
j1939_ecu_put() hold the lock for write, but if a future caller dropped an ECU
reference under read_lock_bh(), lockdep would not warn.

Would lockdep_assert_held_write() in both functions match the documented rule?

[ ... ]

> @@ -303,6 +278,31 @@ u8 j1939_name_to_addr(struct j1939_priv *priv, name_t name)
>  	return addr;
>  }
>  

[ ... ]

> +int j1939_ecu_unmap_by_name(struct j1939_priv *priv, name_t name, u8 addr)
> +{
> +	struct j1939_ecu *ecu;
> +
> +	write_lock_bh(&priv->lock);
> +	ecu = name ? j1939_ecu_find_by_name_locked(priv, name) : NULL;
> +	if (ecu && ecu->addr != addr)
> +		j1939_ecu_unmap_locked(ecu);

[Severity: High]
This isn't a bug introduced by this patch, but can an ECU that is unmapped
while a local socket still references it become stuck in the unmapped state?

j1939_ecu_unmap_locked() (net/can/j1939/bus.c) clears the priv->ents[] entry
but leaves ecu->addr at the old value:

	ent = &priv->ents[ecu->addr];
	ent->ecu = NULL;
	ent->nusers -= ecu->nusers;
	j1939_ecu_put(ecu);

If the NAME then claims the same address again, j1939_ac_process()
(net/can/j1939/address-claim.c) takes this shortcut without checking that the
ECU is mapped or that a claim timer is pending:

	if (ecu && ecu->addr == skcb->addr.sa) {
		...
		goto out_ecu_put;
	}

For example, with a socket bound to NAME N, and N mapped at address A:

1. A Cannot Claim Address frame (SA 0xFE) carrying N is received from the bus
   or sent locally. N is unmapped, and ecu->addr stays A.
2. N claims A again. The shortcut is taken, so j1939_ecu_timer_start() is not
   called and N is not remapped.
3. j1939_name_to_addr() returns J1939_IDLE_ADDR for N, and j1939_ac_fixup()
   fails ordinary sends using N with -EADDRNOTAVAIL.

This appears to last until N claims a different address, or until every socket
bound to it is closed or rebound.

A NETDEV_DOWN/UP cycle with a NAME-bound socket left open looks like it has
the same result, through j1939_netdev_notify()->j1939_ecu_unmap_all().

Should the unmap path invalidate ecu->addr, or should the shortcut in
j1939_ac_process() also check that the ECU is mapped or has a claim pending?

[Severity: Medium]
This is a pre-existing issue, but should j1939_ecu_unmap_by_name()
(net/can/j1939/bus.c) also deal with a pending ecu->ac_timer?

If a local ECU sends a claim for address B while the 250 ms timer from its
earlier claim for address A is still running, can this happen?

1. The echoed claim for A sets ecu->addr = A and starts ac_timer in
   j1939_ac_process().
2. The claim for B is sent. The ECU is not yet in priv->ents[A], so
   j1939_ecu_unmap_locked() returns early and the timer stays armed.
3. The timer fires, and j1939_ecu_timer_handler()->j1939_ecu_map_locked() maps
   the ECU at A.
4. Until the claim for B is echoed back, j1939_name_to_addr() returns A, and
   other frames sent by NAME use the old source address.

j1939_send_one() calls j1939_ac_fixup() again just before can_send(), which
narrows the window but doesn't close it. If transmitting the claim for B
fails, the echo that would correct the mapping never arrives.

If j1939_ecu_timer_cancel() were called in this helper, note that it can drop
an ECU reference.

> +	write_unlock_bh(&priv->lock);
> +	return ecu ? 0 : -ENODEV;

[Severity: Low]
This isn't a bug introduced by this patch, but is -ENODEV the intended errno
from j1939_ecu_unmap_by_name() (net/can/j1939/bus.c) when the NAME is zero or
has no registered ECU?

It reaches userspace unchanged:

j1939_sk_sendmsg()
  j1939_sk_send_loop()
    j1939_tp_send()
      j1939_ac_fixup()
        j1939_ecu_unmap_by_name()

One way to trigger it is a socket bound with an address but no NAME, with
SO_BROADCAST set, that broadcasts J1939_PGN_ADDRESS_CLAIMED with eight zero
bytes.

Documentation/networking/j1939.rst describes ENODEV only for device lookup:

  - ``ENODEV``: No such device. This happens when the CAN network device cannot
    be found for the provided ``can_ifindex`` or if ``can_ifindex`` is 0.

NAME-related send failures are documented there under EADDRNOTAVAIL.

The previous code returned the same -ENODEV, so existing users may depend on
it. Would updating the documentation be the safer fix?

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/0416ef03-7d6c-40bc-9c78-d83b57a9ded7%40I-love.SAKURA.ne.jp
