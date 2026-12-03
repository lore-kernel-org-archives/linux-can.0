Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298965;
	b=vqczJg0zbeAyne0raYhMGn21hYHqPq4rOn50dQwyYHdpxBeTfK7hoVfUBunMehXykXye
	 MYHPbJ6j+aBBqkBbr/WJN3Meq16rDyQBGwfJF6Dwt3HgFCLCL4VLZuWAkSYfUvcCpdj3U
	 GK75M5OS1RAYrb4XRWbpt+MqJNxL36odYrhJ5cAYFnsX6wfEyq5Wwc9XGMYfDcP4BubJb
	 eKrk3gLNDtixJFG7P8blVkKFQC559LLqr7AmvbWb5z99tIrGa4+VDusfbvRd85AiwjbAC
	 juCSsciOWKRWWjuZfZ6yAiJUcvs/M4HtwzUjCkANTBMDL5adFQPCzx7pIpRn7QHG7wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298965;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
	b=mweYvMxxZB6HxdbNSATXXr+YIJ9qnJAHSFBOAnumkjkeC2Edwk+UREjVttV7NJoiwNs8
	 RYEOnHwZ3L4URhra9JhG33dN0/Nnzt8wh5K3QfvFNQe/mZJ5Lw6JRwdfmqI4TjtyZx9Yp
	 9+YZj39FkReV7L6rhX+nEXLrsChG1NP+h089WMgAAeNHylVXkS0qoh7F58rO63SDO7ORj
	 Fb/V4pzG85Spt3K0ljPREfFTHTeR44edpu8x15oPrRRtfLCco/SYoL11r3vWC4nuRRJk5
	 824dPVlyl5mvQx3N40CWTPNnPvAf8FBKV+8yFIrWEnCSeZneLMN8bMamZdJ0dXMCE4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VcFXTWyw;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dzSh7Cd9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76DD606A32D
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VcFXTWyw;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dzSh7Cd9
ARC-Seal: i=1; a=rsa-sha256; t=1796298957; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=GF+wYjiWZIoCV/ARszRFsYA/CvypAaRP2iYgMZSujZl58oeqpAvQ7DRkp3mxUGeSfn
    CqJaMhcxyamLNYNJStxCNRiT2+Ds2FVudqR4oRwaxmHs1zDJPnAj6nnZ5JZkFdrji8eK
    vFmzWScDd6/UjD7qbOoJfVE/tnfG6ANFMvnHZK+yWxSln46X9faxkaRxOMgu52uUaCON
    hP4dcnOeBBbUYlPZjJaZgOtfsBHYblBgEWipZLLAzkGYj5L1Lm2BfcduKRP9VC1sdkZ7
    GG776kmO49trrYgRz2M6HP0FKBr/1+kmDqSoc/QJv4jlPHdTd76KvfDKJm8Dc/PQMsyf
    vxGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=an3hA4tqb70lMzkfyX54jFiDVqt+NlHGvHxcdMDYTlR/u3P+EQrw0qBLstQOrZ0J72
    DvOiAd+FPlukYmnlafM8spXpje3eCjV7UzULxFlryDTxTp104GUDBOMAZ7JSx1aircSe
    utzy3Z62ovHDZD5dHfDe7GrzkOdrbM6A5YXqQD6v6ya9U7wSctOxMWccpQtCC+v1+Rpe
    xF21Dr2GZtFLq7slowRFxfVIjjMT8d2gS/Je+u6Iugs3SNNNpqxfgEZrC1Ye3RNsyjsL
    Rc/ZsCTHPcV0CvNJQtKc4kUliFrz1kPiJsDJEgvuFbccWLqQGX+LhGuZbMVwh4va5NZT
    BZ8w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=VcFXTWyw5Uo60RxtxBFD5/RY04XvXQp3/o+800DAKrdB38Wvf0gG1L+If5UHQMBBr9
    74YXJXTnWKDtopbMcMiAWOuoIda+otseGDSq+YO5ireJ8etOJl5s2pMHpm7I/qA+oPuQ
    WaFjCCVGXZkOgOo4r7NgDyHFLEjDBgW/QNdjCtKw8znlQftv2flcwGhs4kypidpYL+G6
    xyyfX9IhMBCNjKhn0P2RBqW1hf6LOnNfzSZs5Bbk2+y8GrG6dug0gzE3b0ECTgHKazNf
    qFviHEEzIUQnFsPIsBsTWckYnOfteSyaUYoivonXGhUKVFZ/N7R5Vl9wTr9pfKR4yl8d
    EO/g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=wocQoPAps0JOc5F1dwrA4h+qo+ZNhYWhH8KGGsGUypc=;
    b=dzSh7Cd9BY4TU6rkTOlnP6Q+X78/+w91mHo8bVnz4Qj8TnmxKrCOIcLYx1Ku4zZX6v
    Rbwq+5jJ9aZPBniLehAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtvSQr
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:57 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:52 +0100
Subject: [PATCH can-next v5 02/24] can: isotp: read socket options under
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-2-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=3584;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OvgMeXosGEkafPPE5sxu1RvDRCrMM7WvhEWKSgjk5t0=;
 b=0DB6jfmxt4AJfmDBSP+7Bci3Xr8vbs2tr6VdX3tWqaXNVevZKurYYdpHmENiDf+SLb5f5qGrB
 NdszvXUYpimBB8SmqlI0gaUUQv77tv30aMBlqhJ+NBNjL9OveEGUDDh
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
RTNL.

The socket options have been read without a lock before commit
"can: isotp: use a private mutex instead of lock_sock()" as well, so
this is no fix.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 642fec500af9..98a7e489ca3e 100644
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
@@ -1860,53 +1860,69 @@ static int isotp_setsockopt(struct socket *sock, int level, int optname,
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

