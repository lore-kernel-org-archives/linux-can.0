Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233964;
	b=NnZo6qrqp6tnefAQwVP65WP6dJyg9mxzizreOlVeVOsR7mDZNmoYfshtzEZqLsjjSBmL
	 DXt8BhsqTn1cDn2KPgihVLm3d//DxPtY80V/beh4rXkiKTV19A0Pojhn+VyxKhUE17IHk
	 Jb5T5fC3FLKvMC0ek7ZT4FrfZBYHt7PmHMheJrafJFITdxYsmoiZ2LD+RVdvcPGMNwXO6
	 ZrmfEQOZkVxRfvFJY67FW7yKfDxITg8ZXFC2kI8wWb5GLks1m0A+FN8UX3WdQS2EqT2/n
	 XHhclw2otRl1iN6IwrFYWyn5qPdbaOARfb4eAtsDU2erqEx8TIvsMaKQ91JXDQUwVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=ZYGR7sle9i54W2KQzWKh3pOXFJWVDI5Z2c3zGPvN7Ws=;
	b=CgnnTBsMr4RqR63htsO8Wa39Nd0Oln/WHNQj06excsINATAlZUGV7yOTpEgzPwBRX3Zg
	 e55Ze9Vp9t7e5Jkx9eIMMEOauLeWr5NMvjuFEfclws3fkbcbtjoLeQUMSzslBQMklG4op
	 rt+2U7VqPZTtlQRrWQ0fKxXKMIgFLqfR0ZlPwutuDvALPJHR+SpXB9a9ygxgA3N4uaOjo
	 8Zmt5VxtYg+jjHHwoA1i7sFVXwtrRv4ovD3t5f8Ietce4jsWzPKw7hz6I/XgrxYdbFZ0f
	 22h5PhR5G4FUC6Sk5pbISHco7/PQK1YLgh4b+yKI+p/OeTv3VrKBEpG5+iEbger35rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=dHDn2+Dp;
	arc=none smtp.remote-ip=46.232.182.219
Received: from out10.tophost.ch (out10.tophost.ch [46.232.182.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E62606A692;
	Fri, 25 Dec 2026 21:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E62606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=dHDn2+Dp
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCnM-006RZ4-J8; Fri, 25 Dec 2026 22:25:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ZYGR7sle9i54W2KQzWKh3pOXFJWVDI5Z2c3zGPvN7Ws=; b=dHDn2+DpQ+Zk
	sAGqx8jdnMYA4jDDccvus8z5vTBKSzzlqOPiXBqhKy1JEnYK5LH1FqmDLEg6JIpUwl7hdmfFmENE+
	K2gsf6fQaRKvDDJrJW1Ubgqdo4wk+HOqyCat+q2ba8N0tRNDWgvTi7epAkSvmmBvsmd01M7cnHc7v
	QzVUo2KYUDR23/dSwZSFnHqC3Y38F2OJswcFLRRMTC2zwCRz5u5ZGeCFNPOWpRwicb+p4BM3niN7/
	MPBthGQFnofOP2Nsy+w55WvWhL5aGBxOoN29fLwMsAq0/rYwW9Z9Xtjq8JVKTA5FnZSytbS+GGp1N
	izM2mu6nxK/uN8tFCiwcfw==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:44374 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCnQ-00000002Rpu-2ET2;
	Fri, 25 Dec 2026 22:25:51 +0100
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
Subject: [PATCH can v3 3/3] can: gw: document CGW_FLAGS_CAN_IIF_TX_OK and the scope of can_iif
Date: Fri, 25 Dec 2026 22:25:32 +0100
Message-ID: <20261225212533.1586186-4-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00191408323967)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVn8cK3caaipXw24Rs0osQY3Hx4EYG5dwje
 a9Otp291XCu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMU2/EiozZ2BYLwSXQzLhH37BMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKBgVwOH
 o1Q5P5UfOQIL6Ibpx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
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
 dWqkMjPt7vk4Cy6fxH6au0QR8M8cA5riwSxFkWFMGVKJ7uEhPgQhPXEQ+U8m5ua99U1AahDFKT5N
 kmsHValO+kiLLsVqn5v+ac8QYRq2n2u/DR6gjQepQNhKydt4txuZ7HY7SSWldjeBvho9MLwpf/PK
 w2/V2xHH0iGFMs+AseKuV+w0d4Q+EwL6NdvhVnSXdCt+BZTUmbQJHHASJNUmoOHSoqgqxfHmWXK6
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

Describe the flag in the uapi header, and say in the kernel-doc of
can_iif which interface the field holds. Also say there that a private
hop limit (CGW_LIM_HOPS) only takes effect in the first rule that routes
a frame, and name in vxcan_xmit() every field that is changed in the
copied skb extension.

Claude Code (Claude Fable 5.2 and Claude Opus 5.6) was used to write this
patch. The comment in gw.h builds on a draft made with another AI
assistant.

Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    New in v3. The netdev-bot reviews of v1 and v2 asked for the kernel-doc
    of can_iif, for the first-hop rule of CGW_LIM_HOPS and for the comment
    in vxcan_xmit(). The wording "in the current network namespace" alone
    would be wrong for can_iif: a frame that comes back over a second pair
    first appeared in that namespace on another interface.

 drivers/net/can/vxcan.c     |  4 ++--
 include/net/can.h           |  3 ++-
 include/uapi/linux/can/gw.h | 10 ++++++++++
 3 files changed, 14 insertions(+), 3 deletions(-)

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
diff --git a/include/net/can.h b/include/net/can.h
index 2b8af2598..98c6fce81 100644
--- a/include/net/can.h
+++ b/include/net/can.h
@@ -13,7 +13,8 @@
 
 /**
  * struct can_skb_ext - skb extensions for CAN specific content
- * @can_iif: ifindex of the first interface the CAN frame appeared on
+ * @can_iif: ifindex of the first interface the CAN frame appeared on since it
+ *           last entered the current network namespace
  * @can_framelen: cached echo CAN frame length for bql
  * @can_gw_hops: can-gw CAN frame time-to-live counter
  * @can_ext_flags: CAN skb extensions flags
diff --git a/include/uapi/linux/can/gw.h b/include/uapi/linux/can/gw.h
index e4f095755..8843d5601 100644
--- a/include/uapi/linux/can/gw.h
+++ b/include/uapi/linux/can/gw.h
@@ -176,6 +176,16 @@ enum {
  * frame can be processed as much as 'max_hops' times (which is given at module
  * load time of the can-gw module). This value is used to reduce the number of
  * possible hops for this gateway rule to a value smaller then max_hops.
+ * The limit only takes effect when this rule is the first one to route the
+ * frame.
+ *
+ * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
+ * Allow sending a CAN frame back to its incoming interface, the first one
+ * it appeared on since it last entered this network namespace. Without this
+ * flag the rule skips such frames without counting them, and a rule with the
+ * same source and destination interface is rejected. A frame that enters
+ * another namespace via vxcan starts there with a new incoming interface and
+ * hop counter. Routing loops across namespaces are therefore not detected.
  *
  * CGW_MOD_UID (length 4 bytes):
  * Optional non-zero user defined routing job identifier to alter existing
-- 
2.53.0

