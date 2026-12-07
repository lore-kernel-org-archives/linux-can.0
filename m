Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656947;
	b=maIw24HkQ236hOEqMloptfBPeQiJIOLcSMQIQTdxcvw5C2KGz7k3HB/etuA4mFnd8xIU
	 3s8R8D6mIF0WQwo9KYjzvca/mX6y8D7xmA2AdF21Uf7kCLV9nP1TWIJR4YGsHHJcO7rzd
	 xgbLefGGOhA9rt3SEbrzBJmTfrgaZqwFhWzNInulucDBI24McP0V2LmM7063T/OmWYXkt
	 ktIZ5Hq+dSfndhksW11gt4vW484P8NPKXiQxdemiJCPb6wVvDvpEPO0ZeVXvm4iDqcpnW
	 xp6lCxh9QOL031d3IRrfbLds4wgF+URDKG1JRM9RbHl7OPdI6kyxwE89dOdb0Toappg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656947;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DCe2hARrgPO2CJnhsfBCgboBNVkvUNSGk2VmGJ1QAec=;
	b=nGsF991ynAFSErSM7xQ1VVzgLLLa21HYl+QkA5ftLobUjrRcX+dwXQjpdG5UHjQCNyW3
	 xzLMzw3CM5twrXf/WU9omlztNizU5AoHXf9/OQ58QiENatkxxYlVLuzA4SU9ISO4/WvX/
	 rjSnKMoFQ4oPiHTE/zKaGjFK8TEGHuCWvvCCdsytjFLwW63xQ34MsIQD4wVgx1ax4Ie1W
	 LSYH2MREVd+8u/apvjCmWqdYlLWIMO60BnSBSzyvSUe6SOvL/kioVqe8e72m5iP2bbuZc
	 4Ox1G+kjgdAZZ3R63OrQg5CYsFzsnPlft6pYrF9S3afT8pUs+ApYhQFMcJV7znb+b7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv9uCVlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601F0606A692
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 15:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv9uCVlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26851F00936;
	Mon,  7 Dec 2026 15:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656947;
	bh=DCe2hARrgPO2CJnhsfBCgboBNVkvUNSGk2VmGJ1QAec=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Hv9uCVljIjhk5Ft8NtD6UBUF3k4a5P3QyogvshskkTZBFWcNkh7HlAY/Gcz7PEdyG
	 ebfstUhwXcRJxuSJmXOd1q/9R56b7YOPyu8ilNff0/joQoqMeILPCyy0h71riJwmUR
	 0DshGT5NcOmlV0paUnUzsjYk6EISxgGLER92ZTSBuqD/Ir6EUD32Lr+Z+Rn/D4fFCr
	 IYlyVzih10tLdmrPJ9rJt09eFC4Upsfs+jBRGnmioharbPrE9li+38IpOFux9bEgEi
	 xrGnWXhJYr5FNQxX5eoaxUF7tq/LIIep8YLMkPkAdUUIoq/8+Vl0Pkp9X+lHdLnJRA
	 HdaWxRxjjPpUw==
Subject: Re: [PATCH v17] can: j1939: fix "struct j1939_ecu" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Mon, 07 Dec 2026 15:22:26 +0000
Message-ID: <179665694650.3144.5593804593293582546@kernel.org>
In-Reply-To: <9118bc1c-d410-4db1-a19c-c522c18c2b03@I-love.SAKURA.ne.jp>
References: <9118bc1c-d410-4db1-a19c-c522c18c2b03@I-love.SAKURA.ne.jp>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds the first call_rcu() user in the j1939 module:
  __j1939_ecu_release() now queues __j1939_ecu_release_rcu().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a high-
  severity pre-existing bug that the patch knowingly leaves open…

--

can: j1939: fix "struct j1939_ecu" refcount leak

Once priv->rx_kref has dropped to zero, this patch turns
j1939_ecu_map_locked() into a no-op. That stops an ECU from being
re-mapped after j1939_ecu_unmap_all(). It also moves the netdev_put(),
kfree() and j1939_priv_put() part of __j1939_ecu_release() into an RCU
callback, to avoid a use-after-free of priv in j1939_ecu_timer_handler().

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-love.SAKURA.ne.jp/2-repro.c [1]
Link: https://lore.kernel.org/all/aa93c245-399c-499b-a89e-dddefbf42fcb@I-love.SAKURA.ne.jp/4-repro.c [2]

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index eb9a3fd847f42..7f4f854e30296 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -23,17 +23,24 @@
>   */
>  #define J1939_ECU_TIMER_RETRY_WARN 5
>  
> -static void __j1939_ecu_release(struct kref *kref)
> +static void __j1939_ecu_release_rcu(struct rcu_head *rcu)
>  {
> -	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
> +	struct j1939_ecu *ecu = container_of(rcu, struct j1939_ecu, rcu);
>  	struct j1939_priv *priv = ecu->priv;
>  
> -	list_del(&ecu->list);
>  	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
>  	kfree(ecu);
>  	j1939_priv_put(priv);
>  }
>  
> +static void __j1939_ecu_release(struct kref *kref)
> +{
> +	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
> +
> +	list_del(&ecu->list);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
patch leaves it open on purpose (Problem 4 in the commit message). Can
this list_del() run on priv->ecus without priv->lock held?

j1939_ac_recv() and j1939_ac_fixup() both drop their ECU reference with
no lock held:

net/can/j1939/address-claim.c:j1939_ac_recv() {
    ...
		ecu = j1939_ecu_get_by_addr(priv, skcb->addr.sa);
		if (ecu) {
			skcb->addr.src_name = ecu->name;
			j1939_ecu_put(ecu);
		}
    ...
}

net/can/j1939/address-claim.c:j1939_ac_fixup() {
    ...
		if (ecu->addr != skcb->addr.sa)
			/* hold further traffic for ecu, remove from parent */
			j1939_ecu_unmap(ecu);
		j1939_ecu_put(ecu);
    ...
}

As an example, take a remote ECU whose only reference is its ents[]
mapping:

CPU A
j1939_ac_recv()
  j1939_ecu_get_by_addr()          /* refcount 2 */

CPU B
j1939_ac_process()                 /* idle SA claim, same NAME */
  write_lock_bh(&priv->lock)
  j1939_ecu_unmap_locked(ecu)
  write_unlock_bh(&priv->lock)     /* refcount 1 */

CPU A
  j1939_ecu_put(ecu)               /* refcount 0, no lock held */
    __j1939_ecu_release()
      list_del(&ecu->list)

Meanwhile, other CPUs may be walking priv->ecus under read_lock in
j1939_ecu_find_by_name_locked(), or adding to it with list_add_tail()
in j1939_ecu_create_locked(). Could this corrupt the list, or make
those walkers dereference LIST_POISON pointers?

Moving kfree() to RCU doesn't help here. The list readers rely on
priv->lock, not RCU.

> +	call_rcu(&ecu->rcu, __j1939_ecu_release_rcu);

[Severity: Medium]
This is the first call_rcu() user in the j1939 module. Can
__j1939_ecu_release_rcu() still be pending when the module is unloaded?

The callback is in module text and calls
j1939_priv_put()->__j1939_priv_release(). j1939_module_exit() does not
wait for queued callbacks:

net/can/j1939/main.c:
static __exit void j1939_module_exit(void)
{
	can_proto_unregister(&j1939_can_proto);

	unregister_netdevice_notifier(&j1939_netdev_notifier);
}

free_module() only calls synchronize_rcu(). That waits for a grace
period, but not for queued callbacks to run.

Closing the last j1939 socket goes through
j1939_netdev_stop()->__j1939_rx_release()->j1939_ecu_unmap_all(). That
can drop the last ECU reference and queue the callback. A late ac_timer
handler can do the same.

The socket's module reference is released separately, so rmmod could
free the module text before __j1939_ecu_release_rcu() runs. With
CONFIG_RCU_LAZY the window gets wider.

The other CAN modules that use call_rcu() call rcu_barrier() on exit
(net/can/af_can.c, net/can/gw.c, net/can/bcm.c). Since this patch is
Cc: stable, should it also add an rcu_barrier() to j1939_module_exit()?

Related to this, the commit message says:

    However, this is a good direction because calling
    synchronize_rcu() from j1939_module_exit() can wait for completion of
    __j1939_ecu_release_rcu().

Is that accurate? synchronize_rcu() does not wait for callbacks already
queued with call_rcu(). rcu_barrier() is what gives that guarantee.

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/9118bc1c-d410-4db1-a19c-c522c18c2b03%40I-love.SAKURA.ne.jp
