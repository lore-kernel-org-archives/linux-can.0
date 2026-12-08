Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737352;
	b=jxhcGnzQa/DlsZXYr9B32eyHIVRAU01a+G/twh+ZqRm2fQYGcLbN9O18KLc072DGtCqP
	 DvuNOTSSA+3IIMP7bMN3Z4RakZFOCCvlCNl374Qbw9DKe3r5g3Y0xNn+0D/XAffMtiRkW
	 RrJfQJQyrc7d3Vy1KCaxLvtyp28O4FwnmqttmTi6YS2LdsYkxqKLYR0R7KoZ6NPVzANcZ
	 w4uJkr7wBskdk0YZGIrWg/prD7SzDc6XZU7ZZeK6gqS8BOo6zlvgemWngY8EyvtNi7J4h
	 B9s53wsufdOjix7vryiUo7LRK52MylhBV88Qh4luN1Fp9MaqFAhcHTWOlWQJhnZe/pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737352;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mcRn3kGTILSoXHxA1riFzok9vY96c05Wu2QQu2Guv5I=;
	b=cpMShsnMAJ6Qxo8k/XZwUQ8NqI6BQmRoaLG3bywh9feIg4Qjp4UEDoAMSD3Cm8uQq34Y
	 NbAGF9WjBrrTaF2TrwM/euRZ1TVylhyGDtv8jjQ8ePpO0CJWZWmDDshZyCK5NHIEukQLw
	 p7KWGXoHEhDe8rY/yqaO6iLFyQzAcl66utbwFuivYPy7gL2Abwv9bEbF49HDg68GuqXmt
	 ttTSIsXsaBfsXd6lGIsAK76XSWvaCz95VviOBUMKO4wADhVJlQ7jCeCxXh65fzfToziQ9
	 QWCaVfUO6aUE7KBnfLpiZvxSpnfUkdvRDM0rVktCqUyeOumtE4PeyunNmyzAXaGY5UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Tbyno5My;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bA76ysK3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4170606A33A
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4170606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Tbyno5My;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bA76ysK3
ARC-Seal: i=1; a=rsa-sha256; t=1796737343; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ePFZNxJyzdK+e6FYSEpDWj7ZJ9FT1ooXuYP6m11iL+SSeJKYPmDJKhOFiSRhKpuDGC
    PuJgIbPS8nRTNbuJQd1ZBDW+W98mojX3Up06NhNY3cOgDeA1bOQsRGA5i1fgkPnYyMtg
    zSmxzCMeJNVucRi0E/SnExUU7X1dtVwV5e/g3Pde/PHRyh1DMLvqEEhxS2apXlnzRSJL
    0mgfPDjLrwEMgITxSrUIGYH0CRAolvC8uETS+MUHFFyJIInZJRWC+N2H62qi7lMilSQZ
    xHY2nxrJ/hNFx34el3ksty1rCjq800P5swiGCKch9wQF4d4mGrwK2NlLiNBIiFbiaaTI
    LCJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=mcRn3kGTILSoXHxA1riFzok9vY96c05Wu2QQu2Guv5I=;
    b=DtLsqBiPA69L+dbrN41ezL8BlX4QhQLT3mi8PEXVXFUW1OCP2xALG1tW55pO2v+2Xi
    WPu38B0s6TOfu2Gts6UbXyP4enrPPlTC8skJFBgUcccfpuHJbERX9Rjchm/SftUOJgGR
    ajICL90Yg4nZ+jRmorVstfb2XGtPviyfNFH5MLcWlvODKVTcUlCVu2y+CIOt0/aN1lfA
    hwxQ3pbwTngMsIT+JzGiv3IsDxRk4mhEJA6tSzJ2HRNj5uze9KWhfoM5qI3+B6tn+9ui
    UUGY61UmI//yAYQcZQf2ZXY8dFvGUeO1g51B4eHD+sJ2zGlt6OpF0qEil2e1snXC/c2N
    VlKw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=mcRn3kGTILSoXHxA1riFzok9vY96c05Wu2QQu2Guv5I=;
    b=Tbyno5MyQRPnrhjpAhJYB+Gdd6FG9OUr5OH8YFqCwsam3eE46d6e6x1m6CR26reyBy
    d2ZpbKoz/suCVk7SxTCK7ZEfU3ht9DqW/O6dmQQxMCu/hVgTG/RMsGA4OHH2X16F/ATW
    MOwWGEWGMZUHkF1j7kh9S1MYu9O7+EAeVO7uuK/tAQ5drXTen65IlgFeZbJTLpf6ScNO
    HquMTtU8NBWKO/pVwOyLM2CA5YaVe9XutK95fqYEZEzebBZ/yOY+276zeKw5y3h2YTjH
    vVPeBv7V2imoN9ds8JAGJX1uSO4danTfwkz8Hz+CU08bUX5I01tMw102wzixajCx+GPT
    hesw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=mcRn3kGTILSoXHxA1riFzok9vY96c05Wu2QQu2Guv5I=;
    b=bA76ysK3M7uY5KjkhL7QEYZPsMQeh07qYT9HhTiKr3Ie2LRtmyKDPqQc7Ng6OEye84
    Dl1h6xL7O0aCnjTyJmDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgNwdT
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:14 +0100
Subject: [PATCH can-next v8 11/24] can: isotp: reject reserved STmin values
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-11-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=nhc5+fHc8rJGNA22lr5sA5LD8vIGM4YzwiFO7ikQhD8=;
 b=NsgrikkrzmPR5jtpZ6lemn/JBOwWdF/akIWvg+YXr5g0r9E4YnvDsOFtnF0fLQozKT6ykNUlk
 LshQzjWAfrECIiBMCJznwW6SwDsj4aT4/+8ybx0ELPpRI81E3rPD6CD
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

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
---
 Documentation/networking/iso15765-2.rst |  5 +++--
 include/uapi/linux/can/isotp.h          |  7 +++----
 net/can/isotp.c                         | 12 ++++++++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 7a0adbcc0969..e0f7df0a6043 100644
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
index 7f9fb59bad71..8b1cf7cc68ca 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -152,14 +152,13 @@ struct can_isotp_ll_options {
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
index 4352cf3e7e0b..f7bb3e54d28c 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1792,13 +1792,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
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

