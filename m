Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762078;
	b=l4zfOS14EpXecfhMHBSf/Vj+u6qxWKvW1I8gYxmtgzUXEByg0uhOAYf0Bk819d1VWJHE
	 K5tG//aSbTqhBt73dsBXMctOYGZoQpQXrpVATCtFmktRswif4zfH45QvhZCnpmEzxLaqL
	 QJ+zKUybzvMm02NFyOpz+p8be4AytqCI52LDM822i94+E3XZrR6Zs6oZBlLui0ZSKaVc7
	 h4mwzXWOuwQtgOuM2u0hkhIStpTe7/iyuhUSKpxkVTOSC0bIP7eH/i13SLdyrCxI+WbjR
	 qMEjivbelSYSibcgsNC2d2nyduxWmXONf6gPkWudOLm6tu10xeL/NNfTALY5dR1Tigg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762078;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=NS5mWmX8CTx23vhvikFohgSDbhi6pLMj1FilgxThlG7084zxMvQXUYeVhMySi6HTOVUU
	 l3NluWXag5afzlzaXofdiyuYA/Y7wkRlcme0NNJgFI5EGg6EprN3s3g0lJWi2dpfxrFjE
	 MGn7ip7wAb/0+re18Zp5xFHoLym6sNdj0nmPrCt4faWhCu6TqrnhnZlMZI+imaKllFsMn
	 Ujimj0vAfItDMBsAAHfJmztqYSRWmYDBcLDsoXEIPdzS7GGzoLgcTL13jx+GuJeJIlP3k
	 zMVAysiGN5oCtanCUI0Gp7IB/kNMMF24J69KiunQpn5OJCiM27mp8nzpwXanVhR80QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Npa1CSp8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035C7606A333;
	Tue,  8 Dec 2026 20:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Npa1CSp8
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 25E87200F45;
	Tue, 08 Dec 2026 21:34:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762072;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=Npa1CSp8+C5i7/meQeT+e5ITayR/jZVZMvU0IwbQt42miWj02v5o5BRDRFmEreL9wzVSTB
	rc8dnSh4CEoGhTp1/iwEfp4yPZ7n96jHhlWkm9Ldli8gbK0sSE65SAjlRoHXZyub7XxT3W
	rh9bQLn3xqZU4Pm9WfcT6oxIpWdqBoNKhSmKsf2Q1JFMMMLgq3JwZ/l/Dvzz4eAgYB6h9Q
	uzfK+mJuwyxnifhduSgkY/gtMeGHtrRUKlpqoIWQy6tM+KbgSd1jpYVOMCpUeD6Hm4Zjyc
	wtsAKlQeLFrwcK9RjvBzkccBkUClhy2BV7/6tVEP2+UbTtxc9nxTDuHKa0RF9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762072;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p4kfftWPcwAtlJrVdQSLbTtepZEGlz3zNA6p/0cc7Hw=;
	b=BLjC/phubsg00nmS6faOZsnLcIv+FQ47Bstw6alUunqabkbdgT1/mmga5r8ZASTOZJPJel
	QeFnV4L/AUlQH9xXktS+wPZ1dzJZ5eMKjQYcBYcXlpVyTNKybNi8hStYEs7Osy7in13anR
	Nf4ZJoTohi7zt63m6I8ne2n4KDI0qp3UKEIMzK2WbNFpz7dh+6cX8GcuI9M0GhOSqAlieA
	qTO2dBUhWr6VlB1z8vNs03yeZqeXwlNoIu+LRBOK/LBq+lMg+9yapA9kns/mFspsrOAyLj
	hQ8eIR7nw8yZLZw/AeW2My9aJe03u9FWxkC2lyOsLJ2StY12XxFZMTNApLZOfQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762072; a=rsa-sha256;
	cv=none;
	b=XOs0W7ordtJP66sx5ttZoJ2ipZdfRcql7sz/+19Go+kb4KDNwRorOouXAdycRKQCVzTcel
	jcKa58lbGQl+d5upwX5AGkXOV8lgcBnwKBabEv0TnDF4ABRH6KwbAnonkCQwZvn+4MrOx9
	2EWkWKo5ZKsinYeVUso/5S6FSY86T5qe0Ul4qOJKak2qiYfrTb52LACQlrK3xZgeh+bDrD
	BaRMaK5QblTPOHzh+bfHDUUKVLg9KjI98CR/g+wpNR0kheZTWh5LP+s+C1YYjLh5uA03FZ
	75x7/W2x1qp25ZeC6bluG0BRDjQhiIb7Cs1lNR6zlslO7sksi3dBWxmNJY9vug==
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
Date: Tue,  8 Dec 2026 21:30:27 +0100
Message-ID: <20261208203310.3507667-21-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

