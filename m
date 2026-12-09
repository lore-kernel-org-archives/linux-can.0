Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828454;
	b=G81LViA4RfCyzFu885AnC/jLb/SLIWYAmq+m9o6lZOBC5WLD44LS3/AHPgezid/v3L8Z
	 a3MnnS/vq4BEYbPPOgFU59kfPs2mqACK/LEQV6HWavU9Y5tLVBOw8u8NYy6v5R3PeirCG
	 gIkXueMf1NHxo9qlM5GMMVwenVcPGHhhmJEGGsrcPzsfvNpaikSGZgoSLMxRB4DcByH7l
	 k9GZptsJIBKoDngmsPqRFMwipXmV2WPrEItWHsgpUXPmv8ElWVN4a+XO/PsD82Uofg2+4
	 3eD8nxO0D0c62C7fXFYj30CNr94Dzljl2hvc28xvrbmJ28y73q8v/twAx6krgItR/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828454;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Status:X-Anti-Virus-Server;
	bh=IgzzXxloHbYipBTGZhuVM2+1/Vlryb3H9nvB8UV5R84=;
	b=qtt4xQ6ckV4gJeJp03h8om8GF3v+EZtpERyNO3NiLOorFYbQhOi/pD7BaQbMo35FRcWf
	 obd6x3Oh2vMXKGNJFbki95CsiBk2bx4ZU4e8fOdfo2Ded1een+BXvddJ8QDHIajLDeCO9
	 gdjkF1MWmifM53VnL5DrkPMXZZxyNw9zYasHrE/kq+dGJAGgusIpTi+a5HlBZw5ARuZpS
	 vWI66Et/ZtFMU5pN1xCIcwCiuhLHvMJra6iOIkSjP8v/7H8WW0YaZ4ujjWJ3+RGTG8Hpc
	 uWralMhyPzk0GiygX6GEN6w3MpGQs8tces//3R3mfLJDPkwboQeNbQva7OBQPXXpG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A89606A32D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 15:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B9F0jaW089566
	for <linux-can@vger.kernel.org>; Thu, 10 Dec 2026 00:00:45 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B9F0j7o089563
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Thu, 10 Dec 2026 00:00:45 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <96026392-ab88-4dd2-9623-f3e3bef35cec@I-love.SAKURA.ne.jp>
Date: Thu, 10 Dec 2026 00:00:42 +0900
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-can@vger.kernel.org
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Subject: [PATCH v20] can: j1939: fix "struct j1939_ecu" refcount leak
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav311.rs.sakura.ne.jp

syzbot is reporting "struct j1939_ecu" refcount leak, for

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed.

Fix this problem by making j1939_ecu_map_locked() no-op
when __j1939_rx_release() was already called (indicated by
ecu->priv->rx_kref == 0).

This hung up problem was reproduced using a reproducer [1]. Oleksij Rempel
has confirmed using this reproducer that making j1939_ecu_map_locked()
no-op can cause UAF on "struct j1939_priv" at write_unlock(&priv->lock)
which follows j1939_ecu_put(ecu) in j1939_ecu_timer_handler(), for
kfree(priv) is synchronously called from __j1939_priv_release() from
j1939_priv_put() from __j1939_ecu_release() from j1939_ecu_put(ecu) from
j1939_ecu_timer_handler(). Fix this UAF problem by holding a temporary ref
on this priv.

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-love.SAKURA.ne.jp/2-repro.c [1]
Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Reported-by: Oleksij Rempel <o.rempel@pengutronix.de>
Closes: https://lkml.kernel.org/r/axE0Dt6YtYYgDsUx@pengutronix.de
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
Changes in v20:
- Don't use RCU, based on v19's feedback.

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..b045d5c177e3 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -61,6 +61,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -167,11 +169,13 @@ static enum hrtimer_restart j1939_ecu_timer_handler(struct hrtimer *hrtimer)
 	 */
 	j1939_ecu_map_locked(ecu);
 
+	j1939_priv_get(priv);
 	/* The corresponding j1939_ecu_get() is in
 	 * j1939_ecu_timer_start().
 	 */
 	j1939_ecu_put(ecu);
 	write_unlock(&priv->lock);
+	j1939_priv_put(priv);
 
 	return HRTIMER_NORESTART;
 }
-- 
2.56.1
