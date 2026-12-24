Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121056;
	b=Hp62mB/eGSobQKN+68VqFXNGZ/fqAZWc0JPgTl8/5IcsXuCp+8DlP4A0O5rynp9D3LE1
	 LBwSkc0AIZV1N6ezzPBcvPZ4Ozc31O+bEkgq1Is88hzLpLhsK4RidWGyifTxWKQQ3rbEa
	 v8677pcHsVfUExxdy6LTMRsKuq54MojPYZYvX1H5Xs4/JGjfHY779gNnRArVW6o2Yy7le
	 ZhQ6sFe/sR/LYym9Ol5VLVEu+HlqM11iN+tTFJRlAdpwHAlO70wuxoW1W/pECZuSdoVVf
	 J6nGVg8ldbfT6Xd4830kM+cQnjZ+WHruS0BXUVc6kP2xlrMiRUnaqfKMxSPe83cqKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
	b=EKR9y9MnylaIFEtIQHgLHNHIClAzeitA8/Wtqvb5drgF5z07qPNB2RohcvFIaVopWyxB
	 PmLA9zaZYHiaQwFKekSz8R4r6WsgCoAQO3vaUCws/l3O7LpTZWyWdr/TEmgsC1Jjq2Ckj
	 A82e8DdczA0WqnNa07Z/3rlW71flee0eZQxlfyRhBiKswD0reG00e4PpgT2ywlWj2t58u
	 9RLIssKNmYGIg/gR14lfLPEuCrdIV1zKJFVjws93lK0wOAB50y5RJ435yrl7qWIcXIwNu
	 uJRO7MeWTaurzf7NVXmVki52LtI8Hj60xO3Mz9w8VUYhejecGyUCYnKHWk5I4XsgRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB083606A31F
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25215635e9.2
        for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 06:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121054; x=1798725854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=0XzOKzlMES6jKIt4BzFQXl4tPbOH4Zm+4uDk9pxX9zV51tc5qz4ReR4yyAtAf3EMdK
         +pPmeDZZy938dvlz+pskgV7RI6DnXZ54oe/Mbavmz9yuK+kaZaUPlcRlfZR1VzKtONhy
         5qjcwcUB5UrG8FCHZHhSY/f96s4aXHG36AWltxJe1Msz4xBiezcHHvZSBdRTndUTBw7M
         v/QubxHNDyogzvQ57hZXparI35kPUB/MMkluE3M7T+xHjKUQQT3fH5xut93ZvMdwAX4U
         6smAEu5vDQnR884yoI0wnovHPlOTFZjdAgogwK3FKwi+gSKDCB+Sj36+nj1ix0lbaL8O
         tbSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121054; x=1798725854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=ZqBAZwxygJHV2AbVN5Tekl6/K0nyFRd1dXbcN2+xwNl6IsznaRhgC+DDz4fvc43GGT
         T50qbsMDDe3HhbOppgrKtRKZsWEllEi1gXQTPHcG00y2x/GzecHrylnrskpZA6VRgYUj
         9Snq4fELY+f+PDrtu3dVdW75eVGihAWdLgRqmderNe+m8Ka0M6QTfgGPp9dMMOcKfXYU
         PublyYUIoJu2YtEiyqTGXFXZvgFDPuydAt7PDbkuy2BViN89ANxAlOxMvOPXfOm/Z3/M
         J6x6kU52CKKjD8XyEomzcuDu01cQBLPzCLfWyezISdlurSMx3iYeQeNq/c7Zb75/fG76
         OFXQ==
X-Forwarded-Encrypted: i=1; AL+hErGaTxG6gAEi3QnGf3InMl1JQTDEqQukmuJwMi3uahgmbgISTPx3ZZz+sl3tF5uxJ7+FD8XJtN+XH18=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Ij0N1nNDOw3AKxfz8RAlWXemnARz7EzKL9ovC7Tk2/qcKOQz
	E7mk7aagtlmPeQt1tcWCOLteWQ+a0HZMAFg6rnJRFuzvgp4zQg32+dc=
X-Gm-Gg: AZFdTZe/cUUJbcPjnKi6fuC9lt5gKlhtq19daUpgyGkTCA3h1EFTG+sYfQPf38pc85d
	SWQlnJUeWircM0w8Nq0Kz8QWvGniX37/dRcNhszroFlDmzX+kvXA4F/rTT5tEGsBWOeuOGBISKX
	95ztY7jWAYYEpvmr1uKl2gZtza6v9ruX0P8aGZkAr88UfZKzFsVnlN/hbcqcywQTyTBRJDIXa3v
	PNBpGTUVRkDvbP/Oi4lH3pbh8/aIy9bxqeHFRAi0Qb6gYQ52GLlVHlItgvKKP6eqyPIieDyqLqK
	e4iJriB377enErYSaaqug3eeEzpgh3/5cyg5prXnnSRdgRmEutss5RdQBoOqY2Lg9xd0wbntJ3d
	1BFfFq4aO66jHTGmit1/xF/3Kf5ZmBga6shFjDsWo0aR4E8gtvPiJ75c1OP0iQSjFVN4+OL7/Qg
	NTsOQQazySoEWl9kAvaVZ3viNg9GmAYgr54d4rQXA0fSXjAQKWxkSA88noC2gBGKtfrqXIC//fU
	i97AnptKyX9XI/PO00BGP5oJSgnZdu2d6FYDIjBLFuCkjPU7oL64GRsQnTnCjKsfrhCFKKwHK0P
	Iba55wpitKeYakWSons1EVnBWn00NThWzyIk
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr109933025e9.14.1798121054153;
        Thu, 24 Dec 2026 06:04:14 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm456994155e9.13.2026.12.24.06.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 14:04:05 +0000
Message-ID: <20261224140405.549609-1-tristmd@gmail.com>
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
ECUs. Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() calls j1939_ecu_map_locked() which re-maps
the ECU into priv->ents[]. This creates a stale reference to a freed
ndev, leading to a resource leak and potential further issues when
the priv structure is later torn down.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping. This covers both mapped ECUs (already in priv->ents[])
and unmapped ECUs with pending address claims.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Cancel timers for all ECUs via priv->ecus list instead of only the
  mapped entries in priv->ents[]. An ECU with a pending address claim
  has an armed timer but is not yet in priv->ents[] (sashiko-bot).

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..d857e93140c8e 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

