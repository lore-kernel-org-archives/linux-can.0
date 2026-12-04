Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400299;
	b=SKaJEzi7omJpBDlSnJOKkIoRfEe92SM4613KIrWxc7ZaIvYfxFF0xWY8H9SqM7vINl3Q
	 OkIk9II31xDP8pzMd/YVFWihYszs8mCBczFUzjrdY3ITrzwt6y41SMb4H/RwHiJCxbg3L
	 n1HfOaWp/JZBlk9Mu37l4m5L+cJhZwKOTC9SYe6FuD9nrfO9+DcOGezoFWdZ+2jBACKSy
	 SIzr/u/oXi5JJ6Ks5t3l2+HB4DZ2HfJmAU7O9FoLG301mKHeNMLFzxr7uOHrdSxwUfC36
	 XQ5+gyiVo4xxPXr4eYJ65xyp6wYi342RH29ykTv7fGSMzK4c2dBzWEP/po4aalS1xoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400299;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=W+osqgv0VeN8oLNmVuNtNfQgr8GELAkcZ6tyrMmSJzY=;
	b=2ZD/tJ0nTS31eD/NhPpxNqmrDhJ7OwRWq+7X+1DSCd1syRBwT/Tj/2eDcSlEQV0d3FBG
	 hOy1tfksfa3vaUZG7Ac8imYDCBXJkdXje7YqAyjBGXVgT5fQR7N/sHrVUKljfuhHzNB0q
	 2h4ucqXqQ2s4mduR4VYz1ZGHpfd/IkNNzSQnAz0aoj9MC07MlWFSFMV9opOvFnv1cep4N
	 UVA+pMAPqEjbkuRpr7M15zJk351n4diRcQveNc/QHVpkayR/E5EyP8TlWSKfKo5IGcjwc
	 QZDD2aEYJK08NNB8MSyxOCi0D3EFUbXMGJdeyJjWNsMeZ4qKTMzQmpiBy+3ZVOMXb+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F525606A322
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F525606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G4vh1010679
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:57 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G4v7t010676
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:57 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <29d5b6ac-93c1-4925-97ec-f94047d26a14@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:04:53 +0900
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
Subject: [PATCH v16 4/5] can: j1939: fix "struct j1939_ecu" refcount leak
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org
References: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav214.rs.sakura.ne.jp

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

Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/bus.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index 7e22a7f7ecad..b8e517c6ad1c 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -74,6 +74,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
-- 
2.56.1

