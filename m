Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=VEaB9GmaqpDZbfCMwFao9zxbtGJl/vDlcSic/XIoggzlOIwlEED905NL0Els6MldqREX
	 2zBf4cEkE2rtVwU4Co9gRo6PDo10ppgV7RnjT9kpTo5wGjPvwmVvrmZSsDMs5X24uj52S
	 CO86s3GjhUKu7PYId5tL1hXXzU7Kv27tO4rKqoHGgFRRJCys+wi5HJJekBtrOYBzTonZg
	 JrXkiqeoGL1b7nlRDrGph4aNjYyxOwncaFB+iHQdO5bgT02momU8sPc3R8z/cvK0xT4nT
	 ycOQY2SxhYeQySJ8DaHMXVPrl+86pZzG897bkj/XhuzSOySXyVNVOxJ9zXJljJ1rQ5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=D7zeMVAn6K1oHnM5nxgasqa/6cvNyTGyQnqkXzarte8WcLUxRPymYU0E68WFbO4hLmlb
	 xyeaFptsV+F9qAe/UZPikoqiLcbNLcenylEiIr9gkaLwcJAUWxV/qIYSCnspIqJD3/MWl
	 WZVvd3FI3/BHauJpArhG9hEeJ6GETZgFw98kcxMIHxjcmwQZM6v/filc4ASEV+3ogC54b
	 jzLADl7LADYHuw8JUIpJetMrTIdzNpBVs32T6d0pMcnmtDt7pSw6LZ77M/kEjjm2aZ798
	 lO6HJQ2WwpnDOdfLa8ZHd1aahPYztdUSnbFGJuRHMUSvdX3zNsbBXptZdDx+2b/HFRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FZnybGMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB7D60A2602;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB7D60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FZnybGMp
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 941A7205C7A;
	Thu, 10 Dec 2026 10:32:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=FZnybGMpm1oz/Wvw4W4lMbjMb4+/UMbR2K+TAWvg5NEB7+oIZtW4oHjOQJ3zFFneWOAoHi
	y6scVYGKAp7ozV9u4epnOW8SjyLt3XMxe8d/htmTTr/U+I+TqJ7WcEK61mcGj9vUHDyKjQ
	Xuc6N8mO2F/w7q/Ixo54XfGiGbaS3KwGgsZVE+HoYVrXRXiZLb2OFTtvvZRkd92qMJCW57
	I9qAA86pXji6TZm/3GVX0DaidMuvNr2GE7dsmP17Qg7gIxb6/oIxm85kZuc4CGayGBZ3W+
	Rs/C+u8lnla8Ag2hhmT9FNC56php6f12zw5dNI2LRdaBW6vEhCKm39uAjtnuFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=VSyLHcltMJUs5Grv2m4HxpHcmF2z2bG9Mc1c5APnwE/eisJm6pP9KsPUqogK1dA7+8LIOt
	g07m79Idu9ZYpPBwPxtGfMrapqmuE6en91QUtg24qPuhpFYB/ywLkidT7Ex7CgjMmuj6Yg
	U3iwSVtyP7W8QmG6cc0xC0OlvshxSRHOVJwwp/1Ekh6LziBswysv3GfPFxeRn9EAUMLqA2
	ETbg/WfLOgzwjYGojwnU8rtS2mAAct+Gzufz1tqak+1wAfLkohO4nrM4faK/mG88HaVQfL
	vKyASm018FoViNX7cHs0rt8byUbUnRLBa+kDHf91Xw6pfHHoS/7YPEW3luvL3Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895137; a=rsa-sha256;
	cv=none;
	b=NWq4/bJF7Nih1fpImn44NyQQ86TJ9cctXk95+bAXko+akr16Rq9KPx09UrsAFXM4RbARTu
	zYX1v6mYOnXCt/vJ0oIudQK9xwhGiTm5gtJl/jM2SPMg4EcdbLKIHVPvNYvnELQm/zK4hX
	pl/l2y+4rn/+EYTTUN9y3PJNQKBYVH1T5I8uPPzpgLzQfjF7igjIk5x/7Bgsn+IafNc0lo
	ABecteLk838x4mbxEXjr1A2g+/Mml2SQpM4E7LyDpC2tRGmja/6bcN+DigvkwawjP/ZqUr
	TJUYjcvXnXOfuGgSOVDxJ2IlcpucrSxs4ZyLxQjPAiAMmapE3h7og+HPO3SVSA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 20/33] can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
Date: Thu, 10 Dec 2026 10:27:52 +0100
Message-ID: <20261210093211.3771009-21-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

The STmin value of struct can_isotp_fc_options is sent in the flow
control frames of the receiver. ISO 15765-2 reserves the values 0x80 -
0xF0 and 0xFA - 0xFF, but CAN_ISOTP_RECV_FC accepted any value and the
reserved values were sent on the bus.

So far the STmin value was intentionally not checked, as stated in the
remark on the CAN_ISOTP_DEFAULT_RECV_* values in isotp.h, so that a
CAN_ISOTP socket could also act like a non-compliant ECU for testing
purposes. This was a bad design decision in the initial implementation:
a CAN_ISOTP socket should only send flow control frames that comply
with ISO 15765-2.

Flow control frames with reserved STmin values to test other ISO-TP
implementations can be created with CAN_RAW based test programs.

Reject the reserved STmin values with -EINVAL before the options are
applied. This intentionally tightens the uAPI and is no bug fix.

Update the remark in isotp.h and document the rejected values in
iso15765-2.rst. Additionally fix the name of struct
can_isotp_fc_options in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-11-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst |  5 +++--
 include/uapi/linux/can/isotp.h          |  7 +++----
 net/can/isotp.c                         | 12 ++++++++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 7a0adbcc0969..e0f7df0a6043 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -243,7 +243,7 @@ where the ``can_isotp_fc_options`` structure has the following contents:
 
 .. code-block:: C
 
-    struct can_isotp_options {
+    struct can_isotp_fc_options {
         u8 bs;
         u8 stmin;
         u8 wftmax;
@@ -252,7 +252,8 @@ where the ``can_isotp_fc_options`` structure has the following contents:
 * ``bs``: blocksize provided in flow control frames.
 
 * ``stmin``: minimum separation time provided in flow control frames; can
-  have the following values (others are reserved):
+  have the following values (others are reserved and rejected with
+  ``-EINVAL``):
 
   * 0x00 - 0x7F : 0 - 127 ms
 
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 7f9fb59bad71..8b1cf7cc68ca 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -154,10 +154,9 @@ struct can_isotp_ll_options {
  *
  * We can strongly assume, that the Linux Kernel implementation of
  * CAN_ISOTP is capable to run with BS=0, STmin=0 and WFTmax=0.
- * But as we like to be able to behave as a commonly available ECU,
- * these default settings can be changed via sockopts.
- * For that reason the STmin value is intentionally _not_ checked for
- * consistency and copied directly into the flow control (FC) frame.
+ * These default settings can be changed with the CAN_ISOTP_RECV_FC
+ * sockopt to behave like other ECUs. The reserved STmin values are
+ * rejected with -EINVAL.
  */
 
 /* link layer default values => make use of Classical CAN frames */
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 4352cf3e7e0b..f7bb3e54d28c 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1794,9 +1794,17 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 		break;
 	}
 
-	case CAN_ISOTP_RECV_FC:
-		memcpy(&so->rxfc, val, sizeof(so->rxfc));
+	case CAN_ISOTP_RECV_FC: {
+		const struct can_isotp_fc_options *fc = val;
+
+		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
+		if (fc->stmin > 0x7F &&
+		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
+			return -EINVAL;
+
+		memcpy(&so->rxfc, fc, sizeof(*fc));
 		break;
+	}
 
 	case CAN_ISOTP_TX_STMIN:
 		so->force_tx_stmin = *(const u32 *)val;
-- 
2.53.0

