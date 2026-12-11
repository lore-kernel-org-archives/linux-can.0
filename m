Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997971;
	b=CxM+OiHFvN1zoZr7GVIEXo4y9veWyu2dvrpkNCX/yOklWdEGScZ6lHYSF+it/FdfEHfS
	 TYehL0wIS4AZGlCPaGLU/4luRE4agPyANf46AqxiXsCf6BVnokHwJNmZf0MqA4k7WQX9M
	 Pn/tRT5lsAni6nX1xuSgz+qS9neA26fBmXwlvXSF4hIaKaHymGzNWtTFW9h5rsji1zsTA
	 NYxs3extJRBEysj/rc/SWaHqVSgb5/UiRGpChIcEjJnX7CC1NRS7gQR5I1Z/dgaWiEiDn
	 vnf3n0ZmX5088Be8k0lMtrlCM/umUtdUw/lmGlodEt0jMQlu6Ap50hpN+bw98YUcQEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997971;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gfgVhbz4R23EJd3YBYCRHS2RInU3RMJOeDms5nHQRok=;
	b=rRPBY/ii9SEShUdAr4i1tpTkOy23+OIN3PkjLOPFSZLbGxynqpqYjjmz9cugKXQCvljd
	 /G7uDUo2rF3ZGRzG6MGbZtAb3yhLIcthPv9imBO3rFqAdrRzARNdj20sfQuXDVRk5l6he
	 +kUVwlDyoQ7X7MRUH0ifLg/LfKC2eDn4KvXAP+CJmHvCHC0AMaAtI+idiNhn5HPuZOvxg
	 b+kvr3QDHqim3a0pqfJb4CSSXZ25WGt3OJGihZmRAYAYL8rNer443EFMbC/KOkubZw/YF
	 AF4Nke+dxVieNQJqSBLh1qzoC57w993aDE9DCJrYrS7D3qxamcJZwfy90uyNV15ZH6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LO5Xy4Z1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE435606A68A;
	Fri, 11 Dec 2026 14:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE435606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LO5Xy4Z1
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 08A4F2019BD;
	Fri, 11 Dec 2026 15:06:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gfgVhbz4R23EJd3YBYCRHS2RInU3RMJOeDms5nHQRok=;
	b=LO5Xy4Z1CQBPcW6pNzwL7MBidZFHAQursrpZ8IFyszhaTzDuY2rjQtm2+Ibi8Bkjg1RCIQ
	2q9RUaulX46ViITmcP3myfL+b5rl3PEa4CJt2YTQW1TxrCwexb0b5Yu/Qc5cyNixPgb24o
	xxgue5ccXpPw7AsB5jGWeG0C2TflO+I8UCz0DNtVulVAvVNErG5C1nhGY281UxbuVgJgwJ
	Y/HjsSWiSCz6AMc+LeZ0XnXEL530WLtV9IB7sCoaCNJukDbI0i7bBCo15e+gMCkm1Nn/ax
	PhbaaX4EAVOfi7vRvy+wdrdnbom4oryA1m64X39u7+eMBR0uZHtsjgQ0BLg/+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gfgVhbz4R23EJd3YBYCRHS2RInU3RMJOeDms5nHQRok=;
	b=cbeG4U3qemQa81GxBXuJvyzxgTb6pcQwLi55nLYGvdxsaKQR5uVM3fqGO1dZHFCPWV434d
	T6e7c+XlzfqOKQF5QiLlFInGOKr7d0f3kztoswwhgH+1YMeaWwiJax/atkaf+L00OdjFCn
	ZRP67f16BjUkG6QoP/7ywFA+rHDW/hiT+qjx6MBq6Jbe+eFaeJTNb9Vrgmo6l5+gzpY2gg
	TbXWNjeYeQbMJud3aT7QQzxEFfXc/r9Zi1leZqeeJn/mVrcmj4q9gU418u0tIeGXAEEQNi
	IZixKhqIPA95NLf3oeEMsYRexrsnlQjlwx1bCLTyNznpNyow8P8wtNUDkNKQGQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997962; a=rsa-sha256;
	cv=none;
	b=SFa5fvoPaktmv6LmRj4H7nAU8l2UXjUsD1rXwt8LkOPU7m7Ue5dG/ePLMYdpn8M8K7twXO
	JsC0LbSFaioJ15ZVq+Bp/T0QIc8/pVyHB5BvAzwdpn6EtrYKUtbimx+H1Kf6xmCfiJalA1
	b920lG9UW5LhI6Ni7/W8xiYbAH7EqSyuQ2Hwl6BMwC2ku4Koj99MP6VRYbov/L0VqGq7vF
	MW3bp5MencltN2SQbLopBP6q43iep4reVZMeFxyJW9tLxwDFhciaQHCQruqGpspJfvNvmX
	hb+ds7z6895lOqscA1jt7RtEVPlBGgVioloXf7lPo5e0cJwuVOC3YtM9or42MA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:51 +0100
Subject: [PATCH can-next v3 5/8] can: gs_usb: gs_usb_state_get_by_hf():
 optionally print recived CAN error frames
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
Message-Id: <20261211-gs_usb-new-features-v3-5-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1687; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=3wmBKDHnK5nhpnNW90/2/dcFFmwAtutD4SmUy6r6M+E=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXZ+YNJx6/2cn6vPpe0vuRq2KPLrahYOAVYmFvWbB
 8LWLtJ/0FHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJKN9i+Gc0sfDTvlez5pzL
 jFRg2Rczt1BBS0d02cbXip5J4uFJcxkZGbZ2bRUNr05yTP5sYau/9mrUJYsHT9c8jFphfojzdc7
 JExwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The previous commit introduced gs_usb_state_get_by_hf() to parse the
current CAN error state from the received CAN error frame.

As there are several gs_usb compatible implementations which slightly
differ in their CAN state and CAN error frame handling. Add a netdev_dbg()
that prints the received CAN error frame for easier debugging.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 5099aec01ab5..1a932658f845 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -812,6 +812,20 @@ gs_usb_state_get_by_hf(const struct gs_can *dev, const struct gs_host_frame *hf,
 			tx_state = CAN_STATE_ERROR_ACTIVE;
 	}
 
+	const u8 tx_err = hf->classic_can->data[6];
+	const u8 rx_err = hf->classic_can->data[7];
+
+	netdev_dbg(dev->netdev, "host_frame: TX-state='%s/%u' RX-state='%s/%u' %s%s%s%s%s%s%s",
+		   can_get_state_str(tx_state), tx_err,
+		   can_get_state_str(rx_state), rx_err,
+		   hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF) ? "bus-off " : "",
+		   hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ? "restarted-after-bus-off " : "",
+		   err_crtl & CAN_ERR_CRTL_RX_PASSIVE ? "rx-error-passive " : "",
+		   err_crtl & CAN_ERR_CRTL_RX_WARNING ? "rx-error-warning " : "",
+		   err_crtl & CAN_ERR_CRTL_TX_PASSIVE ? "tx-error-passive " : "",
+		   err_crtl & CAN_ERR_CRTL_TX_WARNING ? "tx-error-warning " : "",
+		   err_crtl & CAN_ERR_CRTL_ACTIVE ? "back-to-error-active " : "");
+
 	*tx_state_p = tx_state;
 	*rx_state_p = rx_state;
 }

-- 
2.53.0

