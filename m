Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=OVILcgQL7u56OY33rk2jJ7A9xryaIfibhIVuWV71/rka+BGBTtuUdcqUEGPpwzIacerE
	 Uyd54TnDyGum3+5PRp97X+v7AgkI+tSwMrP3+6X9rVbWYZt0o0k5K+0kybzB4EmkA6cVk
	 GbbVknTspNmiNQAv9lbYXrN17jZPiOfTQBS5hGdZR27Nf8jsXT0MG2cZxe+uVCIFE6/0m
	 h9fr6toz3dXujoymuVCJFj/qFjUlIkLutfuQihGVjqhbOICoWU3qiCX98a5ZCC5YYAzUt
	 RmTnwxpoOMCQnUIe3o+txbSTZDgd1iu9Q9X4Twh8cYofVKx6XVbYCgwwPLMlZ9C0BiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iKTvTJCWpwNhe1b8q27H3JOGJPyrQWRTNwXkDaZWZC4=;
	b=ktgbMPPWC0gpFoeh9oMrKCwPAsB2VdNUpQwqYGP0IOxhPPur5yEtzClAX6THAEZHSzqs
	 s3LbQgHcq0Nq8sWIJiUlzSaIS/UEzYOCo3ggyVXdS2QSoFdgbXn/+tCf6pdqSYlJS/F/i
	 C3JnVOWDxHYdrdhxNJh1AzimNAZvj0Nbi6DnOXIBU2fIwANszsz8Be1URxSUV54yTFhiW
	 b+9kpfNGpPLD3+QbtHQ2GYQCQeSIqYCw4NGS3IDhA7JY7IkEY3AfvXXNu8i2odrUY2SrI
	 TlkmTQPT0Gt1Bb10ur3e4tuxIwPk46BqSRowOBP6B9bbEvp7cAfjLmnxBCR7eQbbkBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=g9bzSZLN;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=kQlK0Fxi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06BA606A680
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06BA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=g9bzSZLN;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=kQlK0Fxi
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Bjesx8v/CwKsPToqrTkWsbr+ZZbPoQbp0UCPEudLrmRpuTsMISVyx2EULzfOqtqOq8
    0NCBTh5kjZGRKBuZUB2PK/Z2JdExZskfeezQUQYQtKj+5NtsiZo/WEzWbRi0ic92dUrQ
    ii1HO1D1n3DtMRAaaN5sJWDIi9yDr3Zz7xfx/TtPxDPzJyJn5O76iHBdTZ9gLLXAGocx
    fRXwhdyRnSzsw0QFDEVRCNJvql3peTZ2ZfeBkfR/xqvRnHq++pThpbw/abTKIIOvItYh
    X07ju8/Ny2HtaEqUcu+t5JYdL8vxo6hEAJOvJm7f5gMaNecNzojvu5IAxNm6P+CqC22e
    jbJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iKTvTJCWpwNhe1b8q27H3JOGJPyrQWRTNwXkDaZWZC4=;
    b=f8kecW1DKo7p4x0g4c+fxywfWW/NNTGE0xPZpOcUKdJ4m/hbIncHUZcNWKIXYb8Z70
    mdjHlIZ3u6eftOv7WgAvDmWOZNvXh62B+Mih4zLhOtMU0dCLBwNapl32MjpHelqzywwo
    AXMKj/513+o7vkAhK4wE+D5OyB9om+pHwqmjK/UfY0k8wLhkoIN+0v5Gmh90N0HnEuE7
    MvgPvyEmgjfBzVafpJopT/6LFvkUhBbjaRUWi5WSw0fKb5cO1SdPM/l4Bz1ygwRlw2JF
    BmdXc1CX14NrMTF5mIF/8e3u5PhPXLYpafChGOXynLRsETDQyBK147zV/mnl4PZvav2h
    zNlA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iKTvTJCWpwNhe1b8q27H3JOGJPyrQWRTNwXkDaZWZC4=;
    b=g9bzSZLNPAESa8cjYeWz3mrnDTx03x7troeMcx5KV2Qzrs1BFxLbqVTTha1QhGViYN
    9+IQGoo9Yh/TIlA2vPppnhHQXDnPl/K4DwLIDACx2M906R12xQHhe4YCN3mwjCIIbr/+
    49KnviV9kdfBYpHaiWA+8Wt1Hw8hGoQSCmLuYsX7LgK2WLDhZSB3e00APQf4GqraZumR
    PHxeisAJyh+XpnDZFHS2Rro+XXMQu8QBuY7Rx8ZMkf1cBuu65y3tegV7lwAq7FpbvF/K
    x6kdTsFDaDrd7Te/DvmOs71xMjxjV1jStt9wJXXy97EafJQLEOKDkx7O5Qpp6rYERfoE
    U1JA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iKTvTJCWpwNhe1b8q27H3JOGJPyrQWRTNwXkDaZWZC4=;
    b=kQlK0FxiWC/tNwmIqKzPdUyRaGU9rUIK3fajAvteBWn0djMz6ktq5aUlqbihzGVReE
    Pnyixq9JETkzDDANL8AQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSR0
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:01 +0100
Subject: [PATCH can-next v5 11/24] can: isotp: reject reserved STmin values
 in CAN_ISOTP_RECV_FC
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-11-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=ydTAijhKGIpX8kGfNSW5LgMCjrGgWznzilb/+XJKbgc=;
 b=hnPqPzwaLRAu2NufZapvHiu3v5qGf7E5tcAyrDsK88/L5vGmRh6coKc76htoqeRHKvhlR5cms
 bAHQPONGP2yBpZl4mOi88LaOGmSitXX5oSPwJalajNfhYsjkfdF67Mf
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The STmin value of struct can_isotp_fc_options is sent in the flow
control frames of the receiver. ISO 15765-2 reserves the values 0x80 -
0xF0 and 0xFA - 0xFF, but CAN_ISOTP_RECV_FC accepted any value and the
reserved values were sent on the bus. The sender side replaces received
reserved values with 0x7F already.

So far the STmin value was intentionally not checked, as stated in the
remark on the CAN_ISOTP_DEFAULT_RECV_* values in isotp.h, so that a
CAN_ISOTP socket could also act like a non-compliant ECU for testing
purposes. But a CAN_ISOTP socket should only send flow control frames
that comply with ISO 15765-2. Flow control frames with reserved STmin
values to test other ISO-TP implementations can be sent with CAN_RAW
sockets.

This is an intentional tightening of the uAPI and no bug fix: reject
the reserved STmin values with -EINVAL before the options are applied.

Update the remark in isotp.h and document the rejected values in
iso15765-2.rst. Additionally fix the name of struct
can_isotp_fc_options in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  5 +++--
 include/uapi/linux/can/isotp.h          |  7 +++----
 net/can/isotp.c                         | 12 ++++++++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index bac298ebe6bb..b901dab90dcd 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -241,20 +241,21 @@ to provide the communication parameters for receiving ISO-TP PDUs.
 
 where the ``can_isotp_fc_options`` structure has the following contents:
 
 .. code-block:: C
 
-    struct can_isotp_options {
+    struct can_isotp_fc_options {
         u8 bs;
         u8 stmin;
         u8 wftmax;
     };
 
 * ``bs``: blocksize provided in flow control frames.
 
 * ``stmin``: minimum separation time provided in flow control frames; can
-  have the following values (others are reserved):
+  have the following values (others are reserved and rejected with
+  ``-EINVAL``):
 
   * 0x00 - 0x7F : 0 - 127 ms
 
   * 0xF1 - 0xF9 : 100 us - 900 us
 
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index eb8b5298f7a5..2970570e0b63 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -155,14 +155,13 @@ struct can_isotp_ll_options {
 /*
  * Remark on CAN_ISOTP_DEFAULT_RECV_* values:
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
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 811cbe8dd781..570b4b8788bc 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1794,13 +1794,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 				so->frame_txtime = so->opt.frame_txtime;
 		}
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
 		break;
 

-- 
2.53.0

