Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299567;
	b=mz0y46dl1cGmFc7BQvgZg2XG4Tf4tVNuO64P8h2yr1ODH2NLKzYcnn25loakley3yKjW
	 tBDeDnIJ+UtDSB/AcXAvXUaFibVisUU4ENSDsGkS5sRGBodfiwOAPD/smdulllDMwX4r8
	 vR6VCe7yKuxYDrFBm5uNm7GXcDQ1eYOxJaPDIExf6rkMriJPqcOn8XQP0CNchI+XUXlgi
	 LUDkm7XHrT0XHCpzSK31Gzv/lK0jPC+5mZbXJou8HpzE49Fqbs+ya1v+f/uwN6MKgLLoN
	 g6xN305NaACKgbLy2BUTLhWn9iFLmlfN6L8/W3XeTUawaKu5k+U5E1nS4Ce4UUKaWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IF5Uw+V4M090wKzzPi8SL4TF3ikujcUvaivXQKjzDYg=;
	b=1SBMtDQ45vK1y/pjrbCOZ9dgQqXwnEmqnMdFrXKdWvlxYoGLHWOjaqSraC25iE5a9Gmx
	 OWPfn3vs3Fstu7qTexGHSll5lV/x/l2Cf9NbQQzZdQYTWEf1fOGVYJ1PjyldiQqmI3JbF
	 agr+BpltNPp0YHE7lFWn9/YobtOuFYRSTmFBENCjF/J44VZJnazrE/UENn8MnseNjQVag
	 cT7f/Eiiuc5taJVjsklMwF5mLD9vFKM77gVaoZD3Q0ewx/YgW24cC9JZsEigcZG67SS9p
	 1ojGuVPLYN830a6AltVZjPtdmuzINyeI/KQT8LBiocQ+UU0GX9azJ04PzwMS9DhyrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlXWjvLo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91007606A686
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 12:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91007606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlXWjvLo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so10150428eec.1
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 04:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299566; x=1796904366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IF5Uw+V4M090wKzzPi8SL4TF3ikujcUvaivXQKjzDYg=;
        b=WlXWjvLosk6YorrROHTJYPfOvUJEFiZTZoql0HE4NNA7c/M5qecuEnlfyDkDCnlLsV
         WkYNs9TRdo0B9d5E67eEr6wRl0UDkEH2Chgu929QHud8lzk7bIo3yha9YPpBYjOFCO/0
         W1XejyeFxtyFwKoNdz6Lta4ozye2j8FvLrq0AOPfXe+Q8BVwefEviiiuhkEJZNR7jfk4
         AsZM/XmPg2s6kh7vByRr+g6qufP8m9u6GmdrKyEi7BOPeCFf15kXw8016jEmCftVdxg4
         czjpHpX3lvmRc5FGG4odU/IrWbQxIIWqMnbjx1XuC0gHh1bg18Pw1573N6AxbXQy+WDM
         SsBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299566; x=1796904366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IF5Uw+V4M090wKzzPi8SL4TF3ikujcUvaivXQKjzDYg=;
        b=KRlnwJc7x7jURsmXXLm+VFPvtpTfGPjN6ert4t7UEvfNGwLrhMUxEs2j6mDl/VGr+0
         LgsKjvl+cVyr/WNs2Vmie5yPfx5LexZTIhQlby74Trz36o04QzZgYvtrzMPN7moGrWLh
         qobguMeBcW100SvKxY6xwuv6OnhwPGRdmRt3CDHMA790v81CKePr/gu09W/xo+fICFP+
         heS5A4sKD/RHI5AUl8SVS/gjnQGJRJytuyIaUOgGsXkaPqE5Lzk5TIecGZmttN9prIzr
         aDuib0xTB+GBr60YeLKo8tZ5gFFD/9NGvridBHSbAGdR11FUTGft1w+cc0R6KpK/Dvb6
         8eAQ==
X-Gm-Message-State: APuU4Z+Dj9CM1gPBVTQbKcUUuHPAchx0r1EyQ2MIwl9MMuAn49VQB5aJ
	EgJyETGPsZgQVC8vbJuoA97R7IV9Rmcf0rddixGM9jYlDHqCJ18E6gk4
X-Gm-Gg: AZFdTZfcN1VHUgnFLOJnCyxtOXIB8KgYv2RxtTmVApeDhTsxgAXyfCcFsw7KuAyI1K7
	Jrz1Pw9z0h5ekWfftcTo2Z44qcwQRVcb922iBb7Nyyy9HGH+Y0pgUPtL1a3J/acT02KaQXVmInZ
	pYz8p041LZu2xMc3znCoVOZl4Rwg4mh2b1+ri/B4r722H5+kWLgc+a3cvnZjE+n2NY3DAlB3z8z
	+DwNKdiTcc0nkCKocEeoYQWzixR7HdTKCU17dpbQP0iSJMGF4WyCJXCiL1JTDHgplY/Z4Gj8n1I
	xomTsNJJnDH9d93zv2HWCLg6cx+8miQOYbaDby4pNMHt0z0PfnvrEgg72iSIzrhXjzgt9ed0vVy
	SkGLCn3gkLCZqTX69qUh6c0S7VKxP7solSGixMIOIXnpgBegrxMrDl0oYcj40r6qfryPEafRunO
	Lyzten6F8HufhGWqbbxERAuxYNyUrFI2ABqQKfvNOSoWx4+KIUIR86BHieusUzZeSDDcsqhT3ux
	Ih0lE66FcE02LvjnrPfzyTKWOy15/4aUuicv/SGBXI094MfeyZ8do/1z+YN58xRYbcRk7hdzdjX
	NekBVvlGjcOnB9QAq++8Mq4g
X-Received: by 2002:a05:7301:3593:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-3874cfc82bdmr22404eec.2.1796299565481;
        Thu, 03 Dec 2026 04:06:05 -0800 (PST)
Received: from ramesh.. ([124.123.89.203])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm121366187eec.16.2026.12.03.04.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:06:05 -0800 (PST)
From: T S Rameshkumar <rameshsv06@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Subject: [PATCH v2 1/2] can: vcan: use per-CPU stats to fix KCSAN data-race in vcan_tx
Date: Thu,  3 Dec 2026 17:35:58 +0530
Message-Id: <20261203120559.421646-1-rameshsv06@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203111103.379929-1-rameshsv06@gmail.com>
References: <20261203111103.379929-1-rameshsv06@gmail.com>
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

From: T S Rameshkumar <rameshkumar.t@phytecembedded.in>

vcan_tx() and vcan_rx() update dev->stats.{tx,rx}_{packets,bytes} with
plain non-atomic accesses, which can trigger KCSAN data-race reports
when statistics are read or updated concurrently.

Convert vcan to use NETDEV_PCPU_STAT_TSTATS with
dev_sw_netstats_tx_add() and dev_sw_netstats_rx_add(). Since
dev_get_stats() automatically invokes dev_get_tstats64() when
NETDEV_PCPU_STAT_TSTATS is set and ndo_get_stats64 is unset, no
ndo_get_stats64 callback is needed, and dev->stats.tx_dropped
updated by can_dropped_invalid_skb() is preserved.

Signed-off-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
---
 drivers/net/can/vcan.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/vcan.c b/drivers/net/can/vcan.c
index 76e6b7b5c..0108c6742 100644
--- a/drivers/net/can/vcan.c
+++ b/drivers/net/can/vcan.c
@@ -71,10 +71,7 @@ MODULE_PARM_DESC(echo, "Echo sent frames (for testing). Default: 0 (Off)");
 
 static void vcan_rx(struct sk_buff *skb, struct net_device *dev)
 {
-	struct net_device_stats *stats = &dev->stats;
-
-	stats->rx_packets++;
-	stats->rx_bytes += can_skb_get_data_len(skb);
+	dev_sw_netstats_rx_add(dev, can_skb_get_data_len(skb));
 
 	skb->pkt_type  = PACKET_BROADCAST;
 	skb->dev       = dev;
@@ -85,7 +82,6 @@ static void vcan_rx(struct sk_buff *skb, struct net_device *dev)
 
 static netdev_tx_t vcan_tx(struct sk_buff *skb, struct net_device *dev)
 {
-	struct net_device_stats *stats = &dev->stats;
 	unsigned int len;
 	int loop;
 
@@ -93,8 +89,7 @@ static netdev_tx_t vcan_tx(struct sk_buff *skb, struct net_device *dev)
 		return NETDEV_TX_OK;
 
 	len = can_skb_get_data_len(skb);
-	stats->tx_packets++;
-	stats->tx_bytes += len;
+	dev_sw_netstats_tx_add(dev, 1, len);
 
 	/* set flag whether this packet has to be looped back */
 	loop = skb->pkt_type == PACKET_LOOPBACK;
@@ -107,8 +102,7 @@ static netdev_tx_t vcan_tx(struct sk_buff *skb, struct net_device *dev)
 			/* only count the packets here, because the
 			 * CAN core already did the echo for us
 			 */
-			stats->rx_packets++;
-			stats->rx_bytes += len;
+			dev_sw_netstats_rx_add(dev, len);
 		}
 		consume_skb(skb);
 		return NETDEV_TX_OK;
@@ -185,6 +179,7 @@ static void vcan_setup(struct net_device *dev)
 	dev->netdev_ops		= &vcan_netdev_ops;
 	dev->ethtool_ops	= &vcan_ethtool_ops;
 	dev->needs_free_netdev	= true;
+	dev->pcpu_stat_type	= NETDEV_PCPU_STAT_TSTATS;
 }
 
 static struct rtnl_link_ops vcan_link_ops __read_mostly = {
-- 
2.34.1

