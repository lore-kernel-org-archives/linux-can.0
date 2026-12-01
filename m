Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=Xr7ADzL91tkgeLwkudAbXvFXXLvvPJJJrbtsqiFcZTkMJO7UwJwCR8VJrASaJLCfgxkx
	 QO1Hvzyw3prKwafcsWE9SUi4HJRzI0u0qKG7k9vS3MxLcqqFeTlmpEmz3EX4TE6qlQqvp
	 0mliO1mdwLCykffnwzB/tZJuXpA0sECGRcWl9hx6ZiXh2fnq0RqGhYQnrzhsSsCA2p8Iv
	 aP62CfkWQREr/oVHGwD5D3OrT+mZkE96Uw7LluRfZLjUmp4Kv+L8GYwNbzc2/yoYdP2Zp
	 BdIJhCZP5hKp//D/Z09UpZDkvffLpt/l8vBWBaKYG7Qy1xewFCodLwJjyazhOKNSv6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
	b=TUKttyJ1FIDqyMTyNFr7POmNgcgQgTGPIz5ExoEliQhOOs42f5Jk68DSM+KwXYeDtd8Q
	 q0jsnvwPCDDCI1bMOWIItBsxbwK65N69qNlr6PfCj2F8Zh7Mvq4fp6q0G2g2PSqmGnZjj
	 ZcxG/TNZjqjxZp0fEp1oF4Oft7D4tkYTTUbZxoVoYlM8TPc2mY7d2PapcDoC5QqUCRRCd
	 QVZneK89nAVemg5cUIGzhq4drOugteO03zEbSwVkWkPSUH5sXOOuGNur9IJAOxLBVele7
	 c+9bcOvY04vwHkQyQrfowpiVnAi76ryt5x90FJjJx6EiJ9+Ysxm1Png34xhP/3Bl1KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=N1DBfJZc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=y5tS43lr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E332606A33E
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E332606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=N1DBfJZc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=y5tS43lr
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=TwKU37KLHll+6Y1S+RLq/JCuJcWxvzqE1u3FwWj4XrH+b7YBejS1k13F9AJxM4KPOX
    KPFKc0xZ8H/ZJ6CjwUKosL5irfQbcSb8tYkriwq7iL8D+d3HijuA32NXxyWi8R/catYn
    1RrNsQApglCxUNFUXaj/uVMUBTxp28STfJqcTvCxpEN7BUzI1DrNBH4lYmtEOmAD7/qu
    7aZLRZVbWkQjAipdVmv+SHpaHTIcQ3L3Tosfwj4krA09uaIR+t3XH0r08WE7ZR2q5DwN
    5TCVsBzZ/Rsr8Xh21+zQoaq/qUFFbKi7iRVqUo6gwuQyPp0gEpxyd7LQnruRZyjQrioz
    +tmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=iNmDlk5MwVSU5KKPc4OaNhjyks88kPI/WHqKjuvE7NKeNpxFU1lriLU/i1xHwJQLB8
    d7frXtgPnznUSwK9Y8vtVRDASFXdxGes3BRoL/glvkHZSU1R667lEorefjJestniSNgE
    L5b7MiUd6xVsZ2GEjBL5GlUs/ukPmvDsrtzdCpv2i+phLXDY47hI23dBy42bIzmLUvcg
    hKghv+0LFyWNK1sfi5GfoDTOt+2MQJRUujjnJasIdcIx7CCBOOgBP1PKDBYZ4CSEA8QK
    OtwzV2jcTL6w3kU5Dq3fhfzVV9l4y5zAjBEBK5QlEhuewPr5x/g8oA9bBflAwD6R0XRn
    DW8Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=N1DBfJZcUdBUUXpg7UM5sV1UKx+rGOcDkyKG7+lS1gA8ytoWAcLzCXVcGY5lCqCbuu
    9f1SC2tUq9XFl4ZrOKJYw7L72PkQwhIYP0emQk6lWZP4LW74us9H8x+bXcmdoGpp5s3X
    AneZPvrV4rKb5xIXJC3Q0/BHqDeoi+vwbLMv8FSHBlVDqqE8ki9O+X/O4v+Zar+zgB1K
    Fkr/uwlfspj2gELs6J6AsYw70STJX5asJ+996MCP04T8Pflpw2vFlc5uj38FuODlltSH
    SfsavvwXCmm+MYxcAd/nP+eHMd8v6EG0Q7O3Z+es3iYE9gZDiPJYrdqI0UvrT4R5sQFf
    RIKw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=SB4E52yMS4QpUOLeWgBppSWWp2qU9SbNc+QE7LA9/88=;
    b=y5tS43lr/J6XY1GSeXwSeA3BaAv0OGYyg86MjdWCHw1c2h4+FfV5+qxPAqW+JCK2rX
    YDipBpVMrDkVNIXo0ZCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpIGgq
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:19 +0100
Subject: [PATCH can-next v4 10/23] can: isotp: reject reserved STmin values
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-10-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=u7dcMtjo7JDU5aatSr61o02kfZeZGQCmzTky/VChmbA=;
 b=VzsEo4Dpt6UM8a0MMpYeb+1caJ4z1hQEV7Kw2wD8xlykIDF43uIYfdWFj/XPsa8b7U6+lv76t
 6soKjB1/d67BtYWGxahxyXUjs2B5VeP7fX6ige7lU4fv6nAy0H97yla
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

