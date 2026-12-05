Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476810;
	b=4lHxVXLs9wgAqrcYtMBL59hTwzFKab5Ej3cjsxE+NahE3PdGEZcehfIjUEFBtswAzSQq
	 yes+JKrn6Ur3WFsJdVrAf9VBvlxWHtDs4sW9T+cplbKN7Wnew0NlGY8+qEcASmwgWUHin
	 Ak2V9rTjlGh2x6LnaWv6xhAkEY2HLWQR12aX6RL5eZG8AQeBmn732jJi7cbDufnZXVvKG
	 UnckeyYL176grlRYZaREExrGHY8QlXevcS3FXAAMnh7eE2ajPT+uT4G1hcm/urqt529/k
	 JGOKLATtrdkLZEO4uci+YRhioD+I1FuWg44/NIyuHhYgYEc22grdtBEny14m0GCbQ8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476810;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9ocZxd2jHPchSkVxJYdmvyfIStzxsg1dpdS33DJJ5j8=;
	b=tSbqKxFLH0q+Tegi7Ra2fwbAnoU035yKghFa4jOGh8b/Sx2sNePOuAXosOsxxrgbPWbO
	 thZu0x8DVsKeDdFvdfe52K7KRcsWpaU3NPiOhoI3Q28FFxyjsaCjdZlPuWgwNG1jeFaey
	 jUfJWMzsaoWw7SSKSlGhRLMqL4x4x8sVZR04r/dIRZodlWtKDydLHOYhkHhaDDppJr/Zs
	 So47E69HpFM3+BRiZFrYmxjJqOafezV33KEvLASNBp58EpjkRdG+iEpge05q4HoLOflo3
	 TIsqMxCRiYeQ7kFxyQngNRrbHMgPfFhgZXMudxba+7/OxFMeEY+0S37pIV7uXYz6irw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Iaz5lkq7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=b8vkerlZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298A1606A69F
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298A1606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Iaz5lkq7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=b8vkerlZ
ARC-Seal: i=1; a=rsa-sha256; t=1796476802; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=c8Kql9RS4yGQQMJ+bsK37lg4NQHojO4czMcoMN3bk/j9fSzQ4jpBPyh7binikILPan
    /i2rFGuiJCCPjuCdct73RWWc9LRnZXGMWhcTYH5ny5BPsG71VyCu3WWqRkvxG9uhYbDS
    x3grGhVfuypp80LA0O3ZwyBDbNYoa6W5sQIevdAugRI/8QpE9CyxQKonAbgyt4N7onP3
    AyLfy9EA/n8OrHRAkiSLdDT1wrRB1V/Jt54o2NP3sD1RNvmWQM1TSMgg03o++FlyZxKE
    cs6DxQo4dPlLiyiArFQ0SJnLdSdYoH7oRdfcsQMhnfb33fM7Z4OMsrrHdyQfLNUxmlLX
    wkhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476802;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=9ocZxd2jHPchSkVxJYdmvyfIStzxsg1dpdS33DJJ5j8=;
    b=H89ANiZQCBOHXUVby2G7evdPo6dHpaEqxNBdo4Dd2d6v+hWg5sSO4EoasNZJU5u7CW
    WtxoWUMpVww4Knl7g1nZhaqdcNxaShOieQRMTq7IdFz2xl3FWyblecYOavG1yvNYtD0d
    4bi+u6ME/n1xdKOflTIVq4FlDpioGq3Qk11d6ty/kgoOQbX1jBxRlKNNE1UHCAqciI9Z
    P5DyqJZSkUe4wIbPNUk3uKXPQ+76d/ROYPe/fyib3P4rVOszwWVSKNlKd67pjkZGZf9r
    DnlbZ91zjV9Y1EJbhDuUaNwwuVeCdtg4w6A259Pml849VED+7ezs4E5r0t6ZNHWkAwGP
    uWyw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476802;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=9ocZxd2jHPchSkVxJYdmvyfIStzxsg1dpdS33DJJ5j8=;
    b=Iaz5lkq7wsEdanJHVZ+5OfNdntsKbRFCRRMBgWO/QtDMLpxgwU8Sa+9BFPZdMUK8c+
    vrtK95pKxXs9CuGZIefGD94mnKhmOsqGpH7QYSc8fsgSznm+BhPhEmK4NM4Gj/Rhy5wQ
    XLiHDEOF5gS5jqCGlNst0YWyQEQUg1NK50Nak9C9wfRG41iJhytMNh5pX+gaR20zpJEH
    rcDJkIbsUMmdMMSk2NTf12zD7gi6BzKc7vkCEYdrRdZ5YQRxbz8/HDe11fcQrsZ1WdnG
    +BmwnmiQw4mnrsuWkjcDjsIHA95cRRKZ/eO+Ng/iCtQsjvl6fWLVWL9J1h40uWdf99Pd
    uadQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476802;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=9ocZxd2jHPchSkVxJYdmvyfIStzxsg1dpdS33DJJ5j8=;
    b=b8vkerlZjOgQ0JQ2acdOkLC64I3L85pJFTH28UWJsr7C6x+HgJryjHPxXTOdEKttcJ
    OimUaSnJBfmzvy5znkAg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK1boU
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:01 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:16 +0100
Subject: [PATCH can-next v6 24/24] can: isotp: introduce
 CAN_ISOTP_MIN_TX_DL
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-24-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=B/NW4W/w5H/y2YGfL8mn66LToZtTEue4TJcSUlk7f2k=;
 b=YVmjsXqv5juN3O/wUAVdHTQiRn1yxtz3FiZFQ4W3XJcaJ11TIee5UJZtK7eh9290sYqioJI5u
 ZUlf98yygFiD7q3oxQfHFrnrXIfm6yKoB+A8ob0F0ubr4dDI6f1y8OD
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The minimum TX_DL value is 8 and the CAN_MAX_DLEN is also 8.
To not mix the intention and context of the defines introduce a separate
CAN_ISOTP_MIN_TX_DL definition to perform TX_DL related checks.

Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 include/uapi/linux/can/isotp.h | 6 +++++-
 net/can/isotp.c                | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 8b1cf7cc68ca..a4a325f0053e 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -157,14 +157,18 @@ struct can_isotp_ll_options {
  * These default settings can be changed with the CAN_ISOTP_RECV_FC
  * sockopt to behave like other ECUs. The reserved STmin values are
  * rejected with -EINVAL.
  */
 
+/* minimum TX_DL value (link layer data length of a Classical CAN frame) */
+
+#define CAN_ISOTP_MIN_TX_DL		CAN_MAX_DLEN
+
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
-#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_MAX_DLEN
+#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_ISOTP_MIN_TX_DL
 #define CAN_ISOTP_DEFAULT_LL_TX_FLAGS	0
 
 /*
  * The CAN_ISOTP_DEFAULT_FRAME_TXTIME has become a non-zero value as
  * it only makes sense for isotp implementation tests to run without
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 87c52dbf216b..1da35201f679 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -628,12 +628,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return;
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
-	if (so->rx.ll_dl == CAN_MAX_DLEN)
-		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	if (so->rx.ll_dl == CAN_ISOTP_MIN_TX_DL)
+		sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
 	if (so->rx.len <= sf_max)
 		return;
@@ -1255,11 +1255,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		err = -EINVAL;
 		goto err_out_drop;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;
 
 	/* does the given data fit into a single frame for SF_BROADCAST? */
 	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&
 	    (size > so->tx.ll_dl - SF_PCI_SZ4 - ae - off)) {
 		err = -EINVAL;

-- 
2.53.0

