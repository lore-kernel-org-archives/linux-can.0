Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211098;
	b=Hs5vb/GFC4ETwfk0uUbHq2gyZ/PuZT/EqDZ7WWuj0TQu+qRiv5Y2LsKx7SGEpYxnMw+k
	 SjZqYF335iYZgwLwZTzO1OkYSr9Fmd5iRadrWZqbN4YlTFd9ouS/5l3cBGCwPi6OoxzC+
	 PtpPRimCxMZGRPDyPjCH2lF8HJkALC0qTDieGg+yVQpQdzFpguFj5t9VEPdYAqoE8WU0G
	 KIuQ3R4IbZd8CtmXDc3ObDhRirrhfc1g9lee9ArCfQ99pB1oC6gzgAzNKbH2tCQ/3M/se
	 +2xY+TFWLWKo4QX66GqHB3+5zT3LAfs8+/X4DYvuV9ILIW0mtAAAY92UL+2a/AJYNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
	b=j+k+3DQazwypKtocz0vs+RglVJ8of2eI5WuR1Ih2+vMU7Mjx7ZBqd5DGWlwv27SWWvBt
	 1xOtqDV2hKdusGOHDfBUERwkBSQfwWN7fHZRxtwsa95tiIwKMChrK0gq16Y5EmeK34RDl
	 lYH3LtHH8L3g8iJkMc3RLQHGP+aCq5T4qAGjOBqHk5TefMAPGE4aU4G+qtb5OC3RXIGK/
	 oO+ajyNmYOkAX7tYbzXsHO5v6yqACD3pJf8EGONv4sdep/eh5sFK92JzPq9bBEoS9xvwg
	 nAkEHVPKawpSOo1qFydsAcQH1OBcUkXYzQNs/NRNANqHBEwtOLJpIrK9BAgsJxmpjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4499C606A338
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 01:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4499C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd69954c755so2068296a12.3
        for <linux-can@vger.kernel.org>; Sun, 13 Dec 2026 17:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211096; x=1797815896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=V0+Y52v+5TxQdPwv4kMYB2W3tDrwhoF/89WwB+edzA//ZXffyeopu1yoNtJVXQoeaB
         5DNrwnVvbEv5nibHPDZTvntUNqg2rPL9AlKZ87dWZ3ZDDxdIqEV6oVkhPrW7sj9ZcvPp
         crWBeTgLPSlqvGN8NV2owZCNHwk5PZ3byNJiJqxPOtvX2+f81ns/8cqw6ZvKXkFAwjBq
         LTqJbnERZBkNsQ23TdtCNx8t8zXyKG7w9Y4+oryb+pHj4Cm6f749VNLht7q8uT5+s926
         4jQ3yG2ZXgrEqbBnLn4wYlJ19TJo1sybf1693pxXXNeRqKS+IkyiWJK/1uOvyQnZSnoL
         yIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211096; x=1797815896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=fjF9oFDhIO1QZhe9Wfcq1xJHriZSrtJKTBQ1ngWfSLM44Kj/N+HVdHJp3SVLditB1a
         oKa2YhlpR43Pe6ikrHtG6YWEYGYOCT+6PSNK8vNsq22egYVnr2eC82OW3cw306zxJfEe
         IHjsqeUlBrDt3tRDX2eyuAsM1Jc3U04VNEoCniPMz+NYWhAKstKjqbP4kmHg08BNyQRp
         rD5AGbm399bXvwGrSeZv22dK9qqpLNm/GMP7lmY1azq0jcDJFco4HoYammXvidbWV0SI
         je0lbBYTreUEXxCk2kHGWkIYSA3TM0vwGh2/y/2bUejif/Hzyj55x1ZdfddFZiyPm31G
         nQxA==
X-Gm-Message-State: APuU4Z+bgRRbRQmqBHdMab9RNBAc2okmPSQ1mrwATbu+qsnE0QS5lFMi
	mP4MyqrqQBEppzYTsrvKSf9WbJDAnQSD/TOs28fZqm5sKn/VXzblfuiV
X-Gm-Gg: AZFdTZebONEqNiLakZ/R/i9v9NtIfp21UM67/XPJ2s4PNCl7mZOsAQ4fPCDqIJSfECo
	jNy0B4GTb9+mGgIAQU0CC7qvzZurG15uEzSy2aMmcF35tNZDyDVT7rpbbbdgdozCZ1Ze/kpEVEu
	68EI89B7/7aSjMVvNWKfPPA9UWyrxFWC8A59RA1Gi89HUm189kC4BxuzH5L7y/yRREM36ooplz+
	yNEAC6GgQ4VqTpBVWuJsNEPGpIfPKcJuvk4GMnr2DM0uz9pA+NRrvdk5dC8ZDp5bZqAIW6zbdhe
	s8GZX7yFfsg3lSSLqX1L1m2xrenjg7fAvALu8P5So89HWToEoMwMeMYrXjJ9hWI+UememhrqTqV
	vGzv2xhMnnsxi7HynDP03htCrdGkElQi5ZX70oNx6QY+Jqu1hqi392DOngXmJUDzJkQasttXXi4
	lfBevK8rZDAD08L6mxbzf4wfRd6oeRa9FU9arckG+EsxWQkM1T+qxxEsrylItSrfS6ASkUzTxZr
	JWxJdYG/2v0/Dap/N/7Zo6lkrfVvHdNhXW7mKCdHFvnhtN4gTxfq8wvM6ulrHN15L0tzejnHYDt
	Uw1f35WOP43k+4voC4p57SgHIwH7uMOj6PVa/YVuJQ==
X-Received: by 2002:a05:6a21:4ea1:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-42341e11e42mr3924286637.57.1797211096225;
        Sun, 13 Dec 2026 17:18:16 -0800 (PST)
Received: from iris.. ([115.204.250.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf116bsm1851034a12.23.2026.12.13.17.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:18:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Mon, 14 Dec 2026 09:18:07 +0800
Message-Id: <20261214011807.1295292-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

slcan_netdev_xmit() takes sl->lock in NET_TX_SOFTIRQ context, so
process-context callers (slcan_transmit() and slcan_close()) use
spin_lock_bh(&sl->lock).

slcan_transmit_cmd() is called in process context from slcan_netdev_open()
and slcan_netdev_close(), before netif_stop_queue(), but uses plain
spin_lock(&sl->lock). If NET_TX_SOFTIRQ interrupts slcan_transmit_cmd() on
the same CPU and runs slcan_netdev_xmit(), it deadlocks on sl->lock:

  WARNING: possible irq lock inversion dependency detected
  ksoftirqd/0/14 just changed the state of lock:
  (_xmit_NONE#2){+.-.}-{3:3}, at: sch_direct_xmit+0x11a/0x2d0
  but this lock took another, SOFTIRQ-unsafe lock in the past:
   (&sl->lock){+.+.}-{3:3}

  Possible interrupt unsafe locking scenario:
        CPU0                    CPU1
        ----                    ----
   lock(&sl->lock);
                                local_irq_disable();
                                lock(_xmit_NONE#2);
                                lock(&sl->lock);
   <Interrupt>
     lock(_xmit_NONE#2);
   *** DEADLOCK ***

  -> (&sl->lock){+.+.}-{3:3} {
     SOFTIRQ-ON-W at:
       _raw_spin_lock+0x2b/0x40
       slcan_transmit_cmd+0x2e/0x1c0
       slcan_netdev_open+0xa2/0x1d0

Use spin_lock_bh()/spin_unlock_bh() in slcan_transmit_cmd() to match the
other process-context callers.

Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -641,9 +641,9 @@
 {
 	int ret, actual, n;
 
-	spin_lock(&sl->lock);
+	spin_lock_bh(&sl->lock);
 	if (!sl->tty) {
-		spin_unlock(&sl->lock);
+		spin_unlock_bh(&sl->lock);
 		return -ENODEV;
 	}
 
@@ -653,7 +653,7 @@
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-	spin_unlock(&sl->lock);
+	spin_unlock_bh(&sl->lock);
 	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
 					       !test_bit(SLF_XCMD, &sl->flags),
 					       HZ);
