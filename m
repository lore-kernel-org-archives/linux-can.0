Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589248;
	b=E+qgDk19VTp7NQs+1QsoHnqxIxc82LTn+LnkITbxFV2qvOSo7BmkJN2VsPhK9cwuKXqe
	 b2Qwt/Kt+K607DGAUIXnj113rZIbL7ERszeKl2s/bU/9Tn2fZDbkdzvSsuZQbY9i+0MEe
	 QEhprLlRate3ntYCM8vmvTJh90+s6JhZ1BBy54ENRDKKvK533pLFvFKoJkmGYeKHYluqu
	 y9dLOZY7GFTvlp4w0XDQ2FdWFxIvkaq20oEHVTDqeZBS6IFz2//0RZKTpDXkOajH2kilw
	 9BHsI74Ewf9da2nwxyKQ+yCaINebCu/8AvZrfLwZR/2YC+cv5MCX5Fd2LwbMLaqe06A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589248;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XwNRY9rQPeokRZ7duDQFczVZ3KSjd6cROcNMFPmAhfg=;
	b=azwIIFG4X435Pv1a9utbWf7MMw9OqR9ZHn1RzZSTrhNI0UyqWE8TNLBzVODBXN+YhTIH
	 1TOz/uY/vhswYNWIMBrwXTKt4vKkIVwpuRFnnRp1QARCrPCHHjT1XcKRBRJDdlH6flTNU
	 S7ICkLZZJ9SRJdcT/GWFn9DQoH2eSkLN2zilQBh/X0l/3skg+XSBOME4Kq2uZrY0ppICF
	 7FPgTRgoXqO0imqHVkrfqnGqeIfvqQg3IZiTxDQSx4Od64YqTQLJ6XDEuR4nRD2EXn6hj
	 EAcCnOPNfL5JPudf//4eiH52V5PfFCGiusON+MsOcW2eH0OAxRVJV5Tc4zC8TSthHQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hIsPIwtW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A915A606A68D;
	Fri, 18 Dec 2026 10:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A915A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hIsPIwtW
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 81918205C9C;
	Fri, 18 Dec 2026 11:20:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589242;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XwNRY9rQPeokRZ7duDQFczVZ3KSjd6cROcNMFPmAhfg=;
	b=hIsPIwtW5aGz3wOwkEdULi37wcMe5rz6q+FBeCMwMf46PlbpxOQVJSElksZbWMR9pq1/1t
	DvGo69h0tYXT0NuacwfBXucCf+3aedmiOdfmKkXTjezLdiepVADVrpjw/2FdefykkSSlUz
	vrwv2CRMKEzv70OP1jc6xA+0CP8tlIHMcrFlOfhaHFO3lEYBLBkkP+PVLYP5gvICtrcCjJ
	Fg5wScFg4cxBy/OU76JcpNlzMMlWls3rXtvWImYd4hem85Iqvz3CkE54kYC98aQQ7IKjUg
	2gIWuBRZaFmalCYCaLvOcSi9cX1hwYUBi3wWQpyQutEHoJZSz3x+FCUaIFRrOw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589242; a=rsa-sha256;
	cv=none;
	b=M1TlU4PT/tUFafnd03Gp2QeeV6LrZ9qd1URAToaQTu3FUUcgRjlu7xmSbmXUHiTvw/z9oi
	bdwLlBlYgXnEQl/Wt2Vcfk9mrPLe9DDPy9RHByOHZylyylXKwIRmJ+0dXqC/OPPba5N+h3
	GXMZ8a0+wtnbK9C8BvDPbp4db4RVF2rsWmlZPogzw5Lu8hkEYuIJ4CRKb/+6OEZiN9yukU
	xAJPKa5iXp0zEy999P500rVLtJwms04yjkVzoD5dGkNd/ryXuZr32QCmDV4QwEPGt1b+7q
	NG8V9+oZ3zFodfCtShZFIl8yfTAuj0l/Kz6BVtqVQ15tONPFshdEmUHeTQmbmQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589242;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XwNRY9rQPeokRZ7duDQFczVZ3KSjd6cROcNMFPmAhfg=;
	b=IOeMhXAefXDibe6GnBd0Q2nxBhBzzgHMRcxa80kgOjTg7pu5EgnEfztG9gxu4V0eAyonKV
	S7/IFKNBVNDtBP7kjcDzXp9o9nASsBDvmnQAWkm37BlQOR2c9XWHbej5M7xw1Odt777FXE
	/9KzZ0XXSKca45PC4RrHDkirPDMQ8OFaQ8MSzitaTDfzFZzWTRzwHC8Zuzp0wrhRTRvq3f
	xMAvTzBKID6n9Ae/RjwJgltfU4H1AUMR8uT2ho7l2edWe0e9G1yYMwNtWx7LkIrXNwaQfX
	8FdKoqsFX0OzrAG2dChyasMgYKDp9WHoUbYOUlpxBNW5N9Jv9a2H01Hpsw0HWw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Anton Olsson <anol@kvaser.com>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	Jimmy Assarsson <extja@kvaser.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 16/16] can: kvaser_usb: fix potential crash in probe
Date: Fri, 18 Dec 2026 11:02:28 +0100
Message-ID: <20261218102036.781628-17-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

From: Anton Olsson <anol@kvaser.com>

The leaf driver does not return any errors when no clock configuration
can be found, and instead it emits a null-check warning. Add default
cases to return an error when no matching clock configuration can be
found.

Signed-off-by: Anton Olsson <anol@kvaser.com>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Link: https://lore.kernel.org/linux-can/20260828-sassy-ammonite-of-focus-b2f17c-mkl@pengutronix.de/T/#t
Reviewed-by: Jimmy Assarsson <extja@kvaser.com>
Tested-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Link: https://patch.msgid.link/20260902110611.2426535-1-anol@kvaser.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
index 472b5c6062ae..a417906652c0 100644
--- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
+++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
@@ -747,8 +747,8 @@ static int kvaser_usb_leaf_send_simple_cmd(const struct kvaser_usb *dev,
 	return rc;
 }
 
-static void kvaser_usb_leaf_get_software_info_leaf(struct kvaser_usb *dev,
-						   const struct leaf_cmd_softinfo *softinfo)
+static int kvaser_usb_leaf_get_software_info_leaf(struct kvaser_usb *dev,
+						  const struct leaf_cmd_softinfo *softinfo)
 {
 	u32 fw_version;
 	u32 sw_options = le32_to_cpu(softinfo->sw_options);
@@ -777,6 +777,8 @@ static void kvaser_usb_leaf_get_software_info_leaf(struct kvaser_usb *dev,
 		case KVASER_USB_LEAF_SWOPTION_FREQ_32_MHZ_CLK:
 			dev->cfg = &kvaser_usb_leaf_m32c_dev_cfg_32mhz;
 			break;
+		default:
+			return -ENODEV;
 		}
 	} else {
 		switch (sw_options & KVASER_USB_LEAF_SWOPTION_FREQ_MASK) {
@@ -789,8 +791,11 @@ static void kvaser_usb_leaf_get_software_info_leaf(struct kvaser_usb *dev,
 		case KVASER_USB_LEAF_SWOPTION_FREQ_32_MHZ_CLK:
 			dev->cfg = &kvaser_usb_leaf_imx_dev_cfg_32mhz;
 			break;
+		default:
+			return -ENODEV;
 		}
 	}
+	return 0;
 }
 
 static int kvaser_usb_leaf_get_software_info_inner(struct kvaser_usb *dev)
@@ -809,7 +814,9 @@ static int kvaser_usb_leaf_get_software_info_inner(struct kvaser_usb *dev)
 
 	switch (dev->driver_info->family) {
 	case KVASER_LEAF:
-		kvaser_usb_leaf_get_software_info_leaf(dev, &cmd.u.leaf.softinfo);
+		err = kvaser_usb_leaf_get_software_info_leaf(dev, &cmd.u.leaf.softinfo);
+		if (err)
+			return err;
 		break;
 	case KVASER_USBCAN:
 		fw_version = le32_to_cpu(cmd.u.usbcan.softinfo.fw_version);
-- 
2.53.0

