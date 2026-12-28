Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442057;
	b=YfFN2Bu4LSScRVPVA327aBzARWYONTB7ikfg+mEHVuxoRKE4aT4R5IaC1G8uRkjkB4yE
	 IhgdsZgC9HvVMNYLOIByc21XUkgKu35k8C6OdSQRB5eOZ1LaaEjQnDWtDZgjX+1oLxaHs
	 S9alCGqO5j7wkwYu8c0RsxKDyLicAbWrCoMcikTUkLIDQBj++kUGCpMQKijorH4grUZVM
	 x3N6w+wARoF9GcZ1rHrzyDRimaoZz13eOgb+SsU+FaStWXByeLq+z1K7MZ42CIahGHsEn
	 uVZ3RaCjhGj3vU7pA8/y8oRchH57Fu7KYF0mVrcCTUkKQuxqb4nXQThs0c+9IPU8hHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
	b=SPHCyvRmk3A7ze1sjSlXSrrwlJPOb+eK8rX1L6cQAo7Uw3o3Bg/q1zDsoRbz7rNOLidu
	 wWBQROLhXfZnzvCg9iZ9w6JJEgMROgqr/9j/pdoMyKeOD8YYNI/dbwPczbjSs2RXxX4+u
	 iDU4/TfXTXFBTSHMBZvo72KrvWGVg2JHqdvcac1IrvkIFfEPp/aVVjeLEi3S89NhcoZ4S
	 mCr6eKLYkJiQAy27NcYSSDUeYBP1GQz5BMs/HWrGr05mtIN3tVLsTwJS+eWDI0312A1lL
	 6DwObygunZM8+koGpni7lUGa34EuVm5ZXmYVNhtQxhNNWQqtagucMjXnaye1Z5uoWDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK0oJ6+c;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842EF606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK0oJ6+c
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2290025a91.3
        for <linux-can@vger.kernel.org>; Sun, 27 Dec 2026 23:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442057; x=1799046857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
        b=gK0oJ6+c7txNNn4ikkId8wbKsyQYzC6DrJWyudavut188nY7XJk/qESJdBjlYhjbe6
         VW75kMZbHfn42gOCWMgZuwAdKxMovxxaOK5L3FlhHy/VQ3mmuxMaFBlFtshGmAkGWtew
         Jx+mlpdYfel9Za3kuGCFcLyEkppBqIdstVsupgEs/EYVPG1rXQeYBjqAgJHJDLCDZ2/S
         TQ9lUvjnCtpbh0GQuA3j0Ghl96l+RdiIQbLthfNDme5qjV74XZLOfyeD7mAZT+vBBOLQ
         uS8BMtJ6XAI9ykhqtY1qiEKLtPyo9X0S2AlHRTA7LkT35mP1wMox7ieqb6EotSNwa8J3
         TZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442057; x=1799046857;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
        b=d14FmXbTnUsXjvVoaXWlbLM0MJsJae7EDX57iS0pe7U0vDOouEazDwDY1D9zY2tDaF
         KfA0mO8G5V7Q8gbYZC2mAVLqOlN/31Ba8yrVEURzDWoLLnP+m2hiHQ6y9C0C8Fe1iG2L
         DTU1oqW2GfSL/taye71ursjMTXm3SI44PgSpQ3FMt4UsYZpqP6D3qY6kBUvgOBVKramI
         skxExkFhQ8c2UdkEFz8XX0bQ5SkfT414CHYJMmFLhLb6AIlpwVNReWvGXIRAMxnCGU82
         n+r+XYPpIglwt44MyPKuBhXLwUdLsSA4PIkNYfBMqlnAGucZXkggyp5EY6CFaP/uVMlg
         RR4Q==
X-Forwarded-Encrypted: i=1; AL+hErEHCbVWj5Zb9R+rsPFJoko5AeNaFrrKCcsLx7j+xDelrMfZvSs4AW0x1lbYCb0tPQoutBzFm9vCkOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzOu4ZJ9bhdW4SGNdyqa96ybXNnOKDVzENcpQoxFj/86SyXL6u
	qwSINT0A7BKY+F57dNK2ZHRW8qForz3oZ0WMiEH/oIYWtK1LRra/PKBxygyuoA==
X-Gm-Gg: AZFdTZe6ow3uh/g1/qMtZaDHNuDUxnVdkyLtOTs+JO62J/C+cZaSXaifwvNucX4kv87
	xNRkbPw8OmJ2uYFA27k0i+6MwMh9FX0+F/+DHSipCl4tvwUFfEULdo9AHzj1uTyuWSTS/T1KcZm
	lgWlU6VBUSwJZDVOp4SL7eILIK358bU3X+lkGLAt82KYIoPCgWcSkfLubxQOuEQFuUo4lf98MtM
	NUSEleo7M4G60sA/f6sk1qlx+FxE46cg53CSIivRjEJ1NotrPrKO6cnSqUDm1Riclye3ySChC8l
	rCj5/0L8wjpwRxmF3+XmFt9RL8NH9lP49GFuSeSeDnG/P4GkdKFzeznRP/RpIu13/UJxg3tXg6S
	r6WLqDc2p6qbAKnaEmaaWldrjXMm3Gqrgqv8eMA2f/7zH/NkX3GYRguqm6LFoBC4BgG2GCJL9QO
	ugapRaz0jrd4k4pkfWqIwdg3Wyu7uO92wsQu2mEqZ5Jnw7/oNkawyBDEsoEYlXzqwXXmLedI8dO
	ZuF7fnFe6Wge/Eyi6liFrNTAeNw5n5bwf32WmuT6ZupZoa96LP3GIAHgev5bGRqs/2Bjg4qSEfg
	WtsPlEbCC5veazC9GiGmz9ppmokZlyU6+BeNhgxXNXMFoKf6kAvVhEnPsPdf/Whs
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr15327906a91.1.1798442056845;
        Sun, 27 Dec 2026 23:14:16 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm19421921b3a.46.2026.12.27.23.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:14:16 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] can: j1939: transport: fix session leak when a timer is rescheduled
Date: Mon, 28 Dec 2026 16:13:54 +0900
Message-ID: <20261228071354.239-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

A queued txtimer or rxtimer owns a session reference. Starting a timer
which is already queued only moves its expiry, so the extra reference
taken for it is never dropped. The session then stays allocated together
with its reassembly buffer and its reference on the network device, and
unregister_netdevice() waits forever.

This happens in two ways when a frame of a transfer is repeated:

- j1939_xtp_rx_dat_one() schedules the txtimer for every DT frame
  received once the current CTS block is complete, without cancelling
  it first as the RTS and CTS paths do.

- Frames of one session can be processed on several CPUs at once. The
  paths which do cancel the timer first can both cancel it, and then
  both take a reference and start it.

Cancel the txtimer in the DT path too, and make cancel and restart one
step by taking a lock around them. Each timer gets its own lock, because
the txtimer callback restarts the rxtimer.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with 2 and 4
CPUs, vcan and vxcan, KASAN and PROVE_LOCKING. Device removal hangs
without the fix and completes with it, and regular TP and ETP transfers
still work.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/can/j1939/j1939-priv.h |  2 ++
 net/can/j1939/transport.c  | 29 ++++++++++++++++++++---------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b..c1d6bd6 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -291,6 +291,8 @@ struct j1939_session {
 		unsigned int dpo;
 	} pkt;
 	struct hrtimer txtimer, rxtimer;
+	/* serialize cancel and restart of the timers above */
+	spinlock_t txtimer_lock, rxtimer_lock;
 };
 
 struct j1939_sock {
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273..f28204d 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -721,13 +721,25 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
 		      HRTIMER_MODE_REL_SOFT);
 }
 
-static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
-					  int msec)
+/* Received frames can be processed on several CPUs at once. Cancel and start
+ * have to be one step, or the reference of a queued timer is lost.
+ */
+static void j1939_tp_reschedule_txtimer(struct j1939_session *session, int msec)
 {
+	spin_lock_bh(&session->txtimer_lock);
+	j1939_session_txtimer_cancel(session);
+	j1939_tp_schedule_txtimer(session, msec);
+	spin_unlock_bh(&session->txtimer_lock);
+}
+
+static void j1939_tp_set_rxtimeout(struct j1939_session *session, int msec)
+{
+	spin_lock_bh(&session->rxtimer_lock);
 	j1939_session_rxtimer_cancel(session);
 	j1939_session_get(session);
 	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
 		      HRTIMER_MODE_REL_SOFT);
+	spin_unlock_bh(&session->rxtimer_lock);
 }
 
 static int j1939_session_tx_rts(struct j1939_session *session)
@@ -1494,8 +1506,7 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 			if (session->pkt.tx_acked)
 				j1939_sk_errqueue(session,
 						  J1939_ERRQUEUE_TX_SCHED);
-			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_tp_reschedule_txtimer(session, 0);
 		}
 	} else {
 		/* CTS(0) */
@@ -1548,6 +1559,8 @@ static struct j1939_session *j1939_session_new(struct j1939_priv *priv,
 	skcb = j1939_skb_to_cb(skb);
 	memcpy(&session->skcb, skcb, sizeof(session->skcb));
 
+	spin_lock_init(&session->txtimer_lock);
+	spin_lock_init(&session->rxtimer_lock);
 	hrtimer_setup(&session->txtimer, j1939_tp_txtimer, CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 	hrtimer_setup(&session->rxtimer, j1939_tp_rxtimer, CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 
@@ -1817,10 +1830,8 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
 		if (!session->transmission)
 			j1939_tp_set_rxtimeout(session, 750);
 	} else {
-		if (!session->transmission) {
-			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
-		}
+		if (!session->transmission)
+			j1939_tp_reschedule_txtimer(session, 0);
 		j1939_tp_set_rxtimeout(session, 1250);
 	}
 
@@ -1972,7 +1983,7 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	} else if (do_cts_eoma) {
 		j1939_tp_set_rxtimeout(session, 1250);
 		if (!session->transmission)
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_tp_reschedule_txtimer(session, 0);
 	} else {
 		j1939_tp_set_rxtimeout(session, 750);
 	}
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
