Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604349;
	b=SpW9ko2+Uld+mHJ0ENMhVbjBQxbfwrZl44C7UoXJjrBDsCNfVybAwh4CTsYVLFYRhMj/
	 /S8WZy/OI+b+kL1NoFtZ8lcBQNVlIw5imP1GDnbWje0UJd/3OCZVlozjlE0PFAv1yq12C
	 tfNv5rFL9HLv+IYprgIAy1h4XbB7vuSu4QDLPQ/+RMJX60WJtKUcjSSXg0i7cWgmMJQ7U
	 jc1hjcF90XCmO9bzIyabt9xf/omdNGIwhHjEGLk5dDd5wlJnw7adEdkP3RqdioIk5f2YJ
	 mM07ry2jc6ejc4POV6iGK4kZzmPBQOEwHemksE2AgS36jzNuapIfhZ7rxz2Nw6BQyug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604349;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=2c1cG8Oe9GtS+fRY9EbTG005ZVVKnr+rtDpJWWwoYP1Ej/5MWQNIs/eU/fRdoSdM3WEQ
	 KVWLFatNEfUpYyEVYN901HUsHEg/uI8V5pjFgXx0BRyXqJeISOYwmxDQGfhqYdNEqMPUn
	 8xXtScOk3/pbawVtmiNlq5ItuhlCruIpxqFeNDoJO87WFeElexKAA8cdsyf9Ja4nEoxZe
	 TYowuev4ye2kJ8ZqLjejh3HBHTjBJx6ilpASlK8nRj16leAhdgJe8QdJKnwDXluXCCRuP
	 opCTGK3JrKB3nqblyC8y7DTb79iD7+zDs+kjujQ6071KV2F6JHWZrASysz+89zQNPHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bb0CLqKH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42FD606A32D;
	Fri, 18 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bb0CLqKH
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 24AFE200194;
	Fri, 18 Dec 2026 15:32:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=bb0CLqKHl8mSeIdcv+r2YEwwUilEjy01iq731QdfYlKdwqlQxgFjTYMyeK/3gALxXRSCD8
	SOEHgMU8hcIle6pQInX4B8RzXfDGoZ9R8gxqgR67695abb6FsGY3PeDtVh4of+iCN04Yk2
	jlNTH+l63+LQl3aLVSDTWLvG9rJt7Ku6lqnK9pMNoj8jl3mPhdlM6VaPJe1PuVNTIh3GzP
	pKGQ215dWfx565yl+eC7BlBgyglLkQVKxjqV15cRGAMuWjgKcbMNrVWr4NJXMdWOC4m4yR
	LSTtqePTMVWT3RKjTsBKXrWAeKtKwZ5dQewj70mVSp2VWxBDlHmeybrDHo3w7Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604343; a=rsa-sha256;
	cv=none;
	b=IkP9kL32gLAIg2ii/yEKEtjjUSS8fxAH0RlaQAM+euOg+Gu9785ge9a0DzsW/1jC6Rq+3L
	MuJfprOjllVKpTYH/sKxKRLaqvM0Bo52lMPqHj9vXBv+FObBW2NDxhT2yl+hV/kdfUncSc
	bCYGc60MM5t78FZzxVAmI9pAu+bnyMFAVaymnZvK6n93EElrpmvcguQ8JMsZQPnLc4pAsw
	OUOGfjYFNMt+JxLKTPZQzAfqtzRWFpU9JaO5rJp6z48M2rVb1rt5X7qsxQf3R2lDtDX/NV
	jdh+7g/25HtAd0ypF0JxzPMaOm07QTz8aBq8KVGXLsmHhBAswnfWoz3zNTR2Pw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=Dp1fohVLi2ioJUIWS02A3xgq0rJ+wqB7GDw7EDe1VolPTqkTlwPXQGOMr2XsnmsQos11EH
	h9tAIaSAjYWXEGJcUeSIAgdSNwSIJJl7PN0Yztxcccc846sYINT8g20Nv0dkVThm8aOxDz
	uVZ6se+saemaysuW9XCLaU+L6oDG++NT1ejjC3Rs2Tem+XEi85ZxFTQ8WgIjLzJLbMKa0X
	FcsU6BODfHIqtluODYVzaqONl1XYYUUD9Eii6+mOfP/P/6zCmJ6NRC/8H6a3QBLS2wQrSy
	Azmg2wQtj0A796RzvXUeAY6DI0cy3R6yA5ExRJRKZjFTgiRnoNUz7HdrMmhtRQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 7/8] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
Date: Fri, 18 Dec 2026 15:19:12 +0100
Message-ID: <20261218143146.824403-8-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oliver Hartkopp <socketcan@hartkopp.net>

bcm_tx_timeout_handler() sets the next expiry of the transmission timer
to the current time plus the interval (bcm_tx_set_expiry()), i.e. after
the frame has been sent. The latency of the soft hrtimer callback and the
time needed for the transmission add up in every period: on an
STM32MP157 (Cortex-A7, 650 MHz) a 2 ms interval results in a mean period
of 2042 us (min. 2016 us, max. 2162 us) measured with the hardware
timestamps of a CAN adapter.

Add the flag TX_TIMER_FORWARD for TX_SETUP: the expiry is advanced with
hrtimer_forward_now() from the previous expiry. The mean period equals
the interval then (1999.997 us in the same setup), the callback latency
remains as jitter only. hrtimer_forward_now() always returns an expiry in
the future and uses at least the timer resolution as interval: when the
callback is delayed by more than one interval (or for very short
intervals) the missed points in time are skipped instead of being sent as
a burst. One frame is sent per timer expiry as before, the sequence of a
multiple frame transmission is not affected.

The behaviour without the flag is unchanged, as some applications may
depend on the minimum distance of one interval between two frames. The
start of the timer (TX_SETUP with STARTTIMER) uses the current time plus
the interval in both cases.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261212181840.89864-1-socketcan@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/can.rst | 14 +++++++++
 include/uapi/linux/can/bcm.h     |  1 +
 net/can/bcm.c                    | 50 ++++++++++++++++++++++----------
 3 files changed, 49 insertions(+), 16 deletions(-)

diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
index d6289851fc4a..2530209c4def 100644
--- a/Documentation/networking/can.rst
+++ b/Documentation/networking/can.rst
@@ -882,6 +882,11 @@ RX_RTR_FRAME:
 CAN_FD_FRAME:
 	The CAN frames following the bcm_msg_head are struct canfd_frame's
 
+TX_TIMER_FORWARD:
+	Phase stable cyclic transmission: the next expiry of the transmission
+	timer is calculated from the previous expiry instead of the current
+	time (see Broadcast Manager Transmission Timers).
+
 Broadcast Manager Transmission Timers
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
@@ -901,6 +906,15 @@ decremented anyway. Therefore, a ``TX_EXPIRED`` notification (requested
 with ``TX_COUNTEVT``) only indicates that the ``count`` transmissions
 at ``ival1`` have been processed, not that they were successfully sent.
 
+By default the next expiry of the timer is the current time plus the
+interval, calculated after the CAN frame has been sent. The latency of the
+timer and the time for the transmission add up in every period, so the
+mean period is longer than the interval. With the TX_TIMER_FORWARD flag the
+next expiry is calculated from the previous expiry: the mean period equals
+the interval and the latency only causes jitter. When the timer is delayed
+by more than one interval, the missed points in time are skipped: one CAN
+frame is sent per timer expiry, the frames are not sent as a burst.
+
 
 Broadcast Manager message sequence transmission
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
diff --git a/include/uapi/linux/can/bcm.h b/include/uapi/linux/can/bcm.h
index f1e45f533a72..60ddd50ea092 100644
--- a/include/uapi/linux/can/bcm.h
+++ b/include/uapi/linux/can/bcm.h
@@ -101,5 +101,6 @@ enum {
 #define TX_RESET_MULTI_IDX  0x0200
 #define RX_RTR_FRAME        0x0400
 #define CAN_FD_FRAME        0x0800
+#define TX_TIMER_FORWARD    0x1000
 
 #endif /* !_UAPI_CAN_BCM_H */
diff --git a/net/can/bcm.c b/net/can/bcm.c
index f3d93a203071..66cb67bdceca 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -475,31 +475,37 @@ static void bcm_send_to_user(struct bcm_op *op, struct bcm_msg_head *head,
 	}
 }
 
-static bool bcm_tx_set_expiry(struct bcm_op *op, struct hrtimer *hrt)
+/* bcm_tx_get_ival - get interval and TX_TIMER_FORWARD under bcm_tx_lock */
+static bool bcm_tx_get_ival(struct bcm_op *op, ktime_t *ival, bool *forward)
 {
-	ktime_t ival;
+	bool ret = true;
 
 	spin_lock_bh(&op->bcm_tx_lock);
 
 	if (op->kt_ival1 && op->count)
-		ival = op->kt_ival1;
-	else if (op->kt_ival2) {
-		ival = op->kt_ival2;
-	} else {
-		spin_unlock_bh(&op->bcm_tx_lock);
-		return false;
-	}
+		*ival = op->kt_ival1;
+	else if (op->kt_ival2)
+		*ival = op->kt_ival2;
+	else
+		ret = false;
+
+	if (forward)
+		*forward = op->flags & TX_TIMER_FORWARD;
 
 	spin_unlock_bh(&op->bcm_tx_lock);
 
-	hrtimer_set_expires(hrt, ktime_add(ktime_get(), ival));
-	return true;
+	return ret;
 }
 
 static void bcm_tx_start_timer(struct bcm_op *op)
 {
-	if (bcm_tx_set_expiry(op, &op->timer))
-		hrtimer_start_expires(&op->timer, HRTIMER_MODE_ABS_SOFT);
+	ktime_t ival;
+
+	if (!bcm_tx_get_ival(op, &ival, NULL))
+		return;
+
+	hrtimer_set_expires(&op->timer, ktime_add(ktime_get(), ival));
+	hrtimer_start_expires(&op->timer, HRTIMER_MODE_ABS_SOFT);
 }
 
 /* bcm_tx_timeout_handler - performs cyclic CAN frame transmissions */
@@ -507,7 +513,8 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 {
 	struct bcm_op *op = container_of(hrtimer, struct bcm_op, timer);
 	struct bcm_msg_head msg_head;
-	bool tx_ival1, tx_ival2;
+	bool tx_ival1, tx_ival2, forward;
+	ktime_t ival;
 
 	/* snapshot kt_ival1/kt_ival2/count under lock to avoid torn
 	 * ktime_t reads racing with concurrent bcm_tx_setup() updates
@@ -551,8 +558,19 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
 		bcm_can_tx(op, NULL);
 	}
 
-	return bcm_tx_set_expiry(op, &op->timer) ?
-		HRTIMER_RESTART : HRTIMER_NORESTART;
+	if (!bcm_tx_get_ival(op, &ival, &forward))
+		return HRTIMER_NORESTART;
+
+	/* TX_TIMER_FORWARD: next expiry from the previous expiry (no drift by
+	 * callback latency), missed periods are skipped, not sent as a burst.
+	 * Default: next expiry relative to the current time.
+	 */
+	if (forward)
+		hrtimer_forward_now(hrtimer, ival);
+	else
+		hrtimer_set_expires(hrtimer, ktime_add(ktime_get(), ival));
+
+	return HRTIMER_RESTART;
 }
 
 /*
-- 
2.53.0

