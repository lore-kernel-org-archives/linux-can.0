Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873176;
	b=a9t0zbirEfGBEsT/Xybaw13Dah28wRcFP8W4KpRrlZMDOXZTia21ZgG4aXhB1GLiXeM3
	 k47o8vFMqbmpKPYt80vA1YvAvNGIaMJakdzaLq+tthL8Lrl++7OvnzZ3nLYUo2T7k+IBE
	 oulc+Df9sJg7ykX0DSr4XAiHTOXg0Bgx70Fhu28OcWH2LF5TWEn0lpgTCSFldPdohB/l3
	 /Fc9kwO3Vrb1p49/QSRdK95HTAOGucjY1Jzxx+ZJC8QkhRoVdKALmJRRwjp+ni/Hbw98E
	 TrwHPIYn05ukhEwFk4VvcKTYPCGr1sznh9a2QJn6NNHjT7eDCZKbp9aHYdhO++ccg7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873176;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kXqCXjFeFiXw7Tl5hJXqvEuBGivLM8cFpuHj9FrNJiQ=;
	b=1miLQy1vN+xkRsjy1BbDqHufmXhLn3Hd2IiQETBOFoPvOrXaJEXuHHYWFhhG+iWplkRK
	 PZt56CjbP1aww1Ubli0jwi3bkEasELlwzF17KPF4sxMZmOeO+rN4Uu0hZI+rLw06ih+V/
	 Zzcno6ry4stCLNwgxqQioJ/gTpmuVhdF3825NH3JpXsEDJZXm6uRSTGaLb7ZblEEXso9Q
	 kCVDuHRvXfU4N9qmZJ+TCPxpXPGeIS4/J6X6HAx809/ismmEPPsdwmOwdoJFI5pUWRhjM
	 gYHgoniOcWr/Ioi5oa3HDEyR6PqJTJYYX/JTpfsCDu9MKpeNsFYZu5TU9C8G3BvzOTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAhqN1DS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GuzMrfp0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AAC606A330
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AAC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAhqN1DS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GuzMrfp0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797873174;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kXqCXjFeFiXw7Tl5hJXqvEuBGivLM8cFpuHj9FrNJiQ=;
	b=hAhqN1DSXC+TA0WFJE07s/mNvtm6NMcsScioD2LTa5975c3XIywRAhDq3nDkujw9g0m9Zy
	ET38WRtmGSYZ3+ej6Xu84XcRQvJgRHCGB8oFbB8LsrdSBt7vNcZd6cjMIZoP9zbiQtayeR
	RpZcG7D7esR5Ljx0uPcf5yxFOmFelsQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-Kgv4jy1APyCm00RgAP03vQ-1; Mon, 21 Dec 2026 17:12:52 +0000
X-MC-Unique: Kgv4jy1APyCm00RgAP03vQ-1
X-Mimecast-MFC-AGG-ID: Kgv4jy1APyCm00RgAP03vQ_1797873171
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so25302905e9.0
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797873171; x=1798477971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXqCXjFeFiXw7Tl5hJXqvEuBGivLM8cFpuHj9FrNJiQ=;
        b=GuzMrfp0T1FGxmLzUOy4KXtjfFNghfzZ5Z1u6kfUC40HOocq9m82PPh4plsOkIvcbP
         TcZSwUDp8Usp29ZrNImR293K3mniHXh40e7D+n/BiQpt9QNw7mkEX+A9vNn2Vv1M/q32
         DsWyEgF5Tw1NLgXOTVxdlvlsEpsdWwLOMauz5L/q8x7opvInJmXX9UC9VA/SYBJtdm6h
         H92LHIfJOfi36yHJU3y0qKPWMBo6htyMr7ACHHQ1UTaJ4LRhG/b5GH/JwFz09ZSbz6Lb
         xX5uaKCsaNLovgllqsDRd8KtFQTplbT+/SkIe6R3cvFnIMKA+zJIq2hUPO3nO6wv4rwp
         /6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873171; x=1798477971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXqCXjFeFiXw7Tl5hJXqvEuBGivLM8cFpuHj9FrNJiQ=;
        b=yXjaam5nLnH1nDRSxabrqeAXePAkRjhgrMf/KVv8jlZU9Is8BnB/XhfDF/UVwV7OuN
         4+M6XyTKcg40zCl8ryFhwrwkK/1RwJSInJG2RR+zsA4/SulhJfeulYNGrgaLh8iLdAvc
         OkDVelW6gs0qTQr5bKYCqbsKIHEUguLJ3bkIOM7iiqpCAJFco87OODituZoutx16K3Q4
         DWCNMSc0uBbkc9hFFdCCx65Nh8eJSc/p1S9g1n3aGfZYQSVt0aWxLbln3s277jsR9Yza
         a1euJJYAPnjy38Z6AGNADDtu6QNz8zkPexncLJmaGmg++F5qfjV4NGeuHTZVJS80mlzT
         9rNg==
X-Gm-Message-State: AB4q+uFHybM2g4oHkoyz3Ya7W+qfnsHUgHKJQYCTkSex8Gt90zlp+GFW
	nw4tfgc0+GMYkuvnXLkas2uPkwuqIGh2On1GcmuRKj1j90lKSOBlsv1gdLHpW36BDz2oOwpczMw
	LATuFVR9oCfFO0xoBRWjiC7u4tyaEPPa7ojwl4g1njABsOvDnAFD1xIniMevqLA==
X-Gm-Gg: AZFdTZdalBpselhG9Zhx/s1G7+CVSlwrEoYsLOZY+qczQC44sBXC1Hxggmo91I/tMhE
	8Do2ZK4NTLJ/wShvFoGcyVBkMPERDHC82Ood/qyyZvl0UJrq2isemiBGo1aYtpBAy0/op8Ph5VO
	mgeN7sTCusQRENukolIb2EAwi5FMWcq+o/HqP1uCyq4r89aruK3tJ8uM2caiN7WttgghIWBIDEM
	0CC86qZ9VXg8bKrBsRQ9iAMHOCDFOlFFje4axuwUnib00dt1oG1mPCQIL6qBa4NAFKSUmw80pNV
	m6d48IH+yNAVVNpmgHtvbS2WEi4vTSpEOLDMo96BB/3OAftN9bOe9YI0LZhh+lFcvAiCr7/2IK3
	kCTozRjjC5nu1uH7YFaSI8RyIzBqTJgfgYajGiVlIbU5O4oEIEE9cE2WfpqqnevvGn56hpUxU1z
	l5/RxjQryaCZgjNHRZOCI4zSI+3Q45Wujm+vQz92vHTcff9c+rFE/URCE80TEsoWHK9L4=
X-Received: by 2002:a05:600c:4e49:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcccd0555mr16211765e9.28.1797873171162;
        Mon, 21 Dec 2026 09:12:51 -0800 (PST)
X-Received: by 2002:a05:600c:4e49:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcccd0555mr16210945e9.28.1797873170509;
        Mon, 21 Dec 2026 09:12:50 -0800 (PST)
Received: from fstornio-thinkpadx1carbongen11.remote.csb (host-82-59-63-236.retail.telecomitalia.it. [82.59.63.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm220019f8f.14.2026.12.21.09.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:50 -0800 (PST)
From: Filippo Storniolo <fstornio@redhat.com>
Date: Mon, 21 Dec 2026 18:08:40 +0100
Subject: [PATCH can-next v5 3/3] can: add can diag interface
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
Message-Id: <20261221-feat-can-diag-v5-3-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
In-Reply-To: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
To: Oliver Hartkopp <socketcan@hartkopp.net>, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Robin van der Gracht <robin@protonic.nl>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de, 
 Urs Thuermann <urs.thuermann@volkswagen.de>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
Cc: linux-can@vger.kernel.org, Davide Caratti <dcaratti@redhat.com>, 
 Filippo Storniolo <fstornio@redhat.com>
X-Mailer: b4 0.14.3

Add the can_diag interface for querying sockets from userspace.
ss(8) tool can use this interface to list open sockets.

The userspace ABI is defined in <linux/can/diag.h> and includes
netlink request and response structs.  The request queries open
can sockets and the response contains socket information fields
including the interface index for bound sockets, inode number,
transport protocol etc.

Support can be added later by extending can_diag_dump().

Suggested-by: Davide Caratti <dcaratti@redhat.com>
Signed-off-by: Filippo Storniolo <fstornio@redhat.com>
---
 MAINTAINERS                   |   1 +
 include/uapi/linux/can/diag.h |  50 ++++++++++
 net/can/Kconfig               |   9 ++
 net/can/Makefile              |   3 +
 net/can/diag.c                | 206 ++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 269 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..589c7cff1357 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6028,6 +6028,7 @@ F:	include/net/can.h
 F:	include/net/netns/can.h
 F:	include/uapi/linux/can.h
 F:	include/uapi/linux/can/bcm.h
+F:	include/uapi/linux/can/diag.h
 F:	include/uapi/linux/can/gw.h
 F:	include/uapi/linux/can/isotp.h
 F:	include/uapi/linux/can/raw.h
diff --git a/include/uapi/linux/can/diag.h b/include/uapi/linux/can/diag.h
new file mode 100644
index 000000000000..fc906d30f456
--- /dev/null
+++ b/include/uapi/linux/can/diag.h
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+
+#ifndef _UAPI_CAN_DIAG_H_
+#define _UAPI_CAN_DIAG_H_
+
+#include <linux/types.h>
+#include <linux/const.h>
+
+/* Request */
+struct can_diag_req {
+	__u8	sdiag_family;	/* must be AF_CAN */
+	__u8	sdiag_protocol; /* for future filtering of transport protocols */
+	__u16	pad16;
+	__u32	cdiag_states;
+	__u32	cdiag_show;
+	__u32	cdiag_cookie[2];
+};
+
+#define CDIAG_SHOW_UID		_BITUL(0) /* show socket's UID */
+
+enum {
+	CAN_DIAG_UNSPEC,
+	CAN_DIAG_UID,
+	CAN_DIAG_ISOTP_TX_ID,
+	CAN_DIAG_ISOTP_RX_ID,
+	CAN_DIAG_J1939_NAME,
+	CAN_DIAG_J1939_PGN,
+	CAN_DIAG_J1939_ADDR,
+	CAN_DIAG_PAD,
+
+	__CAN_DIAG_MAX,
+};
+
+#define CAN_DIAG_MAX (__CAN_DIAG_MAX - 1)
+
+/* Response */
+struct can_diag_msg {
+	__u8	cdiag_family;	/* AF_CAN */
+	__u8	cdiag_state;
+	__u8	cdiag_protocol;
+	__u8	pad8;
+	__u16	cdiag_type;
+	__u16	pad16;
+	__u32	cdiag_cookie[2];
+	__s32	cdiag_ifindex;
+	__u32	pad32;
+	__u64	cdiag_ino;
+};
+
+#endif /* _UAPI_CAN_DIAG_H_ */
diff --git a/net/can/Kconfig b/net/can/Kconfig
index abbb4be7ad21..e8ed1dceef32 100644
--- a/net/can/Kconfig
+++ b/net/can/Kconfig
@@ -70,4 +70,13 @@ config CAN_ISOTP
 	  as needed e.g. for vehicle diagnosis (UDS, ISO 14229) or IP-over-CAN
 	  traffic.
 
+config CAN_DIAG
+	tristate "CAN socket monitoring interface"
+	default n
+	help
+	  Support for CAN socket monitoring interface used by the ss tool.
+	  If unsure, say N.
+
+	  Enable this module so userspace applications can query open sockets.
+
 endif
diff --git a/net/can/Makefile b/net/can/Makefile
index 7116c8c7f331..7c375220c57f 100644
--- a/net/can/Makefile
+++ b/net/can/Makefile
@@ -22,3 +22,6 @@ obj-$(CONFIG_CAN_J1939)	+= j1939/
 
 obj-$(CONFIG_CAN_ISOTP)	+= can-isotp.o
 can-isotp-y		:= isotp.o
+
+obj-$(CONFIG_CAN_DIAG) += can-diag.o
+can-diag-y		:= diag.o
diff --git a/net/can/diag.c b/net/can/diag.c
new file mode 100644
index 000000000000..9cdbd7863efe
--- /dev/null
+++ b/net/can/diag.c
@@ -0,0 +1,206 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ *
+ * Copyright (C) 2026 Red Hat
+ * Author: Filippo Storniolo <fstornio@redhat.com>
+ */
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/net.h>
+#include <net/netlink.h>
+#include <linux/sock_diag.h>
+#include <linux/can.h>
+#include <linux/can/j1939.h>
+#include <linux/can/diag.h>
+#include <net/net_namespace.h>
+#include <net/sock.h>
+#include <linux/netdevice.h>
+#include <linux/user_namespace.h>
+#include <linux/can/core.h>
+
+#define CDIAG_SHOW_MASK	(CDIAG_SHOW_UID)
+
+static int sk_diag_dump_uid(struct sock *sk, struct sk_buff *skb,
+			    struct user_namespace *user_ns)
+{
+	uid_t uid = from_kuid_munged(user_ns, sk_uid(sk));
+
+	return nla_put(skb, CAN_DIAG_UID, sizeof(uid_t), &uid);
+}
+
+static int sk_diag_fill(struct sock *sk, struct sk_buff *skb,
+			struct can_diag_req *req, /* will be used for filtering */
+			struct user_namespace *user_ns,
+			u32 portid, u32 seq, u32 flags, u64 sk_ino)
+{
+	struct sockaddr_can can_addr;
+	struct can_diag_msg *rep;
+	struct nlmsghdr *nlh;
+	int err;
+
+	nlh = nlmsg_put(skb, portid, seq, SOCK_DIAG_BY_FAMILY, sizeof(*rep), flags);
+	if (!nlh)
+		return -EMSGSIZE;
+
+	rep = nlmsg_data(nlh);
+	memset(rep, 0, sizeof(struct can_diag_msg));
+
+	rep->cdiag_family = AF_CAN;
+	rep->cdiag_type = sk->sk_type;
+	rep->cdiag_ino = sk_ino;
+	rep->cdiag_protocol = sk->sk_protocol;
+	rep->cdiag_state = READ_ONCE(sk->sk_state);
+	sock_diag_save_cookie(sk, rep->cdiag_cookie);
+
+	if (req->cdiag_show & CDIAG_SHOW_UID) {
+		err = sk_diag_dump_uid(sk, skb, user_ns);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+	}
+
+	memset(&can_addr, 0, sizeof(can_addr));
+
+	err = kernel_getsockname(sk->sk_socket, (struct sockaddr *)&can_addr);
+	if (err < 0) {
+		/* Some protocols (e.g. CAN_BCM) do not implement kernel_getsockname().
+		 * No error returned because the netlink message is still valid.
+		 */
+		if (err == -EOPNOTSUPP)
+			goto exit_no_err;
+
+		goto cancel_nlmsg_err;
+	}
+
+	rep->cdiag_ifindex = can_addr.can_ifindex;
+
+	switch (sk->sk_protocol) {
+	case CAN_ISOTP:
+	{
+		canid_t tx_id;
+		canid_t rx_id;
+
+		tx_id = can_addr.can_addr.tp.tx_id;
+		rx_id = can_addr.can_addr.tp.rx_id;
+
+		err = nla_put(skb, CAN_DIAG_ISOTP_TX_ID, sizeof(canid_t), &tx_id);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+
+		err = nla_put(skb, CAN_DIAG_ISOTP_RX_ID, sizeof(canid_t), &rx_id);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+	}
+		break;
+	case CAN_J1939:
+	{
+		name_t j1939_name;
+		pgn_t j1939_pgn;
+		__u8 j1939_addr;
+
+		j1939_name = can_addr.can_addr.j1939.name;
+		j1939_pgn = can_addr.can_addr.j1939.pgn;
+		j1939_addr = can_addr.can_addr.j1939.addr;
+
+		err = nla_put_u64_64bit(skb, CAN_DIAG_J1939_NAME, j1939_name,
+					CAN_DIAG_PAD);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+
+		err = nla_put(skb, CAN_DIAG_J1939_PGN, sizeof(j1939_pgn), &j1939_pgn);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+
+		err = nla_put(skb, CAN_DIAG_J1939_ADDR, sizeof(j1939_addr), &j1939_addr);
+		if (err < 0)
+			goto cancel_nlmsg_err;
+	}
+		break;
+	default:
+		break;
+	}
+
+exit_no_err:
+	nlmsg_end(skb, nlh);
+	return 0;
+
+cancel_nlmsg_err:
+	nlmsg_cancel(skb, nlh);
+	return err;
+}
+
+static int can_diag_dump(struct sk_buff *skb, struct netlink_callback *cb)
+{
+	int num = 0, s_num = cb->args[0];
+	struct can_diag_req *req;
+	struct net *net;
+	struct sock *sk;
+
+	net = sock_net(skb->sk);
+	req = nlmsg_data(cb->nlh);
+
+	lock_can_diag_mutex(net);
+	sk_for_each(sk, &net->can.sklist) {
+		if (num < s_num)
+			goto next;
+
+		if (sk_diag_fill(sk, skb, req,
+				 sk_user_ns(NETLINK_CB(cb->skb).sk),
+				 NETLINK_CB(cb->skb).portid,
+				 cb->nlh->nlmsg_seq, NLM_F_MULTI,
+				 sock_i_ino(sk)) < 0)
+			goto done;
+next:
+		num++;
+	}
+done:
+	unlock_can_diag_mutex(net);
+	cb->args[0] = num;
+
+	return skb->len;
+}
+
+static int can_diag_handler_dump(struct sk_buff *skb, struct nlmsghdr *h)
+{
+	int hdrlen = sizeof(struct can_diag_req);
+	struct net *net = sock_net(skb->sk);
+	struct netlink_dump_control c = {
+		.dump = can_diag_dump
+	};
+	struct can_diag_req *req;
+
+	if (nlmsg_len(h) < hdrlen)
+		return -EINVAL;
+
+	req = nlmsg_data(h);
+	if (req->sdiag_protocol ||
+	    req->cdiag_states ||
+	    (req->cdiag_show & ~CDIAG_SHOW_MASK) ||
+	    !(h->nlmsg_flags & NLM_F_DUMP))
+		return -EOPNOTSUPP;
+
+	return netlink_dump_start(net->diag_nlsk, skb, h, &c);
+}
+
+static const struct sock_diag_handler can_diag_handler = {
+	.owner = THIS_MODULE,
+	.family = AF_CAN,
+	.dump = can_diag_handler_dump,
+};
+
+static int __init can_diag_init(void)
+{
+	pr_info("can: diagnostic module\n");
+	return sock_diag_register(&can_diag_handler);
+}
+
+static void __exit can_diag_exit(void)
+{
+	sock_diag_unregister(&can_diag_handler);
+}
+
+module_init(can_diag_init);
+module_exit(can_diag_exit);
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("CAN socket monitoring via SOCK_DIAG");
+MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_NETLINK, NETLINK_SOCK_DIAG, AF_CAN);

-- 
2.56.1

