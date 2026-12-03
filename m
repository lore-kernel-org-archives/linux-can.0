Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289554;
	b=4vykSHK1YcINJhEyXzZFvZxto6mIgTj6bKFJc5YgxpHZF6REQEmcZBe8BoVGs5KOdfQb
	 u5rq/ImDzVfipAe7OlLw6jrl0vR9o48ShMsMutLvcnQnvNNOmbD95kBsRO0emSfJxTlo0
	 Hvc7wTuTVC+Xz2a+yHENIbvsnrAuWjMLRKU4grHdEM4H1bLYoa2f1C2Lbmi78A1M7LUaS
	 opVc4YR3vUW0Q1os0nGgvKPVdJbvpwStrJK5FIjrfC66Sh7G+UYfcy+YVuSbIL4A4EIoT
	 rFYJhlPN0sMUCCJmkSyR2pz2wrYUNFQjqxBadBkkasP+nP0GTG6T0nBW1h+IQ8hZatw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oT39msIa8zk2nukq1ceJ3S7k0RDJ2lJ5jVNz+opUSpg=;
	b=qHSO0mApolnv3cUhI62SUfiCg7KI1ygAKjRS69qbQJPwWLZ8Xejb5MX0A78wk6Dd+Nf6
	 W9N9jG3oK41/76eAGJKYxbeg16F5IXeLKYHvDZN6tmuQ2GkOJO6PucS/pA1IlFoGGIuPz
	 5QvcR6XtWzyl7rn72eOHjweKN7kEqFTBipNX64OmRTVi2SMBRd4UaioKp9mVJeEY1SqPx
	 o83PB6QcXz7b4CPsAo5i7bQqQA6t8sQe0EqvmuXz7hiRxXGtgbQcJuuxJK2/YBMJ2rRlV
	 tF0ssu4ZRUb3tFZbRk0jmUCgl6cEyndY9FIaKH10qv+16bGVsfi+HETdMil1tipf5nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EnkqBPjI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE9F606A68C
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 09:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE9F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EnkqBPjI
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DACCF2024C3;
	Thu, 03 Dec 2026 10:19:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796289550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oT39msIa8zk2nukq1ceJ3S7k0RDJ2lJ5jVNz+opUSpg=;
	b=EnkqBPjIWAJ3L3PCVH9BwBoTIiSddDkxX64hIcp8oYhcc+6Ue7sIImPUKkifU0mzGtwXVq
	n0aAZLDh4xsyrw2fyW8TZ1a7t35wsnP3zemn3FumFDnkfMxjnmM+c8ENvlmvH1Q0+xRNOs
	nCwRkasxv/tVRpoXuGcgIUEBea10//nBnQMyAm+SG1weBFtLHUjaF/d/M4/8dG4XcHFwax
	SMLQJc4UorwxbNZPqmsJS1d12NRXrxNdFTSN9uLZ6KUNfz2tqOu9Uu6bsUtoPN6I6oBaFl
	9VMvbwlZDoxk8gEVxTASbyqIVG7Tu0RQEDDnQUn/ayDjAj/bOscV47S0cqLaJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796289550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oT39msIa8zk2nukq1ceJ3S7k0RDJ2lJ5jVNz+opUSpg=;
	b=QAOuyR5xTRTP5vhH7ZlMQJ0L1MryQej6U9ia1LTT0f5BfuBG4VZiZRj8HcBGtlsOcz8CRN
	GdpiUZF4bIXD/3B4X7WrkOyEh97dVA08Eljv+mTEaAWG1ifqStsFe30MVsUhPMI2+OLkYh
	0sPHdhWXLpmiVJb79irzW7OdVKsSuK5XMnoJwlMJyKpRfvn2b8ceMlspCG5P7ijuU/C0Ts
	8zNu4N3gocpLiiLH1+I8o61z1aPJ7T32vhd1SLxGJ8tIQgHVsJgC0Y9ZEuHY/Ty0nsIDIg
	JkwKqVWhW65cpMmt5DJwSvfmiVD6lUZosiRpDpVEED6US1cMN7ZRJhO5h0i2SQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796289550; a=rsa-sha256;
	cv=none;
	b=Jgzvt7++IT4Ma9AhbIR4Pn8zjIOlZUX04I2Oriq9A18cqfjPFJg3t2cZznKer+B0FexSa4
	/OQu4aGG66dtZLLSxkmdlvsYpHTZ5lIvb9xlHW3T3DpdoAcmjdvCKPJbb/CECiMifQidc9
	WamY+uuC6QWEYLe1RHpyjPi+lWYwD7QTUqQr1Y6oZU4I/SFr2Em3cRGM28r73W1IMwBxzN
	MOvdmjPz5yVLJI1EcqQHUNZFSQ7QyfbDzAv0STO+9Yc9All+1DZPN7ZJUqgp+Yqg3An8wc
	pTQLTiEUH8/wNckNGGVrmMKBTtjtqpqFFaD3/pnGzMQ1cnywgz64DY9mrLM+qw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id B5B371BF334; Thu, 03 Dec 2026 10:19:10 +0100 (CET)
Date: Thu, 3 Dec 2026 10:19:10 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
	Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
	Oliver Hartkopp <socketcan@hartkopp.net>
Subject: Re: [PATCH v15 2/3] can: j1939: fix "struct j1939_ecu" refcount leak
Message-ID: <axE0Dt6YtYYgDsUx@pengutronix.de>
References: <98c16a74-5ea7-476e-ab36-c98fb77b6be4@I-love.SAKURA.ne.jp>
 <f778db47-a217-448e-9dbd-f1860afab00b@I-love.SAKURA.ne.jp>
 <awv_tkJZbviq3RBT@pengutronix.de>
 <689ff061-6060-480f-b85e-1330e97c6aa2@I-love.SAKURA.ne.jp>
 <197fec2f-c962-4bae-80ad-04e7e7aa07e2@I-love.SAKURA.ne.jp>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <197fec2f-c962-4bae-80ad-04e7e7aa07e2@I-love.SAKURA.ne.jp>

Hi Tetsuo,

On Wed, Dec 02, 2026 at 08:38:16PM +0900, Tetsuo Handa wrote:
> Well, this does not work, for j1939_ecu_unmap_all() is also called from
> j1939_netdev_notify(NETDEV_DOWN) event.
>
> Since j1939_netdev_stop() from j1939_sk_netdev_event_unregister() from
> j1939_netdev_notify(NETDEV_UNREGISTER) event makes rx_kref == 0,
> it seems that we don't need to check the reg_state. That is, below diff
> will work for the j1939_ecu leak problem.

Right, in j1939_ecu_unmap_all() the flag would also be set on
NETDEV_DOWN. I meant __j1939_rx_release().

But your rx_kref check may do the same job without a new field. As far
as I can see, rx_kref drops to zero only once, before
__j1939_rx_release() unmaps the ECUs. So I would be fine with your
check instead of a flag.

[...]
>  void j1939_ecu_timer_start(struct j1939_ecu *ecu)
>  {
> +	if (!kref_read(&ecu->priv->rx_kref))
> +		return;

I think this hunk is not needed. As far as I can see, a timer that is already
pending would still fire, and the check in j1939_ecu_map_locked() should catch
it anyway. Unless I am missing something, I would drop it.

Thank you for the reproducer. I could reproduce the leak in QEMU on current
net.

With only the check in j1939_ecu_map_locked(), KASAN reported a use-after-free
in j1939_ecu_timer_handler() in my test. As far as I can tell, the handler can
now drop the last ECU reference, and this can free priv while the handler still
holds priv->lock. With kfree_rcu() for priv added first, the reproducer ran
clean in my tests. The j1939 selftests I am working on also passed [1].

Below are the two patches I tested on top of current net. Please check if they
make sense to you. If yes, please send them as a new small series under your
name. You can add my Suggested-by.

[1] https://lore.kernel.org/r/20261130-j1939-selftests-v7-0-2491693ccb8d@pengutronix.de

Regards,
Oleksij

-- >8 --
can: j1939: free j1939_priv after an RCU grace period

Free j1939_priv with kfree_rcu(), so that it stays valid until the
current RCU readers are done.

j1939_ecu_timer_handler() puts the ECU while it holds priv->lock. The
ECU release puts a priv reference. If that is the last one, priv is
freed, and the handler unlocks freed memory.

The handler is a soft hrtimer callback and runs with bottom halves
disabled. That counts as an RCU read-side critical section. With
kfree_rcu(), priv is freed only after the handler returns.

Today, when the handler puts the ECU, an ECU is always mapped at that
address: this one, or the one that holds the address. The mapped ECU
holds a priv reference, so the handler never drops the last one.
"can: j1939: do not map an ECU after the RX side is released" skips the
map after the RX side is released, so it needs this patch first.

Found with KASAN in QEMU: with only the other patch applied, the syzbot
reproducer triggers a slab-use-after-free in the handler's
write_unlock(). With both patches, the reproducer runs clean.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
---
 net/can/j1939/j1939-priv.h | 3 +++
 net/can/j1939/main.c       | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b592e3..3916c3ed9c93 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -46,6 +46,9 @@ struct j1939_ecu {
 };

 struct j1939_priv {
+	/* kfree_rcu() needs the rcu_head in the first 4 KiB of the struct */
+	struct rcu_head rcu;
+
 	struct list_head ecus;
 	/* local list entry in priv
 	 * These allow irq (& softirq) context lookups on j1939 devices
diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index d9384cf0e356..e3aff40c028b 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -164,7 +164,7 @@ static void __j1939_priv_release(struct kref *kref)
 	WARN_ON_ONCE(!list_empty(&priv->j1939_socks));

 	netdev_put(ndev, &priv->dev_tracker);
-	kfree(priv);
+	kfree_rcu(priv, rcu);
 }

 void j1939_priv_put(struct j1939_priv *priv)

-- >8 --
can: j1939: do not map an ECU after the RX side is released

Skip the ECU map in j1939_ecu_map_locked() once priv->rx_kref has
dropped to zero.

__j1939_rx_release() unmaps all ECUs, but an address claim timer can
still be pending. When it fires, j1939_ecu_timer_handler() maps the ECU
again. Nobody unmaps it after that. The ECU, the priv and the netdev
reference leak, and unregistering the netdev hangs with "waiting for
vcan0 to become free".

rx_kref drops to zero before __j1939_rx_release() takes priv->lock to
unmap the ECUs. It never goes up again for this priv, so a handler that
takes priv->lock after the unmap sees zero.

The check uses rx_kref and not the unmap itself, because NETDEV_DOWN
also unmaps all ECUs. After that, the next address claim must map the
ECU again.

Apply it after "can: j1939: free j1939_priv after an RCU grace period".
Without that patch, the handler's ECU put can free priv while the
handler holds priv->lock.

Tested in QEMU with KASAN, lockdep and the netdev reference tracker:
the syzbot reproducer leaks the netdev without this patch and runs
clean with it.

Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Reported-by: syzbot+489e907b2a026a6f5fa0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=489e907b2a026a6f5fa0
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
---
 net/can/j1939/bus.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..caa8f2e49949 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -62,6 +62,12 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)

 	lockdep_assert_held(&priv->lock);

+	/* rx_kref drops to zero only once, before __j1939_rx_release()
+	 * unmaps all ECUs. A map after that would never be dropped.
+	 */
+	if (!kref_read(&priv->rx_kref))
+		return;
+
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;


