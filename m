Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030410;
	b=BeVHveGha+T1S7qkBIWV9ME8ZOCAJuWh7cWLUZ/CXmmR9cpN1Yllea9PdTGLrtGAS/9Y
	 dbwHzojMue9c6sjF0AwnVcGruBhK74QCOZyjsweWnuYU5vAO6ASu1Ye8KNlGj2zNvod+F
	 nkioQUWzNaR89EnE9d/ulo9m5xk/wa+h8nqHyvcV1kPSy0Tx5sTh+nKn/QCcO+iDZDoy6
	 VnDUwMQWq8Ic9hCjQSMFpftlHRzOAawhkpBsxiZndNE7OgwDN7dBpz9QsTPru4QPpHfQT
	 xa+e++vyP1ZTgBHwPmZ1V4vwyjxkbPSN0/Bv9DHwRG5jSchKnwO0K27WpjTHvpa3wbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030410;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uvoDeIeRPRFlJas4UakEecJ4Kz955Qi6Gngja0Px4Ds=;
	b=ETxnz5pAvAL/vPOmcdre4eVQ8jlZekdjqlmw4nkJMMFpoRmwaloa5kghT+n3mGzCI2qw
	 7VcxiskY79xyddLiDL67dx/pwokG9DWG1bKmjLow2OwhuTWDNFl8dbwAJR3FhakTuEIi/
	 fijY7La4UmKOyqx9yUpfKahRXkllTij/POni5A1zwaLirqJh8oICbJ42JT2cBhYP6oGqy
	 T7JBX0oIVnGprB+kL8MAqXk8RBCNxq8Zt6DT2pW8GXYJH23DAat0tdW13P0H0+EhEeQky
	 91wxKUA02RVUQo4kS/eXmyeo88eZ0NFGjtDBb6p/pcqO8nj7uv4cyA0PZopACC76cTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RqhiHGjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFF7606A691;
	Mon, 30 Nov 2026 09:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFF7606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RqhiHGjv
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 52684205AFF;
	Mon, 30 Nov 2026 10:20:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uvoDeIeRPRFlJas4UakEecJ4Kz955Qi6Gngja0Px4Ds=;
	b=RqhiHGjvHCPZ6BhlTkM8mjgSOGbYfHJ9XUD3BTfiJPcuRXyuR4kM4CXAGRCKmSv/MNFtDR
	WHX6zVxe7vK1Ef+nWyiKQ5kbdNCa58Ntif6cS6mvdKKdJdXHWRMlmUTJn/vhl2mnyCC4M4
	GiQp9FkN6HxYaJUtC/1Sz3Z39NOnVoNMXdYp5XdMB3NiVAMKxxgn3HJym9oGrzX86M3NgZ
	QleS2W/ERnO0ZSIA/KvPJI8ViLSbCdT868R/t0qbpH+JBfnvweMtqHWYZ8PVM4JJ+o5Cnk
	MHizYT10QTFa92TWj+W2wv+Rp2xnBZ/ED/MEDQEhamrc3h+2cu1mWVNEjYT73A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uvoDeIeRPRFlJas4UakEecJ4Kz955Qi6Gngja0Px4Ds=;
	b=Mez2pTnsgColtea14+9fUlD9xMIgV9JIuvOg4KLxK5G9p8YWXGwPlIHtIeew9mMMDaE7bn
	p8YcVr5LganI3F94aZujDErPvdYb1KWfoLRTB27bXK1uE1pDlKzCTgz53aBC+f+Zl6mXJt
	diNvpEuZ8IlGf1ss1wUhGbFr6rFBcZaVrl6LQxOurXrc1r9RgZJY9F5/H0L6jzzJqyZ0X+
	MVYOkcIAkFoiCIqOfrDGGA1JsylDes0Q/jM5nRIhrKRCtJgHBSxwSugb0xdMaoecI2x2E1
	4Tqa7DybhZVubTLLP5Yjk/sIGT3qQYRqfN9YVQ8LX5jVFyDcXwNt9EeulHxdVg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030406; a=rsa-sha256;
	cv=none;
	b=ECFHOnzryz6R9hujJCNCmJw/GY6+b5SVxI9kTvd5rrnWbMM819BDlsmQqb7HvOZEVkuafv
	GIk8S1LuAbZUWNfPH0cc3xNb/jwbMYHU3DilJwb/Qt/vLC8PQoPBLJG6DDwhHDZybv98rz
	2XxuThrvdyB38dTDY2m52oRM21Rllg4gzpKayiuvQyNN4loIn+Gyb6pTKLTzQgHhx5tUgs
	82bvXuL2LkPOjlq/8hIHNlmfOzHEr+NS4yV2xhZLTAYKVR9kBtOWOQeh3kACkFmMLKgZAo
	2B+OU2mNp/8I0isB3yGSgqWSbGuc6McP1Q5+vh5u8sKZlFYM+wm7b3vdswXQxA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 6/9] can: gs_usb: add support for context analysis
Date: Mon, 30 Nov 2026 10:15:32 +0100
Message-ID: <20261130092003.1946901-7-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

Enable context analysis for the gs_usb driver.

Tag the hardware timestamp counter infrastructure in struct gs_usb as
guarded by the tc_lock.

This has been tested on Debian testing with clang-23 and clang-24.

| Debian clang version 23.1.5 (2)
| Debian clang version 24.0.0 (++20261119065354+16721c9d8e82-1~exp1)

Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-6-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/Makefile | 2 ++
 drivers/net/can/usb/gs_usb.c | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/Makefile b/drivers/net/can/usb/Makefile
index fcafb1ac262e..b2e1539f1d52 100644
--- a/drivers/net/can/usb/Makefile
+++ b/drivers/net/can/usb/Makefile
@@ -3,6 +3,8 @@
 #  Makefile for the Linux Controller Area Network USB drivers.
 #
 
+CONTEXT_ANALYSIS_gs_usb.o := y
+
 obj-$(CONFIG_CAN_8DEV_USB) += usb_8dev.o
 obj-$(CONFIG_CAN_EMS_USB) += ems_usb.o
 obj-$(CONFIG_CAN_ESD_USB) += esd_usb.o
diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index ccdcb264c7f5..408ff40389e5 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -340,7 +340,7 @@ struct gs_usb {
 
 	/* time counter for hardware timestamps */
 	struct gs_usb_timer tc_active;
-	struct gs_usb_timer tc_snapshot;
+	struct gs_usb_timer tc_snapshot __guarded_by(&tc_lock);
 	seqlock_t tc_lock; /* seqlock to guard access tc_snapshot */
 	struct delayed_work timestamp;
 
-- 
2.53.0

