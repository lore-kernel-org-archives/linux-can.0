Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765527;
	b=m3xCob+d6PKyNz4SFg+ue96JD5/UweMNQtFnwY4CgHdpHCoM1C/SHY7AlnoJhQvhEcIW
	 v7jCzF3EIrP1PqTr5CJxRKr6MpcmOQ/6e9tcynDtF+rKmpT+6wM28sS8MjmiCs1+PhGp6
	 rm4+Gu5zyK/yAMqPF4+mCKMoWmxkIShbbhITR+XxE5ojPkz+83kzCyRouwjfLEoXZLLVq
	 6q8tOwH7bfbWCyFvr2WJVcWzsn7nmNdu1HieJk6kcwOu/SJfHlr/fRgx28U5F1+WwThBs
	 eYBEaTpvm9iQwCZQ9NrsOhdfrYyZe1LlscLa7E4lxjhH720DazHpw6CcjhHTXZ+HfVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765527;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=K4ww0DKwLzp9F951sBrXcpa9WAZtFq7pRtiJg9QEu7k=;
	b=K/bY6SaWfjkVWn2bHfmSMZchzmoXVTb7jVP8e6z8lQ7mEGKtOO7QdTfjzClIQIHodDtT
	 MqcpFAB6HY0GzJJQvXalnHHeztOxFSQ636Bnc9msQDTwBeZN52P58Ks8y2+euXFenQzMl
	 LgyrwmCZkbc7QMdPRUP2gNd2sL8K24IWHchoiLQpxA3CNj/NzojJUEO4bbSeS7G/SW5DV
	 S8hnIzuMHQawEPACpzF3Oj8cHFIONbaPuwloixgZ3jb4jAslHhmr35lEH5lr+pS6U9xiT
	 Ym5B8XpgQ54BhsM4QdezpIP27IzH8IUTBRNlGA9QA8htJegfdNF1KkPJyzJIpu/kSpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IgHTQegr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8577D606A33F;
	Tue,  8 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8577D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IgHTQegr
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E6BB320191B;
	Tue, 08 Dec 2026 22:32:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K4ww0DKwLzp9F951sBrXcpa9WAZtFq7pRtiJg9QEu7k=;
	b=IgHTQegrY2bOBaGv25CLc9B1FW5+rD2PiA4pMynneRXSSAhDVDtGb0hV2oqwSRcRwx4QLd
	LERRT7WmyPibYONIdbWmSyTwXWU0k6QqWwnbCaPOsCW7CMxZoyoAvA8HcWxvuAgE8nKfdQ
	P5cxsdL+gJmhzbAPtOlQKWPNX6Y8nVF/9C4fmEk2e6d/KtrXGvrGVdneQfLUbLF6rn7Mh2
	Y398SHciormQnV71QlQYAYEc4Tj6e0tQRsunN9hEYSl9wMq7nZywqot7z92g4khyjfU8av
	lzfv3lbFTKTP4j7RxRkO4vbXBUzzqywC9GvsfRWSndkp5qgFDLYzDtIKpOdZlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K4ww0DKwLzp9F951sBrXcpa9WAZtFq7pRtiJg9QEu7k=;
	b=C/vybdnXnbY4sTf+VlwXoQ25NHrkvifeDWFkYN85xJFji6sp5NRxnOWUwFHdIfKSkEN/fV
	4U/6gu+NGnria3hUq5THlq0XI/vPIYMJo+d4xaBG39v5GGzT79VxzfH9ereo+eGXsRtY8u
	RslKnuDneJgoROuB6Y37Vkpx3NdkIa/P5orskPxSyN21BZGNihLfV//7N51fHcq9vxtDKT
	ZkICIM+r9McH6hL5Uf46kPQu25nlTftNKG5X8pnwJ1X1b8hZoFLrE0GHiDHcZM4vtCKTyP
	kGdBaW6S+ZrnV+YDCftDt8WCSHL8UheVLyPvml6nZOsYiSK22YDkVqRkKI0Cag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765521; a=rsa-sha256;
	cv=none;
	b=Owybs5CzEmBauyM8lNlTZtc88jFqaiv3qNE4sgQGcfdZYCvyIfdnDsGmFr3J9n91WpUDRz
	f7bYuL7jOGNpb9KAWHwZ9vOAlGSd7Co8cgdmYT08yT4nQX+UBw4agWErdwOSbCMvaudspo
	K8pH9zppi1yB+VpYrHlWoi1TE9nUsRyjafxrxNDUxglZ0+Kc76bLjI7/3y37jFIp4SW/Qj
	gPvVNJIPqNfBGGNgl0pBUy1liN8MZnw4bS6oIN71lLvSx6Hv/e7IHQJb3KLazBxJhweKKv
	4OkdtvUJwz+MjmxtakOyzS4vMVC+r6v/pxHIbHU3JBaAVFDfI/DqOTo92gRKJg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:34 +0100
Subject: [PATCH can-next v2 4/7] can: gs_usb: gs_usb_state_get_by_hf():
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
Message-Id: <20261208-gs_usb-new-features-v2-4-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1733; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=A5N9RNgOnN2uIS+2vOndqcgk2vOQUb6vDJLU9jC8ZeY=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKLeWuz3x3OWzl20WZNyYx3CsZLVbwrvDwfrWzGIHW
 /X3NZn1dpSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiQW2MDF1HpLZN4W78pjyF
 59T37MWihlc0Tqu7b/+orNtXtfHM+RmMDB8PvZt0v3Hbm0cv4l8JP5ecsNq0Q7GTK7nqzet5+ZI
 KG5kB
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The previous commit introduced gs_usb_state_get_by_hf() to parse the
current CAN error state from the received CAN error frame.

As there are several gs_usb compatible implementations which slightly
differ in their CAN state and CAN error frame handling. Add a netdev_dbg()
that prints the received CAN error frame for easier debugging.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 36c5025b3c5f..0abe0cc65118 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -799,6 +799,21 @@ gs_usb_state_get_by_hf(const struct gs_can *dev, const struct gs_host_frame *hf,
 			else
 				tx_state = CAN_STATE_ERROR_ACTIVE;
 		}
+
+		const u8 tx_err = hf->classic_can->data[6];
+		const u8 rx_err = hf->classic_can->data[7];
+
+		netdev_dbg(dev->netdev, "host_frame: TX-state='%s/%u' RX-state='%s/%u' %s%s%s%s%s%s%s",
+			   can_get_state_str(tx_state), tx_err,
+			   can_get_state_str(rx_state), rx_err,
+			   hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF) ? "bus-off " : "",
+			   hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ?
+			   "restarted-after-bus-off " : "",
+			   err_crtl & CAN_ERR_CRTL_RX_PASSIVE ? "rx-error-passive " : "",
+			   err_crtl & CAN_ERR_CRTL_RX_WARNING ? "rx-error-warning " : "",
+			   err_crtl & CAN_ERR_CRTL_TX_PASSIVE ? "tx-error-passive " : "",
+			   err_crtl & CAN_ERR_CRTL_TX_WARNING ? "tx-error-warning " : "",
+			   err_crtl & CAN_ERR_CRTL_ACTIVE ? "back-to-error-active " : "");
 	} else {
 		tx_state = dev->can.state;
 		rx_state = dev->can.state;

-- 
2.53.0

