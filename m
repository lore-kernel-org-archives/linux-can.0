Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204881;
	b=gVM0PRZnb27kvFxnDrgdz+KcdmdVKyPI6DbEyHO8v/8l5XsPfu5BgELcN58bhrzzapOo
	 khdFqThPPqczsaqRi5n7uj55nD+oaaxYgdFZ9uIzrj5+49yzwrBVVOzNoDF9VHWa+ia3M
	 vIPfeOn+aLJZ0MnnUAazKTR1Ct1+mHWqRJ/0yecmO2+bYvGLjAm8GbMrlqKNd8k/me6wj
	 7T27ZscHeuoCCYg/0rL+a4aB+Q0eeA4b7MEBC6AwuhtkOWacrYKlJKF2yDZ+BKzBDQvHQ
	 mPhe++9SEXBM6wMyfkgWwnHA3hqWaE67+uk0jak7GiONXvzdlj0zS3xdJpa5kbikcWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204881;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=i2Htb3LMFOFcF+OxuuDQTU1ZJR4jciiNKFCX0d6zHrI=;
	b=zmfzuP8JVp+j25K8CdQmUDPxggYrJROhzbUHSd78FmwVwzILrPfmzWhwQWrWSbU1YRXK
	 HN4ladBfoep/GjDz94sQttIushqMpN51pW2A0m2smn31OngOdj3O55atfFYR1y+tw8m4Z
	 Gk5JnFHmRuCmIxwFW/QHcG9w90DveLV4V5j9BctyMaE4V+aQEEgsOiNih7ilMQcsJQlhf
	 JUTgPO74EgHeqGKPDGX6nHyODGmad0oGov7YC0Nt+jZlh87hh4WUHUGS9dQlBXmyMSiyC
	 qXPESEovp9HC1dxuySkWcpSFve1RaU9yAXJzfWZmeGC1bjYoGyG9QInJnhg9ftrUsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBD1606A31A
	for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 13:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BPDLIFh071368
	for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 22:21:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BPDLIsH071365
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO)
	for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 22:21:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <5f5b5eb9-342e-4118-b63c-54cb62a8bf1b@I-love.SAKURA.ne.jp>
Date: Fri, 25 Dec 2026 22:21:19 +0900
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
Subject: [PATCH v2] can: j1939: fix possibility of UAF on module unload
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav212.rs.sakura.ne.jp
X-Virus-Status: clean

Since module refcount is currently associated with lifecycle of j1939
sockets, we need to make sure that all resources associated with socket
("struct j1939_priv", "struct j1939_ecu", "struct j1939_session") are
synchronously destructed before socket is destructed. Otherwise,
j1939_module_exit() can complete and memory for this module is unmapped
and cause UAF.

Fix this problem by also associating module refcount with "struct
j1939_priv" (which is held by "struct j1939_ecu" and "struct j1939_session"
until their destruction completes). A refcount leak in "struct j1939_*"
after this change (if any) will cause "rmmod can_j1939" to fail with EBUSY.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
---
Changes in v2:
- Don't use module local WQ.

If I recall correctly, there were 6 problems pointed out by sashiko.

(1) There was a possibility of deadlock in j1939_ecu_timer_handler().

    This problem was fixed by commit 32ef7b4de77b ("can: j1939: avoid address-claim
    timer deadlock").

(2) There was a refcount leak in "struct j1939_ecu".

    This problem was fixed by commit 9b66149381eb ("can: j1939: fix "struct j1939_ecu"
    refcount leak").

(3) There was a possibility of list corruption in __j1939_ecu_release().

    This problem will be fixed by "[PATCH v3] can: j1939: fix possibility of list
    corruption in __j1939_ecu_release()" at
    https://lkml.kernel.org/r/49a742ed-5723-4b97-8702-a128554a61ff@I-love.SAKURA.ne.jp .
    sashiko might mention this problem just because not yet landed to net.git tree.

(4) There was a refcount leak in "struct j1939_session".

    This problem will be fixed by "[PATCH v5] can: j1939: fix "struct j1939_session" refcount
    leak" at https://lkml.kernel.org/r/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp .
    sashiko might mention this problem just because not yet landed to net.git tree.

(5) Module can be unloaded before all "struct j1939_*" objects are destructed.

    This patch is intended for fixing this problem. sashiko was repeatedly complaining
    that timers are not canceled synchronously. But waiting for destruction of all
    "struct j1939_*" objects can imply synchronously waiting for completion of timers.

(6) There is a possibility of deadlock between j1939_session_list_lock() and j1939_session_cancel().

    sashiko might mention this problem, but I will post a follow-up patch to fix
    this problem after the patch for (4) landed to net.git tree.

 net/can/j1939/main.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
index d9384cf0e356..1a03dbff0a17 100644
--- a/net/can/j1939/main.c
+++ b/net/can/j1939/main.c
@@ -132,6 +132,11 @@ static struct j1939_priv *j1939_priv_create(struct net_device *ndev)
 	if (!priv)
 		return NULL;
 
+	if (!try_module_get(THIS_MODULE)) {
+		kfree(priv);
+		return NULL;
+	}
+
 	rwlock_init(&priv->lock);
 	INIT_LIST_HEAD(&priv->ecus);
 	priv->ndev = ndev;
@@ -165,6 +170,7 @@ static void __j1939_priv_release(struct kref *kref)
 
 	netdev_put(ndev, &priv->dev_tracker);
 	kfree(priv);
+	module_put(THIS_MODULE);
 }
 
 void j1939_priv_put(struct j1939_priv *priv)
@@ -281,8 +287,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
 		 */
 		kref_get(&priv_new->rx_kref);
 		mutex_unlock(&j1939_netdev_lock);
-		netdev_put(ndev, &priv->dev_tracker);
-		kfree(priv);
+		j1939_priv_put(priv);
 		return priv_new;
 	}
 	j1939_priv_set(ndev, priv);
@@ -297,9 +302,7 @@ struct j1939_priv *j1939_netdev_start(struct net_device *ndev)
  out_priv_put:
 	j1939_priv_set(ndev, NULL);
 	mutex_unlock(&j1939_netdev_lock);
-
-	netdev_put(ndev, &priv->dev_tracker);
-	kfree(priv);
+	j1939_priv_put(priv);
 
 	return ERR_PTR(ret);
 }
-- 
2.56.1

