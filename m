Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592408;
	b=LuHW3CaYlR+0SGyxGFCheikD+/k77YFeoW1MW5gyPOueerNUCHLfqClfm254+zLvzgmv
	 CuqDWWgiH/njGzmsibdGd51VePCiMhtNfQCj37Hc2Nfez5+nwctUciJsp8gv5b77c3NT4
	 3HVrSnp3xjdnA0KiBdw81O/mpwRAJQ8s2O4Ne6zOzeAmZusX5AoM1UwgqkEPhkQxHee1O
	 lPIesI8EU6MBq0OQI27UiLwGFvJolKJtN4PbBuFmP/aPL0qQL8BnLSq4+Jg/opb4LPmxa
	 FkodxeGayG2Rr56YLlpwYBu7xAIHuvZ0Q3r3hAx1dAVY3NbLT3sFbPnilSUgzKHPiLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=rA7GpoYXvbkEO61o9bxcK3i0bSkbSnwAQW6GevzrcCbUgecMlhtt4daoNW3vssQVyxR9
	 UucNJeG/nd/FLogVjA0wYCFwOAwMaIwU9st5uA4J2igxUiyZIARJSKtDVrt1xbHXuz9Z5
	 HTtLg1ced1VVu7nG7PaYbuanKi/kV7RWZscnUBP6X3y11lvCbbU0CFz+m5ahhgc6mn9AL
	 LpcqJwmr3DYubZ3v4MVHO+gZVpL4VGo8Zp5obUbxoT2cHIRh3FtmUfepPTezGjjEoZSk5
	 LH/ZVLpSgIS5ouPKQIb2yuQUM9ubhM2mqVIa6fak9kOedDwpfP77SyUFcXAXePB+0Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QdNdr7qs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF075606A6A3;
	Fri, 18 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF075606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QdNdr7qs
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1380D205BD1;
	Fri, 18 Dec 2026 12:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=QdNdr7qs6Iwk34NoZLJAXEpJ2up+kPuz5Or8bCPXRbhAd9KuSeATY2yFR+8TVg6wR/gGqQ
	oBai+r9ZuHQkTEXEriJgk7hY+RBtNCAipnUmETPHuATSR4Rrvz+bMhEW5oVNopt8yjy80U
	RcAgXxQES2qwF3q2lh/x/bUF1WxSLDA8K8psCKmc2e01eVtQuOCTV/faGYTSFgza129+Mq
	splVkfdG1UunGpXNzguiVApnr0E806s8pg4qo4vOVMAEsBZsqKdtW3ErUFvJ8ONh04uLeV
	DQVHdUetaQGx/xD9JsnogP9rXCC8Fv8rgpO/x39bxzuueEyMh8R+N2ovBsZbPw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592404; a=rsa-sha256;
	cv=none;
	b=F1lO4l+y64w02IGJ4P+fqS9+iJk4IG7oK5+ZZ5nmfKsHnmPIAbKsr1EiLZLA5wxSxINzY3
	4b4uUgZ4OjrQR2MGTx2ano0sTbR7fy6TEozwjvB6nHPvL4LqnZduIuGcfKc3g/sA4UXvxv
	1Ks3+GUphXc+XUDUWznWt+sXnuluODcubGNMuSNXtlo5V1haKDFSAjhn+XwZcwlaU0x/f7
	qm3vB0QzWUc8VX+KNFVPjjFR+ha5b1X2N4CRHCXXUC4zOKEB5OtSmbSy4ZXqX/ffEpz1nQ
	P4JDNteeWiDJd0n4IB+FsDWYRGhq9wtyygzdUVmuYQlYZ1tsjIaJbqFIO8TxGQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a+TF0/0m0h7/vB6Ft0DUrR7i8N8gC5syRzT4jomUOA0=;
	b=JUQUmJLH6dLByzQ2htcEvXji3I5v99EUdM9mIsOz23kvdbRGJgWJ/NjypI7IazOnI5gGqS
	N0YBlq0xmhvQ6x1r/F6uxuIyEdktgcBztRaoWi29I74ET23flLmFQSAqi35iLQJnu2q4+U
	X3F5CK2GXx8+o0GnfAR1smo/bo4ugADg9AmZr/FbzfCnkzfHaeiHCAwDFbxSIZ3K7/8qX1
	+21iA0+aV2rC7ro2GZ9Cg4SNl4aVjWnw3SxnMkNaMhuYftvx7Zm62Q+ITR0id9cnq7vOFr
	idPk7zn3boF7huELyYYqKga+cyuqCKlsnLalE8DyDlS8AhC+dQaSkPu6Uu632A==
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
Date: Fri, 18 Dec 2026 11:46:01 +0100
Message-ID: <20261218111320.787409-8-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

