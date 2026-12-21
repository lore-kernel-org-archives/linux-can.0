Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873174;
	b=XopuSQg1ifT2cXUcFSWcP46X11UFki1+VZ4DJgHQD04IcPmcDiDX15tQdq6fHQZcVNas
	 molmx4HG3Pb9OUzKJoXLCFSsJIVNyN5OcJUEoOEAElh03UgrW0AN4HWCeGNB4Y6BX/D0I
	 oH+tYWalTVZcxCjj6vyaJEsEc0uy/05pHWqvvxVQyVdDH+MzWzoN6p5xZSaZdI153763S
	 6hp6PrcYfOLeNzGUiKUynG4OqktLwA11fC5UjnjVptGzV2uR8D/xgns5qncv6FzgVP6YF
	 sHZObiB/MY07fk+0Ohs1h0MurbvN1K4+F/NNeQG70sgPXqIrlt92gwA/yPsdn718MCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873174;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2U3Bn8W3FDqQR2fh2GVd0eZvK9HhuEldqLESa+XLT3U=;
	b=uo4eFaoDqaBeYWSCvMj6zSRuD6tlmIQyIVHTCD76yWcIPWF0rtIOiwUe+Z5kiZbRNjfX
	 Baxz0BwbjL/myqehR475tUeCpM8XARghB2Sdwb/AeJ3PE68g9HMif53y6BOBFKZqYJAFV
	 EEpfcO15WMY3UaOZjpa/ho5WuTQYtyC9OIcA4mqFi+eo6FYIY4ir+zKEtyIbEZTdLsRrl
	 Nr1pilddi0plFeVMWj5CzuTkvVPBTx8ahXlWOraxsVwS9Yx69f01qwGKwvGI9s/opQKvp
	 4m/I4XjM2DEIarLH0hF0G/BDV2reY5ieVdQkRwcKc4VQuqiTtGjVK8Y9BGFs4H8xM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eiRpImg1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q9wZSgSY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D653E606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D653E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eiRpImg1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q9wZSgSY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797873172;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2U3Bn8W3FDqQR2fh2GVd0eZvK9HhuEldqLESa+XLT3U=;
	b=eiRpImg1xh1TawH7UFloUzz3fydNvwHyyEmfufi7Zom7+nWXCEt14Xv7UF9zpjvGYZ48tZ
	RPItdSovRdft+xs+XluchdC8zTAYDwBNyqtClABWOPY7H8xEJZEtxtkGTOYw3fBvb1sxmG
	WVbcro2jMe0I2AqwEqcwd3kYJfWknE8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-2IR5Eu5aMbafzxOyQMaDIQ-1; Mon, 21 Dec 2026 17:12:50 +0000
X-MC-Unique: 2IR5Eu5aMbafzxOyQMaDIQ-1
X-Mimecast-MFC-AGG-ID: 2IR5Eu5aMbafzxOyQMaDIQ_1797873170
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso859506f8f.0
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797873169; x=1798477969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2U3Bn8W3FDqQR2fh2GVd0eZvK9HhuEldqLESa+XLT3U=;
        b=q9wZSgSYknlk5+kIkl2SPykTDL59h9T/oDmEyEzUJWD3vP72luqvgnqOdr8Lo5TZao
         /8xvJkmdFB4f4dsTh9VxUwKNhPRyf1fne1+Jom2H720nRUcLPKB8xq0BvrA2cQ93JzaP
         Ip3q0Fz/YPewGEKWy0f5V3FEdiDdqezaUVBjrRdNOMMjJ5kXME05KXw8VGsJ6/2CEYkH
         YYtwKRm74tPHclALc0UoqLcItRB2OflkqyzyXyHI1xfUPCVlujsGu2j/eFoBioZmpIXr
         tJJNZLfp0oBYtysyk882j+Gi1rfo3iOf8ll51zZnx1hGPPM6pORiYc4M9rITz3ESnfKC
         O3PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873169; x=1798477969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2U3Bn8W3FDqQR2fh2GVd0eZvK9HhuEldqLESa+XLT3U=;
        b=pd//26P4isCEzLOod01IQHYNYXOsEwWwJqlOlMfLVkb86ZJhbq5osyYVC6125Ax2wj
         TJbk7E7T2cHFJ6nBubynqo+tcJOf6we/aPMHliCVhv7M6D6ANbRBHFubvJOyUZLc7Z5N
         yMQtbXlnhqKUw3/01PSBUiDUW5aiK85ymZUwb9ZCfhFBjFYE2jEKqPL2UWJRYFST7ebC
         yyXtzijgtWO1btppSogFe5j28pqpuc3W658K7FbwTpa8QwcwbIsss30iHUWFzpU3AvJw
         BsI0SK5OWzFAx/odVLmmFef38TuTV/B0GdoLiQnOaRkfjEG0GSqfG4kZJNYELKUH2ix0
         DNgQ==
X-Gm-Message-State: AB4q+uEkXJc9PV78jTJ0joLn+aaUJaI9Fk59+9piaHgaP080Pv5fXm3e
	S+5rhv/zHn2sn1MEAqlr3qbhdRsn5WSfu9Dd+kSd20VTl4tIUgDd3BMI7iyFXyD9f9jXjKb7Uqg
	LqYaHecW5OB4KRUyGJLBW2GZ6ZYRfOixZRJIufaXZAPx1PZnaJpg4kkE1imU3eA==
X-Gm-Gg: AZFdTZdIGCjMu+k2MIro0Wz0KWkYqC7x8GI1Ud6JD3RB/5fDlHbnZjYvkhEJzc7/6K+
	BKhd7fZASKf1sw6CmwddMKDb0jemFaBD+WL57HDgayOGH3Ojc6j8ZO8BPkeBs1cq1MlLBC1ecA8
	r2OubV36ZYHqLkjXjmT7MEv2h1J98FhfGJhra4+sf5MfjJRBmiu7zO6uMQtZq3yV3SSZ5Z9RtQi
	AOQoLUySw7YPBx1G7N9TQS7SnoAuCILlyFaUUuUSs0b0nZxpX9ytLouoAedsIglcVlxw+ORBDQV
	DM9LEfsSggPQJiOEfDEsf+CWIuwWJb+h+BISNJdLjzl8KmujgAOIBN0nKPwdzr3k9UmRL6L+nON
	M34U3vVA0/bO/DaCS43KtbsmPoMlo+SbmUmxclYYTf5SCdlS0kvM7f+mBHgna5gZZjHudq8/z6n
	7171thW9Z+1se7pttH9xE6OFewwc1BARW5AIoPqlGiZYHmUzszz3IjE/4AxOP/+lx/1dA=
X-Received: by 2002:adf:e009:0:20b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4eee1134debmr9689308f8f.17.1797873169466;
        Mon, 21 Dec 2026 09:12:49 -0800 (PST)
X-Received: by 2002:adf:e009:0:20b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4eee1134debmr9689273f8f.17.1797873169040;
        Mon, 21 Dec 2026 09:12:49 -0800 (PST)
Received: from fstornio-thinkpadx1carbongen11.remote.csb (host-82-59-63-236.retail.telecomitalia.it. [82.59.63.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm220019f8f.14.2026.12.21.09.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:48 -0800 (PST)
From: Filippo Storniolo <fstornio@redhat.com>
Date: Mon, 21 Dec 2026 18:08:39 +0100
Subject: [PATCH can-next v5 2/3] can: store socket pointers in struct
 netns_can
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
Message-Id: <20261221-feat-can-diag-v5-2-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
In-Reply-To: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
To: Oliver Hartkopp <socketcan@hartkopp.net>, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Robin van der Gracht <robin@protonic.nl>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de, 
 Urs Thuermann <urs.thuermann@volkswagen.de>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
Cc: linux-can@vger.kernel.org, Filippo Storniolo <fstornio@redhat.com>
X-Mailer: b4 0.14.3

AF_CAN sockets need to be stored in the netns_can structure
in order to be retrieved by the CAN diagnostic module when
a netlink request message is issued by the userspace.

On socket creation (`can_create()`), add the pointer to the
new socket to `netns_can::sklist`. During socket release
(`isotp_release()`, `raw_release()`, `j1939_sk_release()`,
`bcm_release()`), remove the corresponding pointer from
this list.

Since this is a prerequisite of the CAN diagnostic module,
deletes and insert operations are conditioned by
IS_ENABLED(CONFIG_CAN_DIAG).

Signed-off-by: Filippo Storniolo <fstornio@redhat.com>
---
 include/linux/can/core.h | 11 ++++++++++
 include/net/netns/can.h  |  6 ++++++
 net/can/Makefile         |  2 ++
 net/can/af_can.c         | 54 ++++++++++++++++++++++++++++++++++++++++++++++++
 net/can/bcm.c            |  2 ++
 net/can/isotp.c          |  2 ++
 net/can/j1939/Makefile   |  2 ++
 net/can/j1939/socket.c   |  2 ++
 net/can/raw.c            |  2 ++
 9 files changed, 83 insertions(+)

diff --git a/include/linux/can/core.h b/include/linux/can/core.h
index effb5c31ef40..056ea85725d6 100644
--- a/include/linux/can/core.h
+++ b/include/linux/can/core.h
@@ -62,4 +62,15 @@ extern int can_send(struct sk_buff *skb, int loop);
 void can_set_skb_uid(struct can_skb_ext *csx);
 void can_sock_destruct(struct sock *sk);
 
+/* function prototypes for the CAN diag module */
+#if IS_ENABLED(CONFIG_CAN_DIAG)
+void lock_can_diag_mutex(struct net *net) __acquires(&net->can.sklist_lock);
+void unlock_can_diag_mutex(struct net *net) __releases(&net->can.sklist_lock);
+void can_add_sock_sklist(struct sock *sk);
+void can_remove_sock_sklist(struct sock *sk);
+#else
+static inline void can_add_sock_sklist(struct sock *sk) {}
+static inline void can_remove_sock_sklist(struct sock *sk) {}
+#endif
+
 #endif /* !_CAN_CORE_H */
diff --git a/include/net/netns/can.h b/include/net/netns/can.h
index 54f23681e0d4..691dcb808b3a 100644
--- a/include/net/netns/can.h
+++ b/include/net/netns/can.h
@@ -36,6 +36,12 @@ struct netns_can {
 
 	/* CAN GW per-net gateway jobs */
 	struct hlist_head cgw_list;
+
+#if IS_ENABLED(CONFIG_CAN_DIAG)
+	/* CAN diag support */
+	struct mutex sklist_lock;
+	struct hlist_head sklist __guarded_by(&sklist_lock);
+#endif
 };
 
 #endif /* __NETNS_CAN_H__ */
diff --git a/net/can/Makefile b/net/can/Makefile
index 58f2c31c1ef3..7116c8c7f331 100644
--- a/net/can/Makefile
+++ b/net/can/Makefile
@@ -3,6 +3,8 @@
 #  Makefile for the Linux Controller Area Network core.
 #
 
+CONTEXT_ANALYSIS := y
+
 obj-$(CONFIG_CAN)	+= can.o
 can-y			:= af_can.o
 can-$(CONFIG_PROC_FS)	+= proc.o
diff --git a/net/can/af_can.c b/net/can/af_can.c
index 5fec3200e561..7e9ba2072a7e 100644
--- a/net/can/af_can.c
+++ b/net/can/af_can.c
@@ -111,6 +111,46 @@ static inline void can_put_proto(const struct can_proto *cp)
 	module_put(cp->prot->owner);
 }
 
+#if IS_ENABLED(CONFIG_CAN_DIAG)
+void lock_can_diag_mutex(struct net *net)
+	__acquires(&net->can.sklist_lock)
+{
+	mutex_lock(&net->can.sklist_lock);
+}
+EXPORT_SYMBOL(lock_can_diag_mutex);
+
+void unlock_can_diag_mutex(struct net *net)
+	__releases(&net->can.sklist_lock)
+{
+	mutex_unlock(&net->can.sklist_lock);
+}
+EXPORT_SYMBOL(unlock_can_diag_mutex);
+
+void can_add_sock_sklist(struct sock *sk)
+{
+	struct net *net;
+
+	net = sock_net(sk);
+
+	lock_can_diag_mutex(net);
+	sk_add_node(sk, &net->can.sklist);
+	unlock_can_diag_mutex(net);
+}
+EXPORT_SYMBOL(can_add_sock_sklist);
+
+void can_remove_sock_sklist(struct sock *sk)
+{
+	struct net *net;
+
+	net = sock_net(sk);
+
+	lock_can_diag_mutex(net);
+	sk_del_node_init(sk);
+	unlock_can_diag_mutex(net);
+}
+EXPORT_SYMBOL(can_remove_sock_sklist);
+#endif
+
 static int can_create(struct net *net, struct socket *sock, int protocol,
 		      int kern)
 {
@@ -174,6 +214,8 @@ static int can_create(struct net *net, struct socket *sock, int protocol,
 		sock_put(sk);
 		sock->sk = NULL;
 	} else {
+		can_add_sock_sklist(sk);
+
 		sock_prot_inuse_add(net, sk->sk_prot, 1);
 	}
 
@@ -830,6 +872,11 @@ EXPORT_SYMBOL(can_proto_unregister);
 
 static int can_pernet_init(struct net *net)
 {
+#if IS_ENABLED(CONFIG_CAN_DIAG)
+	scoped_guard(mutex_init, &net->can.sklist_lock)
+		INIT_HLIST_HEAD(&net->can.sklist);
+#endif
+
 	spin_lock_init(&net->can.rcvlists_lock);
 	net->can.rx_alldev_list = kzalloc_obj(*net->can.rx_alldev_list,
 					      GFP_KERNEL_ACCOUNT);
@@ -877,6 +924,13 @@ static void can_pernet_exit(struct net *net)
 	kfree(net->can.rx_alldev_list);
 	kfree(net->can.pkg_stats);
 	kfree(net->can.rcv_lists_stats);
+
+#if IS_ENABLED(CONFIG_CAN_DIAG)
+	scoped_guard(mutex, &net->can.sklist_lock)
+		WARN_ON_ONCE(!hlist_empty(&net->can.sklist));
+
+	mutex_destroy(&net->can.sklist_lock);
+#endif
 }
 
 /* af_can module init/exit functions */
diff --git a/net/can/bcm.c b/net/can/bcm.c
index 66cb67bdceca..8282c85d4765 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -1975,6 +1975,8 @@ static int bcm_release(struct socket *sock)
 	if (!sk)
 		return 0;
 
+	can_remove_sock_sklist(sk);
+
 	net = sock_net(sk);
 	bo = bcm_sk(sk);
 
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 182e5dd8b558..956c1a79a113 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1514,6 +1514,8 @@ static int isotp_release(struct socket *sock)
 	so = isotp_sk(sk);
 	net = sock_net(sk);
 
+	can_remove_sock_sklist(sk);
+
 	/* best-effort: wait for a running pdu to finish, but don't block on
 	 * it forever - give up after the first signal
 	 */
diff --git a/net/can/j1939/Makefile b/net/can/j1939/Makefile
index 19181bdae173..113595c25730 100644
--- a/net/can/j1939/Makefile
+++ b/net/can/j1939/Makefile
@@ -1,5 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
+CONTEXT_ANALYSIS := y
+
 obj-$(CONFIG_CAN_J1939) += can-j1939.o
 
 can-j1939-objs := \
diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 754e54e75693..820bf17ccb11 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -642,6 +642,8 @@ static int j1939_sk_release(struct socket *sock)
 	if (!sk)
 		return 0;
 
+	can_remove_sock_sklist(sk);
+
 	lock_sock(sk);
 	jsk = j1939_sk(sk);
 
diff --git a/net/can/raw.c b/net/can/raw.c
index 31bb02d8347e..bce38ae27aa1 100644
--- a/net/can/raw.c
+++ b/net/can/raw.c
@@ -444,6 +444,8 @@ static int raw_release(struct socket *sock)
 	ro = raw_sk(sk);
 	net = sock_net(sk);
 
+	can_remove_sock_sklist(sk);
+
 	spin_lock(&raw_notifier_lock);
 	while (raw_busy_notifier == ro) {
 		spin_unlock(&raw_notifier_lock);

-- 
2.56.1

