Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044938;
	b=aNaeNRWoix8/0WBcFcE7pYmI5EYt+IkxDm27R6EOc1RgIJM4tc+PnB76OsSChUEmVufB
	 VZ4K/AwR05hPb3tQ1xUyM9QpYDbKjbTQ+2u1NsPTMub5HNjhZAXZmWJbkWHP3b4SjgU3I
	 oTyphIj/S5wohqc0vLlRDjkRB7s7lhwlifqtIUmt13MahbwDTv+f0hy1czvOY52WSwpgk
	 DhB6l9NBTkGz4PQZQRnX2TOwqY7REhZymRakV6/a0tg3Vgl4lHGtZiDZANPM/wl1ECdh1
	 9rDaAotINuCf35JaZ4cDVLpit75drUoM8icyfQx7SnEfnpW2Hz2RDDKkUW6mqRnIuAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044938;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
	b=b/t83QVRuvVtE/DKLMKyv0U8z/+ZFPOdKxoFz2p62Z9rcB29fpQ2vHRqh1c+R8aFeOAi
	 5/Pi3hKuA4oidXf/0naZobkvK7yaYWgg4M7CF0yhzenXqup/REJv00XPF2e5RsIhfRDlY
	 kUOrwO6ckzok0by8eWL2e9pD/WJJ3X5MHZAC0BRHmV8NP7LMexvseHFhTF4WdoAR4SaMR
	 H4cDhng3bxnwI6qiVZqKAHIeA947+LSdtXwA2tu5SY7qDBG4koRQZ+mrHbHbNUOjlrivD
	 g3dME6k4rXJQdCbCS2d8j5JrSDb3Vl3ntaq4eRrhqEuci7yjAkSYuS2vqyIkSo6fRPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UMFhgcHl;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=TisWiLEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37A2606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UMFhgcHl;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=TisWiLEt
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fffwY2qDMcjDIAjFoSh3Nhio3m2UrC9umHbYC0fLbCHjNVEvJqEhI0zgjaZDLIZNxx
    BDg+7fKIudj4wDSVug7RXTpTRoZM8CkW2EZv+qwOwftXeKocgiR+G52HmNxv13W7sBo7
    B/XoY4gVnCNilkYyjreEQTEVqOZsMN9MOdHv1LuqpAmz5usm6OYwDNzgXwB0VyMoOEKH
    gnG7i49Tkliv03IeX2bHD9Nce78xScrCGRkqPq7Y/8fA8rJpOGGI00EkxVpJ1dmSl71k
    Vzj3CsprQuK4wEs8O2bJHEoHuwD/fPfLpdZTkUrO9aC5f8EFWfkiBal9Dbw05P40QbUu
    iI/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=PoolXk2nM0W61ykqxKQggW+d7yW/d7Wn5rhBtiJIuCLKypwcJYwLUpuIOp/aA8JNum
    +N1QttOykf20KaVYVvPnwgGX2fuS4rSSPUVE1wRVAC2e86XkMcR4C1EkJww1lNyyZ40c
    lEFcxPRopwSu68VSSYf13kiWXojeEl2xn/xHoAKpVjVcrOlodAg+74ZhvjouSwaXA2sp
    AdBq+M9atafQ9jW0ZxfNdHHBf0rbGiE4h3EQb1tYoGFjas1+MpUy1L6jZP7iWXod+7W4
    lVNh9cKxWptSr/rULGIB5P2nozr/x9KfIR147NEiZKOzhoLxm3l4ACbrsRUjhl00cva5
    HnjQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=UMFhgcHlXioaXE5SGOPELE2qa1cCuO64gMR/DzyemreNnER16diCmylNw88SCxs7CW
    Lxr877xSwSNUztNupEQU0DfLLC+66QP7IHZg4TOdaV5H+0YALzQCOaCDixfSmyjNuRI4
    YHDuDeMk2LO1VojIsjW1LnzK/1TEHJ+tS8QsDRlIaHd3LZPQPg9vQXIZ8Ih+0JxRbnZX
    s5Rcvs87PBJctPsY0yDo/exM6h+n8NEhA32d/nDQYgcqNdOv0jdFBYhwAPcSXvSXTl2P
    kaEUOeh82OY+7AqZQWU0PhbtUFHaflol2+r/C5LuP5soocTY4UBrZ/RdtniqYG2FRPRy
    bIGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=TisWiLEtVYmpPOQ4JP6FllByrJKpE5XP51O7xrBhdMLDecqVj1/GnwI8kbCLlCz2HA
    gcZmVx3WVxw0glyJm1AQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Un
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:13 +0100
Subject: [PATCH can-next v3 10/23] can: isotp: reject reserved STmin values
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-10-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=u7dcMtjo7JDU5aatSr61o02kfZeZGQCmzTky/VChmbA=;
 b=tQSCzy0mfh1GSAAXRckTKVWqRQcluSEFzFVkWSP8GXyFfAJT8ipUFl71WY4CQvP2RpStnrciU
 G8A2t2s45d6DaPKB9Fgg31/v9z9jp6aSWUWzWSuAS4zR/kyTDsXTI+d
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
index e8288afe9a01..7d1e4e37e5f0 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -240,20 +240,21 @@ to provide the communication parameters for receiving ISO-TP PDUs.
 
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
index 992e8d016e9d..b4d032576b36 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1768,13 +1768,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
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

