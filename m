Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025830;
	b=jPN5uWU6Tt5nQQVYblTuPXKJbczIVxbnrL23IPHK7F82ULIosEfhj2+pqSOGZ1dNJci4
	 zLgHiKUiTruYG6VQUDi9vk9rBI9l/aTSYEGHHOwBPRqyct2WoL26Os2LAJ6kSR9BtDCdK
	 Mj5j4rBg6kLDYL/v8c6Sp9GwM739bkIiXngSJHMuLwqaOm0sSeH4FmOJTIwgmADEWn4F2
	 HfkWqtTupspuf5s+ZGtfePe0xsFiI13UEVCKxVy0bojQLkGuQvZCvNZ2UGAoz07uOZ/TL
	 aqRhZdaNYkrApqrhNjZQIdSeAD/6l7WWEk1cm+NzCp2Hq+i1Ogw6Sj+TIidw53GaeAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025830;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XAmyNfwWZyRKojiTC8Q+KWhkFgGKL1z/XrB1mh20KAM=;
	b=Qc4ZV16SNxbLGnQ1Ek+axqixZ9yXoENuH8b1bKWEqqewfzDdDjMH8NjBJNBpktebxcnq
	 E4w9hRIOwLsts1vbsSjRUT8+89fBXEL8V5HXAHHt8dys7ARjweqA6KMBlmESDBDVHVCRG
	 grRRGaPZNPEvzLyT1G+XGJez8Fp9hk+5MoBv+wfCU4t+UIWpMGR/6a6kXiNTAQXp8oKk+
	 HlznI+lKzUu9aT1nJhvoldd4qKRG3VhU/NsUNqhn+a5195NK0k0VMUGCf/oa0EKiupKEF
	 aq7tRbAhkD1v4YZOtg6Cpr1ThvW4BDi0xuqEGesLAquz3bB/1EdManU4lorUuqaF9jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="UT/XaoBV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FA1606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FA1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UT/XaoBV
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 46467205AC8;
	Mon, 30 Nov 2026 09:03:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XAmyNfwWZyRKojiTC8Q+KWhkFgGKL1z/XrB1mh20KAM=;
	b=UT/XaoBVDHkFtNpVRAKt3nKX0U1XGhx06uJ33B2TvULl0fKfZOv9GqcFl6eLdpeuJzStcz
	X9021KD0loKhRvH6oAlq4P2fn7pC6c7tZgJ3H6hvtF4xejaX68J9LvDNzreXC0eEJ1oHvk
	si45bPl0MCQ4pX0LBIzR7m7na7F+J9eZ5A5qrDQC6FMytU/seWnYihy/h556VbbSsMu/nm
	dBV1HLA4XHoW6uQ45o0lIHC+RZbbgV6p4O2Rz94TbKiN0IaR3aAP5xqX9FgRLmmhTE+jb6
	yTu3Vo6NzIKzrt5NR+5s4pEpr4SNGJf5dDrKzKq+Tr++3ppBzNc3LKRldutXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XAmyNfwWZyRKojiTC8Q+KWhkFgGKL1z/XrB1mh20KAM=;
	b=JttxMvazLb46vpz0zH9sgU4/sLynlWUCcKiBDzP9wTAHqiMh89apMct2dVk8whNIDh1dWh
	c/I9AO8Ixl6o0hVa5xAqZdHhNoNFIGGTyxqjg6LQ/MoORLEzzcOrbbsw9nX5u2pHNuhcIT
	ukDdeIJgicxYuwr+cearfdNTnTGnCsKs+rI7Y0DtozgzLEeIoBSGWO6D8eV3UsuHcdRAfI
	/5CGIvDpBAKi0u/0wl+G0HFTWxxVbM4oJj9OeiIB6cox8lOVE6Qmpc2JG048LmbjqOwtDr
	4eubry1StViZ6D7FOsCI9cq5jL/heKBNrczjiEaxEgn6AN5+CXTERy5z4kjW9g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025826; a=rsa-sha256;
	cv=none;
	b=LylXI6K2BcdofXvXp+NVFGJUq9Xk2nAkVAtvZaMR7QeB0kYlqZpI+OI8E9f3Dj/Rb4AkaX
	Z6UC1KZReEHLBFEcB5rLrzkugxxXLYr7euf63Eg3yRz/st3odq2J1dtk1/gcoZBGc+Ilzy
	bvihQOoP9Xu1o+m58eevLrNJlbqVu2fT1j21Ox9WiCTwIWGXhxFVaE20jIiF95d+EW27Uq
	+8GOJDtriSidQfb6AOlTR/Hm3+AIHSfsGHXYhb0FDyXx0q6lp4LrU3qd48DquHdjzfKSfq
	BNfQeAlP7GzSS/It/NVSOKo40hPnMRWwkiFjbdppEgGkls2VIVIJjLnY4EnIpQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:37 +0100
Subject: [PATCH can-next v12 8/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print
 re-submit info messages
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
Message-Id: <20261130-gs_usb-fixes-v12-8-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1934; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=lUDh8nF1BUTrhS1HICHJ4Eu7FrxFA3sKX+IsUoC1ANQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b17dYKnrtPf67mKWxqX//+k/qqmwUUu+tyP/W1fG
 XR7PGcXdZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiLHsZ/imY/j8gXnP6/9/l
 Tr3+THKFe2y37DLb9ELISNlmTntu0WyGv7Iibit61NlM13sJ3Fjx3zTGNfjF3Vjr1Pn8PVnGsQH
 CnAA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If an URB is retransmitted (due to an error) before the network device can
be identified, and if this retransmission fails, netdev_info() operates
with a NULL pointer for the network device. Although this does not cause a
system crash, it does not provide any information about which device is
affected.

Replace net_ratelimit and netdev_info() with dev_info_ratelimited() to
output the affected USB device.

While there, remove the NULL pointer initialization for netdev, as it's not
longer needed.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260729102802.505168-1-mkl@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 2b23246fb8eb..10769296c6e0 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -633,11 +633,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
 	struct gs_can *dev;
-	struct net_device *netdev = NULL;
 	int rc;
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
 	unsigned int minimum_length, data_length;
+	struct net_device *netdev;
 	struct gs_tx_context *txc;
 	struct can_frame *cf;
 	struct canfd_frame *cfd;
@@ -797,9 +797,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);
 		}
-	} else if (rc != -ESHUTDOWN && net_ratelimit()) {
-		netdev_info(netdev, "failed to re-submit IN URB: %pe\n",
-			    ERR_PTR(rc));
+	} else if (rc != -ESHUTDOWN) {
+		dev_info_ratelimited(&parent->udev->dev,
+				     "failed to re-submit IN URB: %pe\n",
+				     ERR_PTR(rc));
 	}
 }
 

-- 
2.53.0

