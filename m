Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400257;
	b=BFtSH0yjEjyLUONPdIqN2XdGaGXQ32GqoGdnbdiMhlwNVNPlll4UTPD0sc5AKMvLmgqg
	 RaC0nBIZC1/71+eIZCM6j5urMuecRs2e3UcLiccPV4Oj/fnJRiL8rHX2GJjuH8aaQ3H1c
	 T0N2/U2hCAtRGJcu/I0RWZMR2rx3sbyHgxBIlqEfceoXAPxZ837BI2HzL6E6UxHrJD1MJ
	 2EBeQpOPZ7Iz3mn7GZ46DmhMfFqVO+Diqd8V4eR+WSz8o/NAsaEr3pbjbx2yI4ApKSfQm
	 Ey6+brPxJ/lB5dlWjo/G3I31nwYgxZik5NE6f6DFaTh1mqR99bitB6yXtg0YbF3rByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400257;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=3DWURvXgUrAj6FaHroS7VzcQwP7FWEzj8RCwKmlfpWo=;
	b=c7q6agnGdkRzyPP5ad23iWUG069jLs/IdvbwSKK1xYigQ0f7+NHEtk8kReXXZJvV1vQm
	 WFlsmz7YbtWfd++5n4VFGUuAbSoWJA7Zl822JU+mrhjPg7MJJOqvkWXS0opaE8mfMUnmp
	 EXTagfgRNJ4ZkPjaKBcZMZTJPYgizBco8XVGI1hqaCfzYg+2Q+qlHat7Pp8Eu7NG1Z4Gb
	 itB6PJNbruP02+t9w5ijLtxOOlLEYhyxQHFdRAR5iknmISjMxZHoNA+T2mdDNZy6a/FkN
	 XJ5q851k5NPOPFzwvesu8pIcfl4U+1D66ychV09t9Rrc1RqgAx3QYXv5EQ23BjMC5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CE9606A32D
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G4FSV010567
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:15 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G4FB4010564
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:15 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <0f2790b7-4586-4a3c-80a3-d329a3fce1de@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:04:10 +0900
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
Subject: [PATCH v16 2/5] can: j1939: fix possibility of UAF on j1939_session
 upon module unload
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org
References: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav111.rs.sakura.ne.jp
X-Virus-Status: clean

There is a possibility of UAF that j1939_priv_put() from
j1939_session_destroy() allows j1939_module_exit() to complete before
j1939_session_destroy() completes, for destroy_workqueue() from
j1939_module_exit() does not wait for completion of j1939_session_destroy()
after j1939_unload_blocker_count reached 0.

Fix this problem by deferring release steps of "struct j1939_session"
to WQ context. As a side effect of this change, we obtain a chance to call
hrtimer_cancel() before kfree(), which is important for avoiding UAF on
an hrtimer object.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/j1939-priv.h |  2 ++
 net/can/j1939/transport.c  | 23 ++++++++++++++++++++---
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 68431534c57a..a770c82820c6 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -293,6 +293,8 @@ struct j1939_session {
 		unsigned int dpo;
 	} pkt;
 	struct hrtimer txtimer, rxtimer;
+
+	struct work_struct release_work;
 };
 
 struct j1939_sock {
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273df326..4345921ede07 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -259,6 +259,24 @@ static void __j1939_session_drop(struct j1939_session *session)
 	sock_put(session->sk);
 }
 
+static void j1939_session_destroy_work(struct work_struct *work)
+{
+	struct j1939_session *session = container_of(work, struct j1939_session,
+						     release_work);
+	struct j1939_priv *priv = session->priv;
+
+	/* There can't be any ref on this session because __j1939_session_release()
+	 * was already called. But we need to make sure that j1939_tp_txtimer() and
+	 * j1939_tp_rxtimer() are no longer running before kfree().
+	 */
+	WARN_ON(hrtimer_cancel(&session->txtimer));
+	WARN_ON(hrtimer_cancel(&session->rxtimer));
+
+	netdev_put(priv->ndev, &session->priv_dev_tracker);
+	kfree(session);
+	j1939_priv_put(priv);
+}
+
 static void j1939_session_destroy(struct j1939_session *session)
 {
 	struct sk_buff *skb;
@@ -283,9 +301,8 @@ static void j1939_session_destroy(struct j1939_session *session)
 		kfree_skb(skb);
 	}
 	__j1939_session_drop(session);
-	netdev_put(session->priv->ndev, &session->priv_dev_tracker);
-	j1939_priv_put(session->priv);
-	kfree(session);
+	INIT_WORK(&session->release_work, j1939_session_destroy_work);
+	queue_work(j1939_wq, &session->release_work);
 }
 
 static void __j1939_session_release(struct kref *kref)
-- 
2.56.1

