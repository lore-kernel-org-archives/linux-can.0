Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333480;
	b=ds5OJ4H0tuF1PtU5aEBY+XSakTkE4doEoGRd75cFeJSXHBdWtBPputbpCyZXYPic2fmv
	 j0Hs+wJcB0HVmsVcdibcx/f42mLWD2VHRf1SW3ovcUxI7sdldKCnZPrzCPMyTt0Ri0vMW
	 La+0vPzPoFUPxwHlrgf4mvvvwPnkf54FR1lKNC57lN+J+oUOBMo+dnlnvT720ktuuB/uT
	 HeLRltjir3jreZ40eT/NAK/XlITTqQndem5zWI/9qbaR44eSla8oDBlbH537mh/F88Y6a
	 JAMUayVXg4eP3dGZL8NUEJ8ib45Fetswzf+nxdePipSI/6+Flgc9WGAZ8pkIELy+NCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333480;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iSbNCvYj8PVvMKY7khmlTYzKy+C3HGZm7tb+m2/Pj00=;
	b=IjygqiT7d20NAKdXOpoBXMlMiDrSFeb0ub7jnXA7JEg2xJrTcYzY2KVOM3hXdio6mgyd
	 EW9L/hQ+N15fdXBIirtA+0Dw8oZxCInpbypMLAAFsdUh/uqcCtfCWtZkOWdoAUH1c2v63
	 RzQksiuri3gwcdbQ42UwI5Zbfoi9t+IqoqiONl6iOooyv2TRt70z0YEa86S+3fe2oziii
	 yUU13EP10GfT+0S6BWeDcM/AA2iHpricq3TBETDyE0spWoc0POLrcEsOOOGQUz/ECOVd1
	 hSefqH+t9LY8bRIhWgEVM+5vQbjNruiRnNWbeE1qTrk/7ep6lbg6vbIfkWquNNlG/vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FOtv23zO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804B8606A68B;
	Tue, 15 Dec 2026 11:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804B8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FOtv23zO
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C5AB4205C73;
	Tue, 15 Dec 2026 12:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iSbNCvYj8PVvMKY7khmlTYzKy+C3HGZm7tb+m2/Pj00=;
	b=FOtv23zOhvk50MUa5sLfX5WsFOkfg+n5XN45CGjjL6GqWWwjJaUhgDGYz9IjBB6sCjyMhZ
	3qYvxg6OvebA4Czy5RqY9G8eMYGRiQv8oCaOs60VlXyBuqmz7eGoWhc1XSGt51kSAE4kFA
	AGs1JaNTXVAnN+7HO12B4OXOPpJHHxgINbmd8/02qT1Qco2kqxCMn4OdzYgq6WJu1dCzTp
	ZkF8w4qhJ9Vy1rP2rC6BifddyMU1KFnlcTcP4EKtdM2QR790Oely3j0ZEXSQETppmg2g7p
	00nOc6vX0csnQfYTU9BPEnoi7dge3B3F+WXoY+xQwQt+YYpaSPBwZ0mTH6DdHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iSbNCvYj8PVvMKY7khmlTYzKy+C3HGZm7tb+m2/Pj00=;
	b=RPJ5rcnclqei3588G24rnReZ0BeV+amNAMuoFzUnwtCDLg5A+zhR6t5MSW5Aw6mOBpvfvn
	S0nW7D5ggzFOQw/pjtN9DGgN7XMCKtZAsN7nk7+CZGmiaxg9JZqDDiQrxKiSQYw44xZRwn
	TAdHUyYsmIBz/pa5EjmIlbkVESkp+H3ogueYGHMjX4kI6YTqxFGJjxamkMGxPsYhsbudor
	wuhitkvxbygjGrzwbxlPxmL/+7m37L5288NfOPNI9zaS0X3QeGIyp4L7PAk6Wb729Q1Wl2
	DslnYfwxOz/Eva4TkF6xEnIq+1JOc6yerbacS1zVv16NP5GFsVqZQl1bdpZmZA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=VNLKImF5/CgHlg41soRLxkTujBjbBkIUH1LgLjnQeKwRuAGaUMmbKiZxOwuCBIT1A+6Thp
	REr6oYMLx4NWMofHzsI3IkpvaBeRuT37ryxi3ZaAd5GtV+gpKvV/fU8HosdkcB3EaE556z
	qqz4luv0r08NVgs+RRUSFgwNj4CexV5zZW5COthsSLX41iEioqeFru7GexRq2mwxJjux6B
	7/2B6DbfC/PXPrNWDeQKkzpsZ81EEmYpHEnVgrx5lUBvKMDoeUIBSO0YJz4q9MzorKoxPa
	pd7cjRXcM9ZfIqy1YC7H++tvi9IL4PbY9/qRs7UoArYKEaSetCIn/ofhOj9oQQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:45 +0100
Subject: [PATCH can-next v3 7/7] can: gs_usb:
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-7-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=806; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=d//Z++tPEMBSdqMeCgXvwqFEh+TTZi65CrVqSPanU9s=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVHx4/jTTzuh3MXK8XoLumeWzPt/5Gnum22qCtPayT
 1PNbr9d11HKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJ1NsyMqyrUwgITRV4UrRy
 yslp1vt6DsQc0GRZXcfyzPD80X5N3m6G//m7+quTlRhtnyXtDwqX8D5x8avUjbogzpRdf6N42Cb
 u4AEA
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
index 9f27006e4634..2561bb0fb8fa 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -859,7 +859,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
-		cf->len = CAN_ERR_DLC;
 		cf->data[1] = CAN_ERR_CRTL_RX_OVERFLOW;
 
 		gs_usb_rx_offload(dev, skb, hf);

-- 
2.53.0

