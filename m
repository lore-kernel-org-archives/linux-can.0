Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=IaJBWUy8uMKWOipghT/ACchdRRpQB43z8IHRKCmJqOA1WaEG0FwrhKT2fI96ZMJ1t7mD
	 aOj/19pSl2dgHwPFQvObou+zh+1OKK7koDDygmz7F2Y4s2Nj64iOumgjyh9moS9HNRqsN
	 Hrp8lPN+T1WpovW4kxXszPmOpLRmDNfsvb+naJ1pyLvcrHL0PrB7xV7H29Qjc/9/ysT5r
	 ekzjuEgDJg3hbg87u+jScRGZgg00W6kVNFlPB98NOG27lKnLHSJnnoqzbs63BrZnVgp45
	 d8/DvGVCqIU2nvN9N8DJtkqEF4wBS4dCz+xwmxgWyxYWJFycVxZljEAKh3iNdWR1eKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
	b=Os7f2S6u7FPNT+aXfEpbe0wp/lAw+P6x3UpDetSNWaAucpguZCSzx6QBNJGcvUcOi3V7
	 Srky3Mnu4w4g+yYUCD9vG0lfqIyKzK2OV7mZ0ol153LtlgwkIYonZUlQ0OSA/PaX4AOdR
	 5XwRrjND6i52zwe7wqrZOkgsfFXb5GkkIZTx1n4emrFXs9O/ujGs9buvgsbHw77x9XRbF
	 QL5ucoQwhh9rAh+LcxyG/eN69WlMtAb3mCXJc6bmrIQ6R7V5jpVr1hY+ZHE9FzmiD64S+
	 MnXFMN/xigKB9GWlHeVzenhqvRYI00aMn3bpNdYxeFefD5fwGfRtsKAkwFr/UZj7JUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=n92b5B0r;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hUBqL7b7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62592606A332
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62592606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=n92b5B0r;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hUBqL7b7
ARC-Seal: i=1; a=rsa-sha256; t=1796476798; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=I0Z6aloHnFE8oOUycC5p7K99IAlT76RBp1jwDATUbnrSsYjzx5ubmnJmd+geglcbeg
    Qlu3P/xVBdLBf64Ztt1Nsv+Gkj02wvfXdtBMJPG5ihQmC6yxw5hmwMjl1I47dDWT9Irj
    QpAOduNPX+CMQsVncbczw100QCI20HmU1cYeuz0o8rick7yVP5f1ECTJYyIodg3kFzOi
    IraTPFh9qLZHPLN+a3hf9jk+NWLZZSlYAPNyxJFkWakBPHVQM7D6Bs9aWjKvpoyMh8th
    z7uJbmxoYlqD0Df55d1fMi3bomd28cguX7+eRA1O8JdjTBrINm8r5rO8b54Zvo2kHArj
    W/Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=AyLaTWkO+uNmhr0yoyypfMcLxnkl7WG5OprPPfjJv26ZpNDEr6dkg81HZzA0pnkXqy
    nhd7DkBtyd0tgeSxWxosKA2+ODOgIWyV+WChs6y3svRSe4QRFmE7ltCZenHqZKn+vHzr
    3o5XBOqQt6eGI7tk7xau8JiI9lLK8lFQThdOilFQ5dpc+YiFa/qRz32nU0HfgLkAVp84
    M7TTYwCsUaSbBQCQxOB0jGowKFarUe1g1UAePZduW7Ki03LzsltcTH+u2zcUmnBflviY
    ryTWWsd8zKdAOD9pdj9s/bgRyc7zmZ0CcknNZvgb/kv0f33kCKJqqBJYcb26goEg4+UN
    w8CQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=n92b5B0r281+xKjlAVP0/LLvz7R/KpIOVEFFiXdiAMK5nxXtyIwI1LhZKYBL+8/sVi
    qH27A2aSaRxPGd3jcgaPU4q/kjooXK78b5lL9i6Sz6L+CQAOljwT7Le2ECPM4DjxBfex
    VWfJ5fSQ6Jzk5PKGMgPcXABv2TH9zWfPBfXHZNogHFf1fBLTIfRiX1d7gWGsJGYkNPxj
    bCBkqJR9RIgLuxH9GFl599lqIjLd1TUQ+6FJSaatyAnBVKsaf/+Dtc7mKFi4VtA6YADe
    Qf9/wuyjFGjwsvDKpIli6kWUEe75Pm2RF/rtIc6RcxcUc50DnMWhMT4e7PKiTFcXVjvG
    RAWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=EaynvLpI/Rz74mdnHyRi0nPqxz7RXgdnOFr67Jy//7w=;
    b=hUBqL7b7DPGsXmrMlpEQOISuJXpdwUnB8CMNtlJ8FKJBK1s582ISRBWIFHoPxCnOXd
    qpl9+sxFVmrZM0OgkSBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJwbo8
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:54 +0100
Subject: [PATCH can-next v6 02/24] can: isotp: read socket options under
 conf_lock in isotp_getsockopt()
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-getsockopt-memcg-isotp-v6-2-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=3806;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=/KJDBwt3rcnyuYZuaNnGmZzcSG05OsR9NPe16ctsOAU=;
 b=OzzV4edseZqodua4Srf9/fWVH9wIfdh1hkTUBBo7pnQnD71Jme5TRgGoGrvL4c6UkgPF+jM/6
 A1EqmJCr+VgCDn8AUwkoNhuiIZ27jT73PPtFAvkRy6xVBzKmXvTZodr
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_getsockopt() copies the CAN_ISOTP socket options to user space
directly from the socket without taking conf_lock, while
isotp_setsockopt() updates them under conf_lock. For the options that
consist of several values, i.e. CAN_ISOTP_OPTS, CAN_ISOTP_RECV_FC and
CAN_ISOTP_LL_OPTS, a concurrent setsockopt() can lead to a mix of old
and new values.

Read the option values under conf_lock into a local variable and copy
them to user space after mutex_unlock(), like isotp_setsockopt() does
it in the other direction. So no user space access happens while the
mutex is held and a stalled copy can not block isotp_notify() under
RTNL. The local variable is zeroed, so that no uninitialized padding
bytes are copied to user space.

The socket options have been read without a lock before commit
c781fc329528 ("can: isotp: use a private mutex instead of lock_sock()")
as well, so this is no fix.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 642fec500af9..80ea1f168adb 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -180,11 +180,11 @@ struct isotp_sock {
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
 	spinlock_t rx_lock; /* protect single thread state machine */
-	struct mutex conf_lock; /* protects bind and setsockopt */
+	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
 static LIST_HEAD(isotp_notifier_list);
 static DEFINE_SPINLOCK(isotp_notifier_lock);
 static struct isotp_sock *isotp_busy_notifier;
@@ -1860,53 +1860,72 @@ static int isotp_setsockopt(struct socket *sock, int level, int optname,
 static int isotp_getsockopt(struct socket *sock, int level, int optname,
 			    char __user *optval, int __user *optlen)
 {
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
+	union {
+		struct can_isotp_options opt;
+		struct can_isotp_fc_options rxfc;
+		struct can_isotp_ll_options ll;
+		u32 stmin;
+	} val;
 	int len;
-	void *val;
+	int err = 0;
 
 	if (level != SOL_CAN_ISOTP)
 		return -EINVAL;
 	if (get_user(len, optlen))
 		return -EFAULT;
 	if (len < 0)
 		return -EINVAL;
 
+	/* no uninitialized padding bytes of the structures to user space */
+	memset(&val, 0, sizeof(val));
+
+	/* Read the option value under so->conf_lock and copy it to user
+	 * space after mutex_unlock(), see isotp_setsockopt().
+	 */
+	mutex_lock(&so->conf_lock);
+
 	switch (optname) {
 	case CAN_ISOTP_OPTS:
 		len = min_t(int, len, sizeof(struct can_isotp_options));
-		val = &so->opt;
+		val.opt = so->opt;
 		break;
 
 	case CAN_ISOTP_RECV_FC:
 		len = min_t(int, len, sizeof(struct can_isotp_fc_options));
-		val = &so->rxfc;
+		val.rxfc = so->rxfc;
 		break;
 
 	case CAN_ISOTP_TX_STMIN:
 		len = min_t(int, len, sizeof(u32));
-		val = &so->force_tx_stmin;
+		val.stmin = so->force_tx_stmin;
 		break;
 
 	case CAN_ISOTP_RX_STMIN:
 		len = min_t(int, len, sizeof(u32));
-		val = &so->force_rx_stmin;
+		val.stmin = so->force_rx_stmin;
 		break;
 
 	case CAN_ISOTP_LL_OPTS:
 		len = min_t(int, len, sizeof(struct can_isotp_ll_options));
-		val = &so->ll;
+		val.ll = so->ll;
 		break;
 
 	default:
-		return -ENOPROTOOPT;
+		err = -ENOPROTOOPT;
 	}
 
+	mutex_unlock(&so->conf_lock);
+
+	if (err)
+		return err;
+
 	if (put_user(len, optlen))
 		return -EFAULT;
-	if (copy_to_user(optval, val, len))
+	if (copy_to_user(optval, &val, len))
 		return -EFAULT;
 	return 0;
 }
 
 static void isotp_notify(struct isotp_sock *so, unsigned long msg,

-- 
2.53.0

