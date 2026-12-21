Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873173;
	b=uoIsV7HJCIcKi89LHmqxMJnXRz02nOg6uC/lZ59H9ffyiEKrYsVzba9uMbdTfBwk3OZG
	 sih8UO6qjyulC8Yp4KQ2n8Z6sLN6IEuZlC1XscU8dT7LRxyk9DSCcpm6bB6rQJsMgNbDX
	 v4UD6wCiOOLwntqL2gXEiIRrdBE4ytufbaHT2U9YaGn7ujO5vpc3ZQlfDKZ1HAHbEsILT
	 59yavaUaxjJByNO1BSodFSNm1bxdsRn3UORbxrlvcFEADTxBmoVt/iHzKldZ3lQni1aRU
	 q1FJXCW1GeDAmSJw698Es4WBg0hRbeIqyHJ+OWH8bsEHYzUPs7BlttwoCVhTteukqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873173;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=35Qnvr1HM64vGW+R8i/K075JHicdJwOxjEVoOgE2jXI=;
	b=bezMf0KhlrCQ7nC2jy46ldkQDUzOgiG6L1WIsgRVIcgK/ZbwxAGiqHkXBAnworRphR+X
	 TmVyqf+64DIrJwuReRnC1ZapKayEhWFy3HBH87jd5acP1HYxNyz1hgqBD/zd5ITlU17dK
	 jGbup/97DUk59/NmohS5CTwHUVFz/8o1AIpJQQ86A4PcfEHboXPabz2nsX9k2ZmAU+V1F
	 H3sfeVa1FfsT4gBRxYkKRvXct8mMTP5djSXLZK/4jgVbu/K21fEF2z6DFz1bUjWT2NuQK
	 OPCkBTtOSGuJel2k7obJgyb94vOFw+fRK+ejrjaAhwWT3oRQzYQs4G8AT8FXil0hosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OEUWCTPr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cQsj7Y+e;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7F606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OEUWCTPr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cQsj7Y+e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797873171;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=35Qnvr1HM64vGW+R8i/K075JHicdJwOxjEVoOgE2jXI=;
	b=OEUWCTPryp5z5HLHcC8g8++CBblB/UFVe+K9MIajn9RUmQcsIS7fTRJ9nLXxaZgJ1vV8SF
	EXq1+1AbIJLAbUFbRX6KpsgVTxrEwmemIoDiqUZJZ1vEsx8zYXkiozYTz7JUoSOfm6vu3O
	1saN+ZaCC8jZ9w8mlwVratae4I5u3Y4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-507-A5Kn6KXwMg2ypc0RfCs1yw-1; Mon, 21 Dec 2026 17:12:48 +0000
X-MC-Unique: A5Kn6KXwMg2ypc0RfCs1yw-1
X-Mimecast-MFC-AGG-ID: A5Kn6KXwMg2ypc0RfCs1yw_1797873168
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ec1c92a67dso3140164f8f.0
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797873168; x=1798477968; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35Qnvr1HM64vGW+R8i/K075JHicdJwOxjEVoOgE2jXI=;
        b=cQsj7Y+ey1m67cva5D8wFBkE3pds0JlI5JhkSCilk7XimfgPrND6QxT0pb72zrm0Oo
         v8sSUr+ritSGV9gjIUJUc84wa8dfFYfvp3B+sVFaFgHSmZutOGdATdQdUJiK1eDvgb3Z
         QEHPuF50Iyv6wb9GnDEHkXRC66HFq0j1MTTLykoki8NStLWMRQWT/LL0HWWbStuRRP54
         JAW1sMYi+lj1UJvVt4y6lMX/K8gNoI4cHBOdp4UKF7LxE2safNgPBmd2oT9IQcycbKPh
         5lzl8jFfS3iy+NESg0xVij9AiFoKXZ9Ls55UQlUF6+g/L4Q7wW2cP5oXaf2yfK0M63lt
         2dvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873168; x=1798477968;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Qnvr1HM64vGW+R8i/K075JHicdJwOxjEVoOgE2jXI=;
        b=2M9VcMc3pD/VsIryNL7OGWFM4gDViOyZTrD+pbCOZmIKStJvIkz4j9FjKLH/WAQYbp
         5tqYgEH/NwhOcSGsT7HZ3BsoVR4ccS5oMFtN+0/MVEHa7rI4xyx6iQmDaXAPrJEgXk+/
         oNe8L6bsNuIKWCiS9j10ruV/v/PZle5cM6/QXwWk8tZcwXrdRNeP2wkDxDmL4FbTZaJj
         7rKEyzEjT2I1y1AnGSu3UFSRDEdNADETA42AvVcPUQk0t4iW58bK3EU9ecNDhi7g9OZ7
         LAyA/cJReGYo+ciAd1GhAZAGU3Ny8P7WD6Gpw9LRO0ekzbI6ekljiyawXhhBKv97ak6Z
         3PFw==
X-Gm-Message-State: AB4q+uHWR69bpJ+Bj7sI0H3ivKdnP4Kv2sxFTo/BOiV3L0gQKAVvuz8W
	wyFB8E8GAH2QxBf+Q7pzLFgzbwmQKslPFAe8lAJQ2AW3FvLT9x9AmYTzpu42/OxAOU/T6x57aVw
	wm2KxFUo8+xf13urAyLV1OqjghS695TaNPDZ3FJLz+kosWrBvjF8JbMaQZyy6WQ==
X-Gm-Gg: AZFdTZed+ExrZQz68CbEDYdxVAorBcWMbZaMc0irhm5J9NeSJxSXCc4RSFgTC9h6RjP
	EMwAGyUVR2JyocfYU1mBgxR5GB08mDC3zXen4SEZbHT1b9ODtBXlsxffG0RF4q+jqfySS3LdA1z
	FFlJLBeXA+gXVmoy4UKlnVczKtqGEcWKsJYLYtzNjykV7G3MWs8KKJ1smvqOpF0Mpk/G+AwfhBt
	Pful1nyXLKFaW83YVqMsepVQ8AytsCKyfMXQeN7gBpxSumZIEDKB0r+ZSGig+pDI7w/KcWdJT7A
	hmd227gg96c6xByeFGT/ZuS+TJsi+OW8DDl3QR2z5PUQyFRc8K4bQI5486klGeDz+N13d7zhght
	q1k/FcDH4yuectMVgugQWaCX1KjGhFFn8ZzsIRj9yJjwVltwf3p7vou5NqBFa3rvd7GDJHgZKKY
	t3EnWqkks/Ah3e8SePCi0SVjSKMJaXZMyoBT/OiPFapHszjG7ZSDOJ5usE6Dom5HTz+VA=
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr5466416f8f.16.1797873167724;
        Mon, 21 Dec 2026 09:12:47 -0800 (PST)
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr5466368f8f.16.1797873167364;
        Mon, 21 Dec 2026 09:12:47 -0800 (PST)
Received: from fstornio-thinkpadx1carbongen11.remote.csb (host-82-59-63-236.retail.telecomitalia.it. [82.59.63.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm220019f8f.14.2026.12.21.09.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:46 -0800 (PST)
From: Filippo Storniolo <fstornio@redhat.com>
Date: Mon, 21 Dec 2026 18:08:38 +0100
Subject: [PATCH can-next v5 1/3] can: ensure sk_protocol is always set on
 socket creation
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
Message-Id: <20261221-feat-can-diag-v5-1-b5d268f42cfd@redhat.com>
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

From: Davide Caratti <dcaratti@redhat.com>

Currently, only j1939 assigns a value to 'sk_protocol'. As a prerequisite
for the implementation of CAN sockets diagnostics, AF_CAN sockets need an
easy way to determine which protocol is on top of an existing socket.

POC test using can-tests:

 | # perf probe -m can_j1939 --add "j1939_sk_recvmsg sock->sk->sk_protocol"
 | # perf record -e probe:j1939_sk_recvmsg -aR -- ./j1939/tst-j1939-ac
 | [...]
 | # perf script
 | tst-j1939-ac  5807 [002] 322767.312599: probe:j1939_sk_recvmsg: (ffffffffc0b29a14) sk_protocol=0x7
 |  ^^^ 0x7, that's CAN_J1939

 | # perf probe -m can_raw --add "raw_recvmsg sock->sk->sk_protocol"
 | # perf record -e probe:raw_recvmsg -aR ./netlayer/tst-rcv-own-msgs vcan0
 | # perf script
 | [...]
 | tst-rcv-own-msg  5816 [001] 323173.651122: probe:raw_recvmsg: (ffffffffc0b20154) sk_protocol=0x1
 |  ^^^ 0x1, that's CAN_RAW. It was 0x0 on unpatched kernel

Storing the "protocol" value in can_create() fixes the problem. This also
fixes AF_CAN support for the following system call:

 | getsockopt(..., SOL_SOCKET, SO_PROTOCOL, &proto, sizeof(proto))

that was assigning 0 to 'proto' since the earliest kernel versions.

Fixes: 0d66548a10cb ("[CAN]: Add PF_CAN core module")
Signed-off-by: Davide Caratti <dcaratti@redhat.com>
Signed-off-by: Filippo Storniolo <fstornio@redhat.com>
---
 net/can/af_can.c       | 1 +
 net/can/j1939/socket.c | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/af_can.c b/net/can/af_can.c
index 6f958c2bb49d..5fec3200e561 100644
--- a/net/can/af_can.c
+++ b/net/can/af_can.c
@@ -162,6 +162,7 @@ static int can_create(struct net *net, struct socket *sock, int protocol,
 	}
 
 	sock_init_data(sock, sk);
+	sk->sk_protocol = protocol;
 	sk->sk_destruct = can_sock_destruct;
 
 	if (sk->sk_prot->init)
diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index 17e3d512b8b7..754e54e75693 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -421,7 +421,6 @@ static int j1939_sk_init(struct sock *sk)
 	/* j1939_sk_sock_destruct() depends on SOCK_RCU_FREE flag */
 	sock_set_flag(sk, SOCK_RCU_FREE);
 	sk->sk_destruct = j1939_sk_sock_destruct;
-	sk->sk_protocol = CAN_J1939;
 
 	return 0;
 }

-- 
2.56.1

