Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352101;
	b=V+uxObu/6YmawxfyY8nouGtESiJxawJ9r94xaOAnRZEcPiT+p91lQUP+gXLZMxOz+6nF
	 jyrJtGYMFj6xBLLSn6Bnx+tUbxp2fi7XcZUT+sPTtWm3SoSW1uXaJlaEWZz9X65xKAeQz
	 OtT1k9gswHgRdaeZFlD7gGAs8SuGOoUmxr+lVWIPzLlIC6/D932/29bpL4T25ZQYu3V7I
	 Y+53Ub6Tku8c2WgMSRG33nnqXuiv5RMC5FTtMwBolGj4h8EFda5PqKdTL4AG6zQiUJ4Pz
	 vxeuFDl/u4sM0GDN2FUcMGB2rrWGCJAc/guiVDdSLXSoKqncMNNy1Zz51YBmAZlQZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352101;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ch/fEpJV7jb0BG+ONKbVDfb9Pm490rjE1kunx69HFVM=;
	b=j6TBf3Eh+nXewKum0LUW7lv9YMF43bUXkim0rtOawz7dTOWCPvNHob/fCa64Bst60LVe
	 lyTPRLrirlTijqi+zfZJq8PZtMQ3XwJpjjBQCG2JDERT0teGj18MLi9d5l0T2jM3Ao+ZU
	 KPcRSK6Y9fWFxoycSCx8lWtkWyHJlDrPvE8RoaybWgEyM2mAX0frFlVRGDmSTqENCbWz/
	 vobV/OcSCCMjf8Z1jlNbC3enF//vMZD5kvIbiwChc9y43JBLBapdHrRXJbmrgc43eZFC0
	 iduVyuRSGI/6+9saxRFdD74U60K4/Qi6+ue0ZnFXSFkzi7GttdP5MZE1OxzZO6TcX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="IsBc/hUn";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8D7606A31A;
	Sun, 27 Dec 2026 06:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IsBc/hUn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Ch/fEpJV7jb0BG+ONKbVDfb9Pm490rjE1kunx69HFVM=;
	b=IsBc/hUnLo0mDQdozNfznUSBpCjYGOx1otnmtx2fIMlsdqzMwLHZapjVq4t79o
	rzAPLNbdlNu6k6NBQEaqq1bwhkr9xnRm00XY3BpW9q1nopy9euvlbbFfiMWN40mi
	rjqw+bNXxBH10HJtqXs4eB+58mBN7zcVTNW3OvdKkd03w=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Max Staudt <max@enpas.org>, Vincent Mailhol <mailhol@kernel.org>, Oliver Hartkopp <socketcan@hartkopp.net>, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 2/2] can: can327: clear tty->disc_data when register_candev() fails
Date: Sun, 27 Dec 2026 14:13:48 +0800
Message-ID: <862a5f81e3715a3e909cd5cec4132f5fcf9333a2.1798352028.git.quchaosheng000406@163.com>
In-Reply-To: <cover.1798352028.git.quchaosheng000406@163.com>
References: <cover.1798352028.git.quchaosheng000406@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAH7o_ErDBrUhv4OA--.38621S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr4rCF15tF1DAFy7AF4UCFg_yoW3Krc_Wr
	4kZrsrAanrKrn5K3W8Cw43Zry0yr1UZF18Zrn2qry3K3yxtr45CFyv9r93Grn8GrsFgFZ8
	Gr9rtw1kuw1qgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1O6pJUUUUU==
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC4wVDuGswrMXUJwAA3c

can327_ldisc_open() sets tty->disc_data before register_candev(). If
registration fails, free_candev() frees the net_device and the can327
structure, leaving tty->disc_data dangling.

Keep the ldisc/netdev ordering and clear the pointer in the failure path
instead.

Assisted-by: LLM
Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>
---
 drivers/net/can/can327.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/can327.c b/drivers/net/can/can327.c
index 90f5e35f3c8f..c8519e2259b0 100644
--- a/drivers/net/can/can327.c
+++ b/drivers/net/can/can327.c
@@ -1042,6 +1042,7 @@ static int can327_ldisc_open(struct tty_struct *tty)
 	/* Let 'er rip */
 	err = register_candev(elm->dev);
 	if (err) {
+		tty->disc_data = NULL;
 		free_candev(elm->dev);
 		return err;
 	}
-- 
2.43.0


