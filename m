Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296271;
	b=oR8jhcW2NKvdt6PmtYmsTsi7o+QYM2pYtGvpDRBBcbPZiHxvDjEI7Nta2V0M0cEIV//O
	 oQAo6YcmnzX4L2xnMc2J8KqFC2q51UfLPI48UVfoLpEhKrCiSuIaodObU8h4bBI1+Yl8l
	 CWPQ/b6JzZ4bhAdUlHuF0hKbnWTLZFY5G62N8FZR88RmZBbMlkWmAr93bTd/TfEVU/QV7
	 Njd+vTqluA7NxpWTca74YXMw/s2u5QYWa+QMP6KU4xp9Ydij577sufxJg+ZYWl/XeJ36E
	 LQInOepL5E0QGjcuxjG5bDdpP9/M18w3LUSY5wKEz8RWKtHUxgtuYpTmvq+jV5gmA8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F3iPYfyGM0GLmemTJPUrfucCZdAXaCT6GA3n42jRjrg=;
	b=eKj5bN2eCKFcHxMjMxaUl8ZTBe0AeyoEEzZTM+7o1erE/8ppZlCY/nM7tgKXlocnxL+T
	 GUb/c9Cpniacj5eF71Bqg7OY+n/BHOQjQShAndl0UtwRHAYn1EUS+tEbJ0HSv5uzf0jU2
	 X+NSN6I0GAL7xd5DT3SgyfLPOLjijZA9yC7RJYxuA1JNjIkfU0oJttRAEMBqe3qWDW6un
	 +pbx04UdvIXhgg+bAV/JddqlwCNCU2GaFmFUEj5Pq+2aOUee5J0DdEGiR5vHTYcG6w+sn
	 z9Dvpqzy8qAJoh2ndBqKAVEz0gp29A//HErtdAnG2QCyVp+prTLh5FHfnHHxrHreHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZAkhtpN;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F53606A322
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZAkhtpN
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5b910c838so4806818c88.1
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296270; x=1796901070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3iPYfyGM0GLmemTJPUrfucCZdAXaCT6GA3n42jRjrg=;
        b=CZAkhtpNYa++h8bU5TUdTAk60ez4KdiNU+dnRYFbFn45iRAIMX/5/dwLm8tScWF7By
         saAliEQbOItNcwVeHwNMBn8622ujcZBBq8En/ZzThhvPeAcVVasqU+qKZkNVvkpF2T/4
         mAsl4FzTwD5xZJKeLwewqBp4GcFWkClSaLFZGW3skdm0QFJCofIY77S5fNT130xo6r+l
         x9XFS1VL9ZJzLUL0bsmIxZ6FOuRzw8N5EP26Md+/EzxkRfVy3pkBXWJQuwIaZ+QBLkV2
         r4+hg4vM2TXDQ2htbsKS+PMbvFVJXTlNY9461WwO0Je2Dx8mtQatMbdCiTP9WYdDk4V4
         I8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296270; x=1796901070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3iPYfyGM0GLmemTJPUrfucCZdAXaCT6GA3n42jRjrg=;
        b=f//10FpAneNhMzWsgCYhaT6dtBLl1YeBTHUEqC5A5bEtOMtpFaXo1rSeATVPToe1Fj
         E+dW8CszXdqqaGBlzeIzxrLUEahjj1O6qSnHfYUwA1uLQIUqxhzqw5rnbQzoP/uXBHfK
         /ukNK6kTPVH6T/Yn0hgTD0drBvO5la+XlYIKS3hcjSMQJmGsu85Q4axKdtPlQvGN5e7v
         KkFTJokWodws7tXQjUcoIE3VVuquynm2qP1qqKTdZKJkHGIzT4TvlL78nsKItM84tQRV
         5KtQT+SI7J7VHvf6BmOiK3gJ6LBxb/PiZhWOzxmdqkzZGRwacI96Ik6jWvDSwt5atbxr
         jNDQ==
X-Gm-Message-State: APuU4Z+A1SR4RjWtH1UQoIdo+xT+9y9MEodoGduvXF1Bpn7LBITxstjT
	5PizwrTpwRakDUqBkGGEhurMkDorLJ3QqUPdeJgnKRH6YUU2n9EHR/66p6ANr4X8
X-Gm-Gg: AZFdTZfqVecPmi5IwvzrT8hZH1BJN//EwbVpeVB3wDBmyky9jy6SMUDfFinX8jz6qzD
	NOI2CT57qMQOQgvBm14qe+LDLs97gvunXpSFDAfuGxr9x242tjGDZq26Wy/Pi98hGMnthJes/j3
	iFv9rZU1/OgUezqEDUvrGLAbUDuqSkTxC73V/bISDg/hLRmvjP5e+185+pGP5FAhEO9dAa6pEL0
	6pV4MnBLPxl6xJenYGGoAKkqBsG+ejMdY0ivmb5zCNnupabUxq3r1BbK3o8ljQoSRs9co/V+nB3
	UVFF5kqlX5NCMOPR/IxBrb2zgfO6H2tyxDX49D2ZBnI/Tz3KFGJeHWiddi3vuy6jJzjmQjsZvz3
	zuEvCeZYnkjX6URur+RsWtzl5F7wQqDs9xOgfHmh2TecMjV/IgB+H4SfM4ZwlWawxHkYrzMJwHA
	Z1b0n6KalMbihw2Numkitql/LM4TOfjdG4sGSo/UGOeKhu/idBtFvLGhzRCHAJZN3gXx1ljWYZD
	T6C+UyxtriPyXQ8KPWgScjOWlXTTd2R02DfmmE1i2Qy6TKU4DNMHXoTyvQddS1K3mjb6mApaqi6
	eN/2BpbAl/bLVYlW3UsY04zA
X-Received: by 2002:a05:7022:1503:b0:190:da74:2c89 with SMTP id a92af1059eb24-1b5c3039cf3mr7327380c88.21.1796296269742;
        Thu, 03 Dec 2026 03:11:09 -0800 (PST)
Received: from ramesh.. ([124.123.89.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm165535754c88.9.2026.12.03.03.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:11:09 -0800 (PST)
From: T S Rameshkumar <rameshsv06@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Subject: [PATCH 1/2] can: vcan: use per-CPU stats to fix KCSAN data-race in vcan_tx
Date: Thu,  3 Dec 2026 16:41:02 +0530
Message-Id: <20261203111103.379929-1-rameshsv06@gmail.com>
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

From: T S Rameshkumar <rameshkumar.t@phytecembedded.in>

vcan_tx() and vcan_rx() update dev->stats.{tx,rx}_{packets,bytes} with
plain non-atomic accesses, which can trigger KCSAN data-race reports
when statistics are read or updated concurrently.

Convert vcan to use NETDEV_PCPU_STAT_TSTATS with
dev_sw_netstats_tx_add(), dev_sw_netstats_rx_add(), and
dev_get_tstats64(). dev_get_tstats64() also preserves
dev->stats.tx_dropped updated by can_dropped_invalid_skb().

Signed-off-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
---
 drivers/net/can/vcan.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/vcan.c b/drivers/net/can/vcan.c
index 76e6b7b5c..15ebd814f 100644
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
@@ -161,6 +155,7 @@ static int vcan_change_mtu(struct net_device *dev, int new_mtu)
 static const struct net_device_ops vcan_netdev_ops = {
 	.ndo_start_xmit = vcan_tx,
 	.ndo_change_mtu = vcan_change_mtu,
+	.ndo_get_stats64 = dev_get_tstats64,
 };
 
 static const struct ethtool_ops vcan_ethtool_ops = {
@@ -185,6 +180,7 @@ static void vcan_setup(struct net_device *dev)
 	dev->netdev_ops		= &vcan_netdev_ops;
 	dev->ethtool_ops	= &vcan_ethtool_ops;
 	dev->needs_free_netdev	= true;
+	dev->pcpu_stat_type	= NETDEV_PCPU_STAT_TSTATS;
 }
 
 static struct rtnl_link_ops vcan_link_ops __read_mostly = {
-- 
2.34.1

