Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689331;
	b=hMgtli5L3Y3eYpa+Y72ErIwDIHdBgKaqMNJCUYxTA0ceaP19WWw66oL6xC5E8tp3wM1i
	 xMFAermBU1IcTjE4TdWtjsb7EY1f5N/988hJgupr+7Pf/nvhysJvsQRn6Bz0oYMNeMPtF
	 IXV8HrGUHGaWtE4K3BRUVlvOxjXQs8Z5Yuw/7h8gpRfd03OevBxgbDJ/2ck+7XcQJZcAv
	 J362HdjhoxqUIu/7Hs9ElHcOCWs5hSmdvywBugL31K+lhpTlNhM2xFDBFxHlb2dAz7LDo
	 UfRT6CPItAGm5GU+wW6g59IZ5Ijfyc70HezzgwxaSCtiQf0kfZiPzXZA9tXuETGDMOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689331;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2Vyop89AbI+7qV2wYUHUAjncIokLPWXr7qcK62R1028=;
	b=QjmhhYoqPi0QK/I9qHzHYB7+APKyMFZMJo6dRTFcTwQX2hiuYtKW60718nIxnaAPge62
	 Je8uSzv9gzSUpwswTIlc9ZaW36as3O4SDX9i9iqxkCfbgTHa/7f7lz6RGs/3DlwOhPnoh
	 NKwfV5XdhngGFf8+CYt1sMmn5AQMsricQDIwyOM4poKu5FNh2/MmSS1ZaxsjXqnj9BFRP
	 /sbJSA2N6O3Os2CFf0uFwKzoyfTucjn+/qa6sJtGTid9VHKpyO+bnYRnhkE6Go2r3nOVe
	 d50KuqCbZUR/k1MxEz8yI9rPl4lwjv5QpbsckCwpk+PeHafaudB21krTPEHJuPNQe+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XBjHXv+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F33B606A330
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F33B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XBjHXv+M
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AD42320077B;
	Tue, 08 Dec 2026 01:22:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689323;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2Vyop89AbI+7qV2wYUHUAjncIokLPWXr7qcK62R1028=;
	b=XBjHXv+MLUYgtXoXE/TNutDlc80JfVIlPtro1mGVdEER5uhGA4WYvDaHsi7SpcO7lCn3CB
	GS7GEJW+MwPzooyIL2fUsqD70v7GetUGPtTByITjdmbZTR4cnaun01wR6TLAvLem+1tc0l
	D6k2/83Q2FpudMvr3yVMhRKAkIOpn7YghYkOdVEWRPiHXeBi4aorpZyJqMby+Y//Zkc5F2
	SfFCkkc0YU1ed8zVxqMJndrTFCIh1F0jJDzpDtdRkohG2RsdiHJ6vrSBC05Ng2d8u7ugXk
	iV8G5r2o4HY0W5fx5/N+8SdZdYFWaTAc5jslhk34//Qt8l7J1Ll7/YcUwF13Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689323;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2Vyop89AbI+7qV2wYUHUAjncIokLPWXr7qcK62R1028=;
	b=TqIPnJp1lSfwgWmAsD3gAOy38HG5AHe+6MNJ223+ZbhuEBrFplgehYmpw2MD+EzR2A25Lb
	RKVeiJ5ktTw3YVr5HTJ1HvIqkHMZxVgJ2/enKyq0BA+skTI9NOgXrMN2/WCL3QqmKsvI5i
	6h6bWICWvUNpb8VR8JDGFXqdlohY3I611La9yQb+2BJbrD6l5kXyfISDaw3VgcS6UxErYi
	/D49ckeK+wSvcc6HCuy5x6zUEPAk5QgiCW4J5RFhANnKD3KQ3CUm3R1N1PslNCr3Fy8dUz
	hjcukuFNCaERwsR9FT71nkW4IX1GUoRycEAXWz+MkebKzKLyTO0VUM+VyJyvcg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689323; a=rsa-sha256;
	cv=none;
	b=GlEEa+ayF1wYCeV5W/hPXQ19Jycv/aR7SnUrAHRjTwlDoWr4f1kR5lT6d4yGvefiaAmAXS
	NN/WF6ciDIfCJeuZOUd0e0Fgyd5b2HyKnEwRcw4Q8gDxKhs76vwY1ze1nSkY52hA0RXIt4
	3276LixuPnzMCVa8G6cO7IDPCjdsa+ukvroJE7UAx2sZOjF4vWOwP+jrMdZEJt6WJcYg7p
	eBgDOyvwcsNDUtT3Gk8OiqzUjtp6R7wP9N1xm1DFmjD87loVeiYl/xl/nPknuus5XfnEzC
	kaB9WV6Gvu+x83WjWKlUiVW0Xhzz356irkur8pU6qqtZ4KYOE10iyUed6hvF0A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v2 0/8] gs_usb: fixes part2
Date: Tue, 08 Dec 2026 01:21:48 +0100
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOS27DMAxEr2JwXaaS7KRIVr1HERT6MA4LWHZF2
 XAR+O5VlGyzHAzf8N1AKDEJnJobJFpYeIwlmLcG/NXGnpBDyWCUOWjdKnQd9vI9i8MLryQ42ZQ
 N7lW4dPtje1ReQ2GnRLUu6Bd4GzHSmuH8aGR2P+TzffZ5m+h3Lq/zE3BWCP04DJxPTaRc6ffBc
 qwTV5Y8pr/qvOhKVD2jPl7oLRoVhk4fQmtdcTWfE8V+zmmMvO4CwXnbtn+BMEo4DAEAAA==
X-Change-ID: 20261130-b4-gs_usb-fixes-part2-50df459390c1
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=aoIg/6+kwaigNXIZE/g2dM5qUuCOkkmkV60VV5gNqSw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW953fKb5d4NUzTdc9LjLHzFP3cHK17/zpVvv5u+DEJ
 dXt+6c+7ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE2uMZGZ5Verovfxe0Ikcg
 R+TfhB/PLBZOOaLGKPVz0rNutxNrVl1jZPj8JN3E86v1xD4OwfYkGed4Lo/+EpVN69plDp9hePB
 3Dg8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

As part of the integration into the mainline branch, the existing "gs_usb:
fixes" series was split into two parts when moving from version 10 to 11.

This series contains the patches that did not make it into version 11; they
are fixes for issues discovered by sashiko.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v2:
- patch #1: new
- patch #7: gs_update_state(): remove unused parameter data_length
  (sashiko)
- patch #7: gs_usb_host_frame_header_valid(): fix typo in error message
  (sashiko)
- Link to v1: https://patch.msgid.link/20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de

Changes in v1:
- Link to previous series: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

---
Marc Kleine-Budde (8):
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC

 drivers/net/can/usb/gs_usb.c | 251 +++++++++++++++++++++++++++++++------------
 1 file changed, 181 insertions(+), 70 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

