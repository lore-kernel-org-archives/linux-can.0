Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417851;
	b=erAtKAj32VSjyZKDy+/v4smXopAX+ewBKmIeJu0vWn+GDKB3TFedDlMuWeEc0Ime1ubp
	 QyT8abAo5CN05MYO7yuG6F6axFefDOI1QhMI6uopZ7kZgnn+FSvglO0+6TMoR5qWSQbDG
	 sZeMJaAG+s0ps0I+IlDmR9Cbt6iz0v/Wi/RoA6eZmH1ItaBeDAE/zqmAzEQ6WtWcC4eF1
	 5TjY1za2YAmteyVB6gM5k+koamAFYr3bH8/0Gs4sRatYQK8h0872lP7J5iktVSzy5mO51
	 yZb3zOrGYyfrU8mUJW6QkSQP+DrVdipzjOAKrB4CPW0OjwoEPDw75rBZMRUzQF03uyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
	b=hPoM//DPp0ZT1NypAMQnORDRQOdWJYattSnGkU1cgX6MFk57BQekw6GvTO9utNbwRm+r
	 qr7a63E/hcf1fS/uc9YiWt8K5VixKyO4WhSS4yGDHU4CGGqnvnlgxHg58XZm+wEgcoBUv
	 gywOWvkXQd78c1B051LVUqXeeSBalsAae0DXX+IQsdbmjj3WVAV7ztxax1Ghjk8oguyaJ
	 oWNKm3LHRNuz5/R6gGP1D6AKQVXxeSL7o5vIz0iHifNGfJjtv9fVYph5BGj0/nCU1u72N
	 rhj0fBUv4Zdsm6/Wv1MBsJoFxKVFB7pL5l2j+mdtt4RlGICgDZw4Ur4ENR3IBhwLOxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1YZ8eSc;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C90606A320
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C90606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1YZ8eSc
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1281482b3a.0
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417850; x=1798022650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
        b=f1YZ8eScqx/XA5g8vugrfmZKPhZ8wpKJpVAHosAJYMh0LM8WmdYeYxsdzcHXi1ULDo
         vOUVNzOWknmrk091fmma8wSgsA/ShNekUr66U4JOxbMKb7mnbfFJv4a/6HrVmiFQpRvf
         R86MkV46eID1dQIpPMpVsNQ3diTG2CsMwQv+F9Tl2eYUPjEZHcvFOPcxp6OCA//IHB93
         0SlTggN3o/W32jbDZvvK4U6qGvcy+OTMgqNf7mXq5eAZ3yCVLl6pUw0FqkAMU44qgekr
         iRxgyBjLY+d2Ae+82WdIfXIhK7Pl2MolboeJlNrnfkX4e3K/9Bca96TGHpcQa8MuFvt/
         w3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417850; x=1798022650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
        b=j/tpMskSqrH9B8N9RLcB55CnjaBTqXilthrayXps0g8bmI0D9VLJ15BJKW8mXl3Vce
         Ids6BFNtapUs2JkOJsracTLAGeZ3L1TQGfJLmPwH4JbK4jule1zGkrWuNMlT8V3s0uE2
         NyXkNAwu4jVcbo7R4hcFs1QTAzgZEbPKh3kpIGqXL1utjuP3kHfu0aIrC4OkqqJEwRJN
         A+GiIydtu/J2iS1d5T0Ql1o+sqj/ia9hH6Uf0+JI17MzbFQdKT6SHLpKz8s05zhowuwj
         u1w74Oo8adG3+F4QJjWSCXQ9c4smzEL2PXS6ZPLomiKB6zZNLg046xwrWtgqgptxGAkf
         E7/A==
X-Gm-Message-State: AB4q+uHli8D/g61ndev7ZINawlSoVSzUcP43vgiJQiESvvtamttpyYak
	rmGxy9Jo+z+iOccxsCKz/vJ80cyhJFMeynBGrQjiCQjsEek7mgbf6xCq
X-Gm-Gg: AZFdTZcaJoiIu2jjJf2yum8QUqG70dZYDuXRkQIaYoOln8AISPYfjn6sGDqxuYeEuPq
	YCe+awqi5WZ6gbcrupwaXkeYzHuD7Vp/zsA8nvCft23OfrL5uB5sl5nxBL1VkKqhAwEo7xgjOuk
	YKtQG62DV+mst4CoJeQRsGj8cEJGbDA0pAUt5A1AFL951AMNWacTjZNcCey9O4IIz8xNuMzFhEl
	2ZkKp5JOEiJ/L5ba+dlmYaD9m3fPCd2GgqXrU+vBMqUa+Tm6zZmEnkjhIlJV8eBkU4NvBrknoMx
	rtt1ZXEuc9H8sXwl3XM4CmAsNNNywDXJW+a8s/9n3zqsxd7t7R0SiLKSr5jizo5z3tm63ilNvml
	F02gEYbKc50l9OpZVuhQK+BBOqt0NIB2hU6AiXOeWdt0ggHJNmjUQD+fL310VCgJURRHpkmUTys
	POp1Myv+/8o8jqb1Lw//WcMs1dMUkv2dkE7yc0Vp+cWmviEWIeG/NSXTTTsPY/y77ZCDpZDMtIv
	WmWUwk/VdDhFkMpDYFT+B+ft6SFu7LpQO6gvbY6hb5Z7sa92lThLoMXfuzhl/U/clymnb278AmC
	9tQcrMFjTyB4rH23VUeHsVqHiTq3F+jE22HvIPEO
X-Received: by 2002:a17:90b:5403:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b94c93b4b7mr1519059a91.24.1797417849851;
        Wed, 16 Dec 2026 02:44:09 -0800 (PST)
Received: from iris.. ([39.183.161.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm2748623a91.1.2026.12.16.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:44:09 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH can v2] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Wed, 16 Dec 2026 18:44:01 +0800
Message-Id: <20261216104401.3326439-1-xyangxi5@gmail.com>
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

slcan_netdev_xmit() takes sl->lock in NET_TX_SOFTIRQ context, so the other
process-context callers (slcan_transmit() and slcan_close()) use
spin_lock_bh(&sl->lock).

slcan_transmit_cmd() is called in process context from slcan_netdev_open()
and slcan_netdev_close(), but uses plain spin_lock(&sl->lock). Even though
core netdev open/close prevents concurrent TX on the same device, taking
sl->lock with BH enabled triggers a lockdep IRQ lock inversion warning
when an slcan interface with a bitrate set is opened and transmits:

  WARNING: possible irq lock inversion dependency detected
  ksoftirqd/0/14 just changed the state of lock:
  (_xmit_NONE#2){+.-.}-{3:3}, at: sch_direct_xmit+0x11a/0x2d0
  but this lock took another, SOFTIRQ-unsafe lock in the past:
   (&sl->lock){+.+.}-{3:3}

  -> (&sl->lock){+.+.}-{3:3} {
     SOFTIRQ-ON-W at:
       _raw_spin_lock+0x2b/0x40
       slcan_transmit_cmd+0x2e/0x1c0
       slcan_netdev_open+0xa2/0x1d0

Use spin_lock_bh()/spin_unlock_bh() in slcan_transmit_cmd() to match the
other process-context callers and fix the lockdep warning.

Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
Changes in v2:
- Reframe commit message around the lockdep IRQ lock inversion warning
  rather than a reachable same-CPU deadlock, and remove the inaccurate
  "before netif_stop_queue()" wording.
- Drop Cc: stable@vger.kernel.org.

 drivers/net/can/slcan/slcan-core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
index 7439849..5ad5e47 100644
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -642,9 +642,9 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 {
 	int ret, actual, n;
 
-	spin_lock(&sl->lock);
+	spin_lock_bh(&sl->lock);
 	if (!sl->tty) {
-		spin_unlock(&sl->lock);
+		spin_unlock_bh(&sl->lock);
 		return -ENODEV;
 	}
 
@@ -654,7 +654,7 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-	spin_unlock(&sl->lock);
+	spin_unlock_bh(&sl->lock);
 	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
 					       !test_bit(SLF_XCMD, &sl->flags),
 					       HZ);
-- 
2.34.1

