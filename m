Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130606;
	b=pv1XUPyfCAbGwtVGEwZEh6os57CK9QKfxphNHAS3/hKVySB7S4JSAl0Y/enbLqOBN4cZ
	 LCXwJwk60lVhnk8fVThYjNkcmyrgp4EK9uz72sgmhhw3yDTlkl7cM/b+jHgvM5KXwjP3z
	 NMYvSJNtVp3u1CpijIjcngy3sQNAmvoOckQS8ufJPL06GeMQGyYTNZLNa6HZMjZBFOmCw
	 IbOpkcHLiZ6wabij+CMWBGCmHzx0dBPm4M0oSn2o4zWE/nWirmiPc2pUdXZloaf8aIAMp
	 ddNZHBYT4UuUq+Mr8QOwcJa+lbgpKeGhLtIpgMbdrLrWeyzee8TpfChWH2nBwkIZeBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
	b=N+MDE8JRf7V5ZKcXkaBRg9RGNGfpp/7QNf8cBFhU1x6FVcdAbYhQtq9sTXdX5qIco38p
	 q1g8fa7Y334MUCiQISlUUnCLHjkOWhOFuZQ5nBK29UKL6TD7aZr9RxqKOCGnUhqIaLx+9
	 PqzLUN7+QxnStf3D1uU8oAdfk7SxDGQI2NOW2NBtIzRF68+gO01HrEmDT4ysJUsgI93CS
	 RamNosJK8zEwdBBabr6vbPn7DbLDCHK1AQ5Lw7QNfFiyKrsh+Lyz0Nma2TCv5XhyLvZs0
	 OFKdeI6fPcedOlI4o6AF0TefVoH8UL4O/8VxP13fGkof7LEC/CZwx3SHrO0l9QMki7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3120606A31F
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 16:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3120606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso23735145e9.1
        for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 08:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130604; x=1798735404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=aGe+qGivcYvAi7iIyJeybupEid0ZZecBu1d1bBU7PDxQd9njD2eYsqBuq7n0Ekuv/G
         PsGQaa5YVf362JB+3oR/KVotfVlfk1aj8NDGIlbW6w5h5W/nv2t39cwu3stnz2nuj0VJ
         +3Mveh/a9+67K4kOznptNYaoBTWnwA1oB0n4KMr1QBT1RLGgvWS0rTSaQTOfkw/jtG+R
         yiEKxzZVa0Sq08F6v+zEiR/B5MiFRtBsdIlxfLfkG9pus+8t1LYIx25Wh63Y7jgZws/U
         7ro93JqnZcFH4CakgmpECO0xoal3/HE0FIC5F0oDNl/GLduCSDkQFSn0SqRm7KmPOKXk
         Z3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130604; x=1798735404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=wWMlHweStCbK2xVRSDTiU8v3AciRkSyZTNdPaKjt/D4uPCvZZBneWu7xfl6GUbqEkJ
         xznoAd/+hQKlpk6l3Mwhp6CvrMS/Mv2zM2+X69y8k79g30R3jSqIXGvhTeNVsw0yLlDN
         X/NNhxuKAb7mgkCFGS+zAW1ZfSuP9wn5AD+Xj1BB8/JrUyoDx3G+DOnGHxlmmt3mot/e
         ifjgllp7gRqOy8z+2QW2VqCEPlPFTiZkZYCxD0ERq9uYMBa/2NcD6RFsyZW4VubrVXXO
         p0o+PKCzllAjewYUKvY2Pgc3RccH5TkTYn5nxAEYsmdvENC3HzOvwFppDBsvmPQBUgHz
         2E8g==
X-Forwarded-Encrypted: i=1; AL+hErEZYjrq7eb/b7y6EabcTtJvx2k1UF90Yn7WRFkmAYHcz95pM8CMdadMbbnv/yYrzEPH04ytNC4p3Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX0fJG3fX5gbm/RZsg6ucWFhiZLQ8PThcC8ACmi2RIB86lntzf
	b+WXki1USw5ymz1Kyn02dAkenLQKDYUxJ58rGacbJFyxlSqAYXjxlzsYlAu6
X-Gm-Gg: AZFdTZeqRPaKwLZtXWu05WSjjREV3xNe4+XaWmQRHF2HvQ9bekH99evFo3cbE0z34/H
	7Uh4ziHvb/8Cirf5YxkQoi8xyshUDHR+aDLqW0hvoH1QuDqIBwjAVL8jLtIbMwEk5GN4MHEKl5t
	OIEMP3o0TcgCRFsNg2chUHuYZJqUf6RRSf/jVRvXmwpAQhpC9ssURnr1htSWwFdTtYq2bxtP4Nw
	OpRnt2I5gJhjbSpwO6arrsp8ojoP5dSkun3SPGcxyG3FKYHsLddX6NJh16c5PjvfN8ZIZjrdQ1X
	0/wyp8NRKUBICG3mhtrHkgYLNuhsPPnk3LddLVN9zAHYLyWIULMV49hSmJMrbVEA4yXx/aTTo1J
	6y33mTG81z3dlnnHV5V0vSEqu3LqYZgOO9hYgIDtywKtA8pjIFiTeR8hyufe0R3yecMzAafkNoB
	SwDlStwGdhmFzI6XuM1hzq/GXMTQBA9+C7DS1Xs3SVYIAMorWPlf35FAPSg9Mvx5e8oVn4To0Ar
	IIk3AYmxo3cUNolUGJHbzaMygbpfg0huGGWXUFbwi3ahsJWdSS735rmNU118219iBygpK7tlhy3
	+NAT4dJRTRL6sKgaxTCpQ79jswt+uk+4OX+q
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr178621875e9.12.1798130604099;
        Thu, 24 Dec 2026 08:43:24 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm420531685e9.14.2026.12.24.08.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:43:23 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: penguin-kernel@I-love.SAKURA.ne.jp,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 16:43:15 +0000
Message-ID: <20261224164315.1910684-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
ECUs.  Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
stale reference that leaks the ndev and priv structures when teardown
resumes.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping.  Use list_for_each_entry_safe() because
j1939_ecu_timer_cancel() drops the timer's kref on the ECU, which may
free and unlink it from the list.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]
  - Clarify in commit message why _safe variant is needed

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..8140562eb9467 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

