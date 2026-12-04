Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400275;
	b=ZDzba5G1AE07k472pgTjMOTcLhq8QLaCbbttEu2r0vfw3TsHbvtPm/BIIOedM2hlj5Gz
	 WdnufNQPWk/HMY0TLexFMu2/8631DzH5A0BGHCFXBgp+ygk/0hnyn/qIxymgYZwrluMfj
	 WJJ0ZEzphK36s3OUl6s2ZB7g6+qfPnunrshvqWSZPWXDKf7yvbunp70336bjj/530Rs+y
	 6PbW79/Wj4na2EsCW1p728FEIzs1r2g6qswzO8Rv5f/no7/uAbalO4FQYFOHTTGQp/pF6
	 Z7q0cAYWAn+HShD6f+gDGyUEcEfofcDThLk7mZZzzcYpdKWWA+rm4ELVA3XWornpgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400275;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=V55r8h6nw0TM4evmXoxO6T0Z50NMf2NgmB0Mm7lVXRM=;
	b=WLTSlLMrb64IPbCP74lOc9AajZA/WFtKBzSJz5SnOWd7fhOU9nNYybE4PENY6FhGzxfs
	 66KAS7WuQ410aCwTI9E19t//RbntjhBAmhIrvRJl64yiyJgwhIUec18Yq5U5aRVYW0RQZ
	 fwvGn6kNmS9buT0GFuzRTGV4RG/gWz86Rt/IweIMXHtZsIGO6qiY+08EP3+2INOyukHap
	 kgRM0XivuC/B7GyhKQnf6zbcX1OyAr5aqlc1nRiarG0I6Serd3noGYva6QHU0YXgamS8P
	 uuZp4ldcRYRm5VC5KWZza0n3PgdtVtsIG1QjU/SKWM3uSdWpD6pjhopMkI9yJSjxLbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C29606A322
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 16:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C29606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6B4G4WVG010615
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:32 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6B4G4W8Z010612
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Sat, 5 Dec 2026 01:04:32 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <0d53f460-b7b7-4cb0-a74a-42f122549e18@I-love.SAKURA.ne.jp>
Date: Sat, 5 Dec 2026 01:04:28 +0900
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
Subject: [PATCH v16 3/5] can: j1939: fix possibility of UAF on j1939_ecu upon
 module unload
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org
References: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <02d9f333-d774-4cec-9d12-cb181395fd8a@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav313.rs.sakura.ne.jp
X-Virus-Status: clean

There is a possibility of UAF that j1939_priv_put() from
__j1939_ecu_release() allows j1939_module_exit() to complete before
__j1939_ecu_release() completes, for destroy_workqueue() from
j1939_module_exit() does not wait for completion of __j1939_ecu_release()
after j1939_unload_blocker_count reached 0.

Fix this problem by deferring release steps of "struct j1939_ecu" to WQ
context. As a side effect of this change, we obtain a chance to call
hrtimer_cancel() before kfree(), which is important for avoiding UAF on
an hrtimer object.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
 net/can/j1939/bus.c        | 19 ++++++++++++++++---
 net/can/j1939/j1939-priv.h |  2 ++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..7e22a7f7ecad 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -23,17 +23,30 @@
  */
 #define J1939_ECU_TIMER_RETRY_WARN 5
 
-static void __j1939_ecu_release(struct kref *kref)
+static void __j1939_ecu_release_work(struct work_struct *work)
 {
-	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
+	struct j1939_ecu *ecu = container_of(work, struct j1939_ecu, release_work);
 	struct j1939_priv *priv = ecu->priv;
 
-	list_del(&ecu->list);
+	/* There can't be any ref on this ECU because __j1939_ecu_release()
+	 * was already called. But we need to make sure that
+	 * j1939_ecu_timer_handler() is no longer running before kfree().
+	 */
+	WARN_ON(hrtimer_cancel(&ecu->ac_timer));
 	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
 	kfree(ecu);
 	j1939_priv_put(priv);
 }
 
+static void __j1939_ecu_release(struct kref *kref)
+{
+	struct j1939_ecu *ecu = container_of(kref, struct j1939_ecu, kref);
+
+	list_del(&ecu->list);
+	INIT_WORK(&ecu->release_work, __j1939_ecu_release_work);
+	queue_work(j1939_wq, &ecu->release_work);
+}
+
 void j1939_ecu_put(struct j1939_ecu *ecu)
 {
 	kref_put(&ecu->kref, __j1939_ecu_release);
diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index a770c82820c6..c925443d2a08 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -43,6 +43,8 @@ struct j1939_ecu {
 
 	/* count users, to help transport protocol decide for interaction */
 	int nusers;
+
+	struct work_struct release_work;
 };
 
 struct j1939_priv {
-- 
2.56.1

