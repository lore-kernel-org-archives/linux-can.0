Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760828;
	b=ccvEzci68JatbWpknBGyCU5tVHDCJjRVMGIyESVy0At9O+9oZjmipcjkdAhWiVqTs1rQ
	 qJt0Q4a2h+BSWbI8Ly5ITf6+2l76AbiizFLLGF2EU5IMTuC89Wcx3x9v40ArcQ8WZJrlA
	 068wQTi4ayz4JyHJ9EjQ7+2aQQf+gQPVC8GusNHD+X7fIQREr3ycGOXdUj4FKTMI/b4x5
	 lMtpxcRaWSnEkpoTXwm7WOUAzVD0E5ltpYi3aeGzNW16i2RkmdkO2Gxwtv818rUrh6vET
	 mZBqVfUL5quKCLpwxwdw9YoYe/LhcSanqmYYZpcT/vFm3VAcJTriSj+EpNIobGIhfjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760828;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jNlY1c1cRIe2rUXT+NHh6w01vwKaAPRT6rueSkLErUQ=;
	b=ydcz7C1v6zO3jZmY5StmLBHRB4eiNkq3EZwVsIcvfGfA75JnPFjusFFyQl8S/p4di2T6
	 fcwdtjG+xAWCezQu2jCyJUGNEJDp/R3Gqz2FQ+KSwJtGbyRZXtVG6YUbBFNC+P1Q36L81
	 CJs1Is2y9BQTx6Cg/TCIN3XNoS0twVjxJ1EEDsLdB2LO2cZiuR+dnO1KHQirAiiCYGb9R
	 JrbS52oXBE5FcThME3Fa9KVibrfzl7RcZTGSeaOenuP4j+VUpKKys2Lp6jj1ERDDnwKF6
	 //9HLTAULWoOB/yxybG13CE87qG3MU2SK0VncExT0og4oCvniaAM6JOrH0UB5dF5cVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OXD1rQY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2D2606A32D;
	Tue,  8 Dec 2026 20:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OXD1rQY+
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E8F5D201B5A;
	Tue, 08 Dec 2026 21:13:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760822;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jNlY1c1cRIe2rUXT+NHh6w01vwKaAPRT6rueSkLErUQ=;
	b=OXD1rQY+KB2vfV7fDy1IJ3ui6rmWwPwIWEh8oT3v18Qn6xjEHycLY+Tgd1BxWMMhfNuDUA
	WOw1kg0BAU1wftty4VnfCu0HqQdnvevXWoQeR4y9Wi/gsIObdceIeb8uTAPz0mI0+WtqDJ
	2gXE1zyMWHXk9hYffKjVSbmHkPFvPBLTg197x2WJQijoHQumvGTEOnl4P/i9gFoGhdFJth
	2lJ3yJFJqmVvXsCLYEn6XQ0XcMdgYRgJkoMCdApP24qPb5VKy2mD57ka57XTq2onI/ZUmq
	0Fq+ZLNs9WD+n96nhpNAPBS5ySJCA5OSCQhzgv0AGo3/z0xKCWBl+erxRsCXLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760822;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jNlY1c1cRIe2rUXT+NHh6w01vwKaAPRT6rueSkLErUQ=;
	b=C7JhN3wQm6QRxIhhcpT/It8bKkrkZ02AOSVz4tk3glB1/1f6GcynhCf2X8b0l7Y7VLEac2
	I1wT5LokpdlRgzpR/6V5V9mMGAT5j10c/Ezrp3BYjZ73pdX5LGpjSNNkpYcj7HZtGwDQ4x
	OyGfwsDZeDLh1OfzdPehEbzzBxxYxHYCFC1EqpNVLUNEWLoO6ygCugiVXMjIM5goeJh9Rb
	IJpcnNIGNQTbg02QWbfGO0lmx5JWeah1zal8pI0/jbddT5ghxxnVIeeR/arT35JEjjKPq7
	cagSGEZwS4Wf4x/Oxv87wkJqClONQUkxHfA9T0Wbw4wvfs89hDA+k/RHyQso5g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760822; a=rsa-sha256;
	cv=none;
	b=e7Aob5pq1OVM6ij2xc5cjm0edGxI6bffHlXF2HBWpd6o+/clyg55UrDHoLfNwrBVTaDN5X
	XbpP+0ES6RYoSdXeqMx3LGaROeNFs1BElT0Qd8w8dWMFRYCQ9IyR6X7TCHGkYy/x4eVSnK
	TDxkbByG/2am0LPek/ha82PypqE9EmRCswUiGL0jQArMm1T+bwgDq2qYmXtJD7tSmVhdJh
	LaEMxx3gg3Rvu3E5Qh+HP6l63jdZgR2k3xMH2RcmVD6fyUtS7B3TOB+K73yPAKrmKUNz2G
	yRvSyaG1zz8Fn1Bdu1pHTp+IWGVzT/naK6iLlwsyYHMeA/8uKcqF+FgRfImh+Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:06 +0100
Subject: [PATCH can-next v2 7/7] can: gs_usb:
 gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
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
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-7-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=806; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=fmHLATrqYzTMUspXSR7kuFSNuXNe40ANrJZScTiL7go=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLkrx+/x9CnTZMXk5CKj5tjqjTn7fk1/v/3TvfjDT
 C+Oac850lHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJhOxj+B9uLc/PYv9MO8Pv
 Utmsf6H7m82O5plkp3rJ5b3M/m8ersDI8PKRaelZ87Y2odUu+dO3zF5dYHNpx4GMF4tUp1xd8eP
 qGWYA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

There's no need to assign CAN_ERR_DLC to the length of CAN error frames
allocated with alloc_can_err_skb(), this function already sets the length.

Remove unneeded assignment of the CAN error frame's len.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 72b2fbfb659f..18d154d97816 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -867,7 +867,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
-		cf->len = CAN_ERR_DLC;
 		cf->data[1] = CAN_ERR_CRTL_RX_OVERFLOW;
 
 		gs_usb_rx_offload(dev, skb, hf);

-- 
2.53.0

