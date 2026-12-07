Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601936;
	b=WxGEpdCw4Kgv2/ECO1JTMa/XnFXZSPq1qVghkH1vEZK09/popFAgV9zdaJ649En2KPRL
	 ihxRNesmJ3aZvtkP4iw3Y2mo8tj6SJdUgk1hfV6OeFWGT+BRHywsGI8bf0EMOBFUnCZXf
	 5qWVVIRGw2+KVLQNvVNCYhVU5j0F9FIy7ZVMDjiFHTJ8EqUQk9R0nMuZjQM7MnJEa1Pqv
	 vrJYbLJ1A7zCDosgd3O90OZWhY00bC3RdYJZkIhALhX+HqRdJKecaPrroEO1z3H/Zw+Wa
	 5JSynvx3JBCs+R8uvgO6QKgIq40SyXDlOFec7hk82HsRhIHTteYoCj9oKZ60AQwzdww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601936;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bmf/UWJ7JqE56fxl+Nh4dZjmGozNlp8FoV+rTXbGaQg=;
	b=zneCjkG67Cw7RTC3/7NzO25QmbwkzhapmdqBvG6RVza75HyckkyxGKSzq1+DORvGvFnF
	 mLBD+qIWr0gA/k6kQMsC84F8CeypCwiftPSVnKSSDsEZl6k2f90hKX9XAykkqujYvG0bO
	 6dOg9QbuS25/bA/QqT7UsFZigbsfzlWe5ptJZjYbaLRChw2IJHajBy+vLiV9GCzHCrrRE
	 eUmwLaOcBsptR0E+sKVCiAE4jdN/nIHU9H5X1RPL7mZPYLwopMX08+vLLn1LnNYC+R2fG
	 yxkZkqW2DFzzoP6t9NuPoVFCcD+imsCUSL4q7nw7sYpUGMJx2mQw/jVLqMPl1MWe1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timothy.software;
	spf=pass smtp.mailfrom=timothy.software;
	dkim=pass header.d=timothy.software header.i=@timothy.software header.a=rsa-sha256 header.s=protonmail header.b=BUuQxMZv;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773B1606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 00:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=timothy.software
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timothy.software
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timothy.software header.i=@timothy.software header.a=rsa-sha256 header.s=protonmail header.b=BUuQxMZv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timothy.software;
	s=protonmail; t=1796601931; x=1796861131;
	bh=bmf/UWJ7JqE56fxl+Nh4dZjmGozNlp8FoV+rTXbGaQg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=BUuQxMZvzVWJu1hIFAW5pyIxhHeoulLnN3KcuSa7Vl3VnBZ4pLKGSpKmrnDDqWAaM
	 oYpOAy5Dh2S5AdMLDiCXjbs8PcT/FKrQL5yZwDODHc14HCzR1wDM/BY34i6loKRIQ8
	 RpivJTh6lUqUs//6pXQlaSkd9M4O6jRXLUkkxsr/nvD5tqVAv4eyOmd4U1XGrbuWvN
	 hZ/1VpQTnEw1FCcT+TSIVa4xKCNQ7xENKr8siCvcBfzI8aiBXcx/q6atbx3/I45fuF
	 KwsvoA8TUpmayYT49fUYnI4Y533Z/3RbpqevXk813LjNYjC0uRlOi8ny8PHfz1nPkV
	 foRx8ApcI1Q1A==
Date: Mon, 07 Dec 2026 00:05:27 +0000
To: msp@baylibre.com, mkl@pengutronix.de
From: bilik@timothy.software
Cc: mailhol@kernel.org, linux-can@vger.kernel.org, tnizan@witekio.com, Timothy Bilik <bilik@timothy.software>
Subject: [PATCH net] can: m_can: m_can_start_xmit(): change m_can_clean() to SKB free
Message-ID: <20261207000424.88280-1-bilik@timothy.software>
Feedback-ID: 129243834:user:proton
X-Pm-Message-ID: a9822d64fcedd9e021f83eb91dde9f9a6dbdda69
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
Content-Transfer-Encoding: quoted-printable

From: Timothy Bilik <bilik@timothy.software>

Remove the m_can_clean() call from the m_can_start_xmit() call that
occurs while in the CAN_STATE_BUS_OFF state. Calling m_can_clean()
changes all TX SKB pointers to null pointer for peripheral controllers,
which is problematic if the TX work queue is not empty.

m_can_clean() is still called when restarting the controller through
m_can_set_mode(), so pending transmit state is cleaned up during
recovery.

Instead, increment the TX dropped messages counter, and free the current
socket buffer. This prevents a current memory leak while in the
CAN_BUS_OFF state when m_can_start_xmit() is called. Incrementing the TX
dropped counter and freeing the socket buffer is also what other drivers
like ucan and vxcan do when they can't transmit messages in their
respective start_xmit() functions, and it is also how invalid SKBs are
handled.

With this patch, the following oops does not show up anymore. This
appears to be most reproducible with ethtool coalescing enabled, running
the spi-max-frequency at a low value (4 MHz), while transmitting with
cangen on a bad bus.

Unable to handle kernel NULL pointer dereference at virtual address
000000a4
Internal error: Oops: 5 [#1] PREEMPT SMP ARM
Workqueue: mcan_wq m_can_tx_work_queue [m_can]
PC is at m_can_tx_handler+0xc/0x2f0 [m_can]
LR is at m_can_tx_work_queue+0x20/0x5c [m_can]
Process kworker/u4:1 (pid: 4720, stack limit =3D 0x6ebcf573)

This also fixes an issue seen with cangen, where it will stop
transmitting messages upon going into the BUS OFF state, but will never
resume transmitting after the m_can driver goes back to the ACTIVE
state, unless cangen is restarted.

Fixes: e668673ed399 ("can: m_can: Use the workqueue as queue")
Signed-off-by: Timothy Bilik <bilik@timothy.software>
---
 drivers/net/can/m_can/m_can.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/m_can/m_can.c b/drivers/net/can/m_can/m_can.c
index 16f80607e150..15be1004025a 100644
--- a/drivers/net/can/m_can/m_can.c
+++ b/drivers/net/can/m_can/m_can.c
@@ -2036,7 +2036,8 @@ static netdev_tx_t m_can_start_xmit(struct sk_buff *s=
kb,
 =09frame_len =3D can_skb_get_frame_len(skb);
=20
 =09if (cdev->can.state =3D=3D CAN_STATE_BUS_OFF) {
-=09=09m_can_clean(cdev->net);
+=09=09dev->stats.tx_dropped++;
+=09=09kfree_skb(skb);
 =09=09return NETDEV_TX_OK;
 =09}
=20
--=20
2.56.1


