Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109069;
	b=aW+PYtzkrPMWPYAmsdXaRQDG2p3iWPsLVzpNPeoDzulHe+zJxjonEC38Ozt8WjbyuylP
	 kdY5mz4wJCqDdbGKlwYFXJ0K9RI70qjEQB5/JOIAo+QA4B1BEEmD7ZTc3k0HccAvPxR1x
	 dnELRFGCYxuCp/NMSRKW6GQakmN1THOBVXkQNdHWq3jpc84gWZ2U+/Cm1b1jQaPLl7AUp
	 7mTj3uj5csFLEI2FSgzAaa4tJhq9Q5/+ktg8eHb0HFos813eU95f11HxZyywaUlz/qC9r
	 XDTkcjNFUpx0XJzKCiCmr+CEAuriJy9+g2da2GuVH7+FOsqgAuIlrz/rdi177YUcVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
	b=kvuqxT2MOMBoMN7O0OxvnDaoiv6c3u4n4a9y2jITFSjCud/0iwedeqzrYnSrhKxxy8s7
	 DylLLtGzN0ZldGN9iPEnxdTq/CA6eaTGpgx08aNzKxah6Tc/fCbHT3PZ5phaQ09APxMAX
	 FtuZMIxf21waVbVjgdz2o8wYGsJnKolrPlglmhW+iPwM89/u3v9Phrt+rMG24weGFKi+l
	 WZyqorKJBls3Nrh05HRW5KV6/5f7jy8uu/savquQywkG+Po8SU+lLtRXzJPs67sCnPtjM
	 z9hhXxekxIrvlCNgWBjynqv9qJyIXuPDZtFsFy3ziMIa3VQqL9gpfcx5/kpsj2fO4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rt-net.jp;
	spf=pass smtp.mailfrom=rt-net.jp;
	dkim=pass header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=PwkoMz84;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD02606A31F
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 10:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=PwkoMz84
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5299468eec.0
        for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 02:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rt-net.jp; s=google; t=1798109066; x=1798713866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
        b=PwkoMz84Ci98LAE1DFA714NtHDlvEmpc4o+v5ovjp7GCo1HwLVgetcWXLb9sn5TvJJ
         lVNhJDDs23BOX8/UH78wYuzdJXjZqOT3OqmydTzk/XVkG540XIytnHaNx8OuFl4+X3sb
         lrvQIrjk9dDWpdBVZkCAY7dUwAoAAA6133LQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109066; x=1798713866;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ly6Hi8xpK1hAD2cTlTHcNmOAEd36H7glfp+F7M+RB7A=;
        b=FPIKmOmmvyBcCXip2r8M5RliMx7q6HFF3OJmCGC/d9Xh5QYbieD3QCz/tCy8TEQej3
         gq2I8m0o4Etm5c2f2YPvqngf8EZ8JHEjCQ/CeUIcT2GYKf1Cvy+y3IhcSf9pbBdjqEEL
         VVksMcQnfkuxDKf7v1epCKxZXN8JiL+Iq+Nc7y4gfU2WjXOQCMg8p7OErlJbmHTgc05e
         USB2f8jwuj3iJKY+H17MTV1Z4FAnbqNvfS1k92tgvQRRwXttqIANf+2useTU1RSjvFWm
         ocljsfJy7+SlMR/Va97Ek12URjuwWP7I85hKpqnnLxQjc55SXW5FCi3UnRbhHDpeVKCT
         zJvg==
X-Gm-Message-State: AB4q+uE7uPPBJPrpbMvjT4RIBjxm/3CcgnOKMkomZrMMHmitFjdsJQkx
	A3JotRsyLWAQuto/iYandu0HYiDRUNCh8VUEqDm8nYFUmP0HAnSUdprEcYtWKCxw8KQ=
X-Gm-Gg: AZFdTZeQX+4QpAKtd6YJtnSdvXAJpbOMRkIrxbmPRICwnuZerqGAHfk499SMlgp6tK4
	Pd59pwnJdO6SyBwEqXUq7AGnwRV6jIfpvq4fXF8acpHjVzQxEd6BnXTMQjKXckM3qBOv9LP6NTI
	TYCfhAHDV6uXu2JMDfCu9Xv6Qdi3eWf1dsDaRMU6trJLUrBafZqqnTXiIC4w0Zx1cIdsO7xY+0o
	3+++sANuRfj9QaMUnH5g2fdRqCBA3mDuNTmwIuugR+OrdlBF6s0WshpBpSNL0aT2J6SJ4CECFjG
	2PGlwcrJSCSKrdNtMBJaDQ2cGlLz1TdxEvSuNpGSttTub9cpta1w1N/NW6DhWuC8I1pGiJL0bhw
	Z/KbqX36MpPFeyFBPP2boa/dnRUqdcjhBv9MBk1hfeB+Ac1KXr+xhSjuPK5RWjSEiOBy2azIUMe
	ImuGsaAdjVk8AkzqK427e5YWfc6bciWaSLoSzOHCT2d7c78XIK50npXFgt6gOqWi9cWCt/ORvAs
	+xMw2XzCfgZCp6CH4XldQnsgfK2+wVYQrv5VKG0SaKFsKHynj1ER3bUvpnSXyZ3GsEtVPeh6U95
	D58UKOaQLdN8zrxwuJXOl//zyr2Pfnl3qRZqD+PHd6XC6n7gtdqVIIguO6XbXhxxirMmg9DFQaE
	k03vmJ4orS4jibu5O0fWo3DqxtA==
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr11186537eec.31.1798109066518;
        Thu, 24 Dec 2026 02:44:26 -0800 (PST)
Received: from raspberrypi.flets-east.jp ([2001:f70:f61:7a00:e65f:1ff:fe91:395c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm52797268eec.26.2026.12.24.02.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:44:26 -0800 (PST)
From: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
To: mkl@pengutronix.de,
	mailhol@kernel.org
Cc: linux-can@vger.kernel.org,
	Noriaki Nakagawa <n.nakagawa@rt-net.jp>,
	stable@vger.kernel.org
Subject: [PATCH] can: gs_usb: add VID/PID for the RT Corporation RT-candleLightFD
Date: Thu, 24 Dec 2026 19:44:04 +0900
Message-ID: <20261224104413.11444-1-n.nakagawa@rt-net.jp>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the USB VID/PID of the RT Corporation RT-candleLightFD, a USB to
CAN FD adapter based on the STM32G0B1 which runs a derivative of the
candleLight firmware.

Tested by applying the same change to the v6.18.34 driver: the adapter
is now probed without registering the ID via new_id, and only the CAN
interface is bound, not the DFU interface. On the current development
tree the change has been compile-tested only.

The patch, this changelog and the test script were prepared with the
help of an AI coding assistant (Claude, claude-opus-5-6).

Cc: stable@vger.kernel.org
Signed-off-by: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
---
 drivers/net/can/usb/gs_usb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 2561bb0fb..f28e8a743 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -46,6 +46,9 @@
 #define USB_CANNECTIVITY_VENDOR_ID 0x1209
 #define USB_CANNECTIVITY_PRODUCT_ID 0xca01
 
+#define USB_RT_CANDLELIGHTFD_VENDOR_ID 0x2b72
+#define USB_RT_CANDLELIGHTFD_PRODUCT_ID 0x0016
+
 /* Timestamp 32 bit timer runs at 1 MHz (1 µs tick). Worker accounts
  * for timer overflow (will be after ~71 minutes)
  */
@@ -1821,6 +1824,8 @@ static const struct usb_device_id gs_usb_table[] = {
 				      USB_XYLANTA_SAINT3_PRODUCT_ID, 0) },
 	{ USB_DEVICE_INTERFACE_NUMBER(USB_CANNECTIVITY_VENDOR_ID,
 				      USB_CANNECTIVITY_PRODUCT_ID, 0) },
+	{ USB_DEVICE_INTERFACE_NUMBER(USB_RT_CANDLELIGHTFD_VENDOR_ID,
+				      USB_RT_CANDLELIGHTFD_PRODUCT_ID, 0) },
 	{} /* Terminating entry */
 };
 

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.47.3

