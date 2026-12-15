Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333478;
	b=S9DVmPicsY3npAQSGy8NjPJEQ8+DEfBop+RFFmmIyy7IS9Lz7PyIHsFEZbIvMpXNi92R
	 XYot6Fa+LQxLUqL9qELIHCvrfeXhutKL6dLHgrzzSEbZkyKS9F6fvq1t+PQql4YXGQVJ+
	 ilRLCNutF69b7sc8kJUQFbc7ZHUKh1YAnHqNN8izcho3JAk0Kgy4Cxgsd2S8WjEFTJ4Bu
	 3LI1tQf29gQCNnA9F/bVSP+COM8sXG863xpIBwq2jwZORpj5InKarZ1pTgE3+QUOKnrf5
	 4RItv+YpJ0hELeyrcd1G6hUITTzv3Dpeig4+iWPF2sifpEcCQblGRrAkc+votZXP/gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333478;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0l51XbfRniSixn81XWx95l6v+LFbzdJiVq8/FSSnHbw=;
	b=MFA++E1R1ytBLpCZj+1PjHeaq1D2lkY9EB1zvAqijVoThf8tKaFMmH5v3XWl+DQcTgf+
	 Se6rEqQfc3+8NbAxoZGwqTle5/416B/nz4YqZv3oybcZtg7aPmhWbZmcfDzW2xwXy619U
	 xWYZuv6JUXCWXR6vTSX5SZ9gUd0csIV1S4EkncD098G2Bx7LCF3lTmnIhC6BRSoeLbiOK
	 mvRitTXPj3uicmM3K96wc6ACgDOF44Jnnv5Qyc7F87PzJNxm4K64Qjb1hnoLjjOia/Y2O
	 hXd4y5D7yKqarW18Ed52T14cvHSiZ4znVUW2Oso47GaSDKDVU/uIij3BKA90GlpuYOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LeAmktul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF843606A322;
	Tue, 15 Dec 2026 11:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF843606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LeAmktul
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1DA962021DB;
	Tue, 15 Dec 2026 12:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0l51XbfRniSixn81XWx95l6v+LFbzdJiVq8/FSSnHbw=;
	b=LeAmktulYrigAmOUX1zRwF/35v29hfkQNSWggPBmuEreVWvdeSQkqf89YoLQaQ7kou9VmU
	ipsIcH426Mtw2gWTupBoQlK5GFcLr7znoV1C+IqTuPLRKSP5JcW0ZkETuNigHS4kgp+doi
	EZjGQTqpeWo3msqh0VBFcvY0Tz4gXqcfrgKxv3MwQPTwLxGD2I7LHaJlkO2W64Sbb76eVS
	xMaSxIXPgxnaMnPJtB24JS25kwt3IDxQfTODRuXnTOtl+koMP4X72ICJtXApGb9vkJ0ZzJ
	wBeY5jbqw/BO27I+70FNo58eNgSbIJJIkW6kFnI62cIioi+mQDT6qnnWie3aTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0l51XbfRniSixn81XWx95l6v+LFbzdJiVq8/FSSnHbw=;
	b=crm/JtVkHu2kuFCkAlurqihj1fapEbn0irb2aiq3lwZd+s9Ho+OjjnNc/DR04Ab+mqmiHC
	xthjj/OfE8nFtvPqM6jx44rDOrurCP12DrJxgR5EtaiFEklnQfhOLd4ha6vetMaUYEOvw5
	1OEzthFNuHgWBAWr4J6PJXYcpQrF3l5Ydr64tanzgFbuRSaL69XLcaazX9jjrGyCCYLBti
	+s+rg5lgfE8a2vGUFHVYYywf2MVhKUbLFUu/SULshGHeU3DoQXcFpO2nk5eY5fYsoMuDX7
	YfoJ21EngogqOK53GbMOX7qQRQspMNwMMQXB6gkp9vOP5hye5kCzbcqg6zIp1Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=EvlPFS3LnwgkxMA5p+EdH3l93x7G7agYFV3VlOPQKT0whIK2MB/eq2wvRE0lYYY9tzz847
	CRoc3RS5pV9RkGwunpBERfulbTd/HIsrInVV9Fj5+cWonY1VIaiUI1tWS4sbe4lP5RBodk
	MEP/wnrWoDct7O/aNSXYqKWUxso1UhIYBrQ8CadCOjjBoUH4eXLIlP0knnhejVtD4fnnL/
	FM6xBR9Q/WmpPeWoe0D3zO+5AwXE5v4ZPhSIjKZGDJuBCItlpxA68qimFu9LqLvu8xdgQM
	gH37yVJb1JXgHveTSP8mP4+7VEFGrNbWMKIj08Hw+vKZG+jmJtr4G7PwdV8l/w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:41 +0100
Subject: [PATCH can-next v3 3/7] can: gs_usb: gs_usb_probe(): cleanup new
 CAN channel handling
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-3-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1507; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=KXeh68tQlcwd6b8UJMlEKASgkIKK9YwR9JMfXe7DbTU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLyr1/bEzIArTXrin6Jj+XP2ePIZHLtgM+GQdvHJm
 KMnGJPrO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRg1kM/7RSXRsm6R9kilhx
 n0G99ljziz1sHzRXzVf1tVppcPxG/hxGhnU6nozybi1X8k+8zgzNT1eNnvzk1rd9jpPeLe23Wbf
 tOx8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve the code's readability, replace parent->canch[i] in the function
with dev.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 1afd7da18b4a..99780208e449 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1719,21 +1719,21 @@ static int gs_usb_probe(struct usb_interface *intf,
 			goto out_gs_destroy_candev;
 		}
 		parent->canch[i] = dev;
-		parent->canch[i]->parent = parent;
+		dev->parent = parent;
 
-		if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 			hw_ts_supported = true;
 
 		/* set RX packet size based on FD and if hardware
 		 * timestamps are supported.
 		 */
-		if (parent->canch[i]->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, canfd_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, canfd, 1);
 		} else {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, classic_can_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, classic_can, 1);

-- 
2.53.0

