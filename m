Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320964;
	b=0+Fc/Xk2irr9yJ6A5TwoixMlYT/7SHCjludIDkeaqXO0VaiPhGSHEDbbq94ITxgzUQsu
	 MQist830jyltAdfu9fHdzQn8J67P743P6EdnsErVEIhvDlnhx363lXQdSKrtYqR4r/tZo
	 eqkjjinyCqtHvdrgI4KvQqMSTwEYeF2AtXiGy2z5rEv+24CeCtGnJsAgW44VmjoJl40/a
	 S4JVGiVKx6AXTfvsdfCElyEM8j2Z4+O/plRdHtlXaZWkGD6+ITFV5S+moIgXeTArOB2S/
	 QwJgPfluRQ/8K2/y4dNvXu4UbhxHbwHadlVokmX3xO82qpJ+PcYioWxEL7G3ouvlTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=pmLCUOXvS/r1H7QQgQZOZ0PrOSxWYPCIH7B9MedLB/E=;
	b=UMyldWAyUcUQsVCj+8l16vDxdtb+OXTgFhm3lHQpZtCrF5ow8JrO7eUV87/ZoKE8oWs6
	 BkPxmGZpbgzbs3BPeUt6IfyTA7E7AYyc/7RERzNucjERGPpfo0xepXQizoCNbY6dv7nKe
	 d3Qb4qHxBrMmvM/Lnpnx3i0I/70h312Vxe85KFpMgmPltjDILdlNR0DEEE2ATMODJrsj6
	 86qj5MfZOs6UfEeAiMM2eUNhAo05KYY2l1KwKgB0KMfSdj2F+kDh5SZC0f60OPIUyX6gf
	 rb7HF8CZCwCVn+OoDRi59qALreB9vZfKQsiCAOpRAU2T6vVVclYLoFOkO4UxS2uj3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=nAa5CJ5U;
	arc=none smtp.remote-ip=46.232.182.223
Received: from out14.tophost.ch (out14.tophost.ch [46.232.182.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C005B606A31A;
	Sat, 26 Dec 2026 21:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C005B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=nAa5CJ5U
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQY-00CbGv-KT; Sat, 26 Dec 2026 22:35:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=pmLCUOXvS/r1H7QQgQZOZ0PrOSxWYPCIH7B9MedLB/E=; b=nAa5CJ5UWroj
	jokNzgyoDnLZe5FMgAeVsb/zg+19gEsvEQ3SoUNz8nuD6ApgGu2C5A5QEsjJmWwbc7wH6XeXO4kfo
	5WQk8lRr+VWc08WMGeg82UDAQ6wBEPI6ClYbZU80CIr5Oj2DGSLaDMWMrtTd3wYdLq4aIDrdgf+fH
	ia4zbMXrJT83GAO9Y6V+4Z7WSAzgz1nfWqzE2gw20oCMWM9ck62prVPjatlSJcmlSgrlz/dU15rgI
	dn3exLXa8rzxPnx7UMlESd3ykL/xl0pNyS45quL9zNo057GY3PUq9SA0N2U6OFc+dxCG5sVGRJtsj
	9gt9VLyaIEmfKN9LSlJQGQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:46840 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQZ-00000009bXW-0pOH;
	Sat, 26 Dec 2026 22:35:45 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH can v4 3/3] can: gw: document CGW_FLAGS_CAN_IIF_TX_OK
Date: Sat, 26 Dec 2026 22:35:26 +0100
Message-ID: <20261226213526.238269-4-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00229628813762)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuV7QLyEt45mRcjBPWyMoR3/YI098orZCJww
 sVyTWWvnRSu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMXj9NFstqHSAfz3T2G8y9WIBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPLnxrvPUkgNaZLoRcUUNTPJ2+43UPhLGxdAKd464DpGffl34gnRzxxb
 VS051MT1UQy/9HEbj+cOrUcvX+HSofXSb0GmX1T8DCt5ILGmJK5KIu/s+CDIxrylwfCYUsu6qQ+2
 hVebeELFtoafeYOCK1D/Xm8Yo5ypGxms8UaNVJ160hT4RrcEJ78Or/OpjI/0raYw09hGF65vJrEe
 72cYi7ay2V1zxrL+SzjLB3TMlTslTE9We6AoBNBClM4AvOMnhxzGQdeBNIkLb6r47afaw/CH+sjU
 Kbr6fz8W7NLjcOM6d81ut2Ge9V+ZtTMBKLU8EVJ7GoRPh8Cl+/2u45mzdYTZ23wuiSl6aMoQLe6C
 J3eN6jGqyCHwWoFdnJdRPVjv7gy3wL2Y4F0412ezGCyTUPan7qeDdWksmHdCv1yP7tNbiA5N+YFO
 C8nz2YH9n85VkTvlgTl6fJxyntEfhZCKje4Z7/UhFbNz0iUfdrj8VYz9LXcZGhY0b1gdoSDQVfgn
 2crTcTEzi/lPNfORI70eWd/yP3oZV8GsOS6rS7M7c9OI3+idX4Ts4xdG+C13IyWeZaLalTryGWFa
 dWqkMjPt7vk42nPqK4VO45D8uP6E8XporwzREF6M0zqzAwrxji02GpIQ+U8m5ua99U1AahDFKT5N
 kmsHValO+kiLLsVqn5v+ac8QYRq2n2u/DR6gjQepQNhKydt4txuZ7HY7SSWldjeBvho9MLwpf/PK
 w2/V2xHH0iGFMs+AseKuV+w0d4Q+EwJL8CCsaP9VR37jXgLS9UlVHHASJNUmoOHSoqgqxfHmWXK6
 lvryG3CEd0C89ccipeHMaa9saLQwGrhY80MwKh4l7Coksm7UK1kHiNOgoWN7TL4aPTC8KX/zysNv
 1dsRx9IU1/N1BYyP6CTSvFuB/ivbGlK+QStG/T4eta6JZGr387EdN2bil7o2vvtQWkJjh/SIKhfp
 /x22T8C5srUFm0mpOZjtRv9x0vgNRwblAWzmMg==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

can-gw does not route a CAN frame back to its incoming interface unless
the job has CGW_FLAGS_CAN_IIF_TX_OK. The flag is not documented, and the
incoming interface is only valid within one network namespace: a frame
that enters another namespace over a vxcan pair starts there with a new
incoming interface and hop counter, so routing loops across namespaces
are not detected.

Describe the flag in the uapi header, and name in the comment in
vxcan_xmit() every field that is changed in the copied skb extension.

Claude Code (Claude Fable 5.2 and Claude Opus 5.6) was used to write this
patch.

Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    v3 => v4, as Oliver asked:
     - Reduced to the flag and the comment in vxcan_xmit(): the sentence on
       CGW_LIM_HOPS and the change in include/net/can.h are dropped.
     - New subject, shorter description and AI note.
    
    New in v3.
    
    v3: https://lore.kernel.org/linux-can/20261225212533.1586186-4-benjamin.aregger@kognetwork.ch/

 drivers/net/can/vxcan.c     | 4 ++--
 include/uapi/linux/can/gw.h | 8 ++++++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
index 8475e2830..d241aafe3 100644
--- a/drivers/net/can/vxcan.c
+++ b/drivers/net/can/vxcan.c
@@ -68,8 +68,8 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
 
 	/* the cloned skb points to the skb extension of the already cloned
 	 * oskb with an increased refcount. skb_ext_add() creates a copy to
-	 * separate the skb extension data which is needed to start with a
-	 * fresh can_gw_hops counter in the other namespace.
+	 * separate the skb extension data, as can_skb_uid and, in another
+	 * network namespace, can_gw_hops and can_iif are changed below.
 	 */
 	csx = skb_ext_add(skb, SKB_EXT_CAN);
 	if (!csx) {
diff --git a/include/uapi/linux/can/gw.h b/include/uapi/linux/can/gw.h
index e4f095755..bfbbea179 100644
--- a/include/uapi/linux/can/gw.h
+++ b/include/uapi/linux/can/gw.h
@@ -177,6 +177,14 @@ enum {
  * load time of the can-gw module). This value is used to reduce the number of
  * possible hops for this gateway rule to a value smaller then max_hops.
  *
+ * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
+ * Allow sending a CAN frame back to its incoming interface, the first one
+ * it appeared on since it last entered this network namespace. Without this
+ * flag the rule skips such frames without counting them, and a rule with the
+ * same source and destination interface is rejected. A frame that enters
+ * another namespace via vxcan starts there with a new incoming interface and
+ * hop counter. Routing loops across namespaces are therefore not detected.
+ *
  * CGW_MOD_UID (length 4 bytes):
  * Optional non-zero user defined routing job identifier to alter existing
  * modification settings at runtime.
-- 
2.53.0

