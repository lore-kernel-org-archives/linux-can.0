Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681660;
	b=KCFl4prTv0bLhS8B3EpUW04mGXI50XhTMoSVDtIO0VKP6OQv/jj4lxnZTAJL7IHevUXY
	 MfSvntUcyO6iynZfX7muWuxdwvnsYp1aFKthO93o7kASN0pRRIvkJqeb9eeBOedAo4uQU
	 9hpAYHwMGAfwL5Ka+mfEMcW4E8E5wweK//WwQ+/IB16wL0zk7Q652XVdlyt0bP9isj9Fz
	 7cmJCcTMhK5brS20/AIXeCFH33rJ5q98Y488DHcCcxgTije8Kmg08h6srGb0BduFe4eh8
	 FtOJjdoEF5TvoeNUi94oIv9bYvyXxxZlNVf5stvHQVMM85zH1fWzmQAOEkhp6SLbeZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681660;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2U7aJ3iHVIPVYfLSaS3gdOEiZ8AIWywkIpBDOOCmCXc=;
	b=j/atVwDiwjH0CcO9SKwLGKF/ttLkJbJvuXgaWk0QIf/W/82ZG0mzJCkSty5hDoynalXo
	 lilPA9nTM5kR2OPSRbsY2qsVklAHCd8fWy3uEp4DAH1H9pDF7avhvoCs2Yzb3H9n+1AGu
	 BZI7tsKpqUfi5VPlwfgyt/LPqfM6TKGsVKXLbsPQhe9av0Qa/XZcjhfQSLhpzZvyE31l0
	 8LRwSGio/F1xVRlwSKz+ZnFfno3ITzoA7dfxGpRnwN+jHm1rkpl/hWh6YqYYwHdaI3q8c
	 jEjyDcLUaSarqqGrrwziyWGOOL8DLgdKtlzqKTCXZl4z4eerVUR6hJbYKGPFiBjBJ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QAbI4uHP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6F9606A680
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6F9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QAbI4uHP
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7B592205BCF;
	Mon, 07 Dec 2026 23:14:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2U7aJ3iHVIPVYfLSaS3gdOEiZ8AIWywkIpBDOOCmCXc=;
	b=QAbI4uHPlpuhxLiXw5g0bx3jXW9wewAYtHKWHj4mv1slC5z8G1pb6UZS9I4M7WNjT7zkyg
	PHkclAJ6Sy5BBm/y23bYtIsWA6uoS9p9MT4nWNYzPSVGFRVtsUL+F1oI5n4RQwu753E86f
	mOUbkY3qh29DN3bqZ1ftyERLE08U7P4YHAwWPevIw7Lp4pDcYeftqKITHFHHcc4cB7kKDY
	laXInI/bKEiQpSoJgV+Z5ov/fArShppqceIzmYHSaSptIbPfLM5olt/hqsbmPWqaWZ0orE
	+TZuO+IUg7qn/UU6akN3FrtUG32+yYr0nn1m9E4LSJqM0ak1JWd7Fw1TALCHCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2U7aJ3iHVIPVYfLSaS3gdOEiZ8AIWywkIpBDOOCmCXc=;
	b=BLom79Ni0SKfHXoDQxdtO/YPad5dSu9YRH65ixW0r2c9sHUtd/+F9PR1H48oQP/pHhr4P+
	E+LIR47l2Tns4YsPY9YKG4Kv1Rbbd/vkPDmfrhr13YEG8cQ9QQ1+r3siXrBRBcdrl3YTJk
	iZLYfq0mHCk4UFsE05MKcMrsG9KGD/347D84eIVb2HAh5z3pulZ2gz/Z4e8jB0zX6F0KTI
	SiuuaJnoYnJblBR5GzAmiTZzywbaB3pua8bVY9XPeUiXcLvdSpQtU3qG2FqVfFM1GB1Yoy
	pbqeVk6ibFxN0VeBhwK8gMYvXDqclCTeOP/AO/T52QqSYyLjgphCKFXpjAiyfA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681652; a=rsa-sha256;
	cv=none;
	b=E8CPkJSuZrvYKZABqt8QAI5SRAJWl7W69kyOCGwrGKKLoPuwWIb5X4IPoj+UOhUBPIj/TQ
	C16VF3ruekpQqrpYGUYvgAicmmiIY23TY7NqCJ1p6xXXw/uZRa39Nn28vjK5reCsk4PbM3
	uSP/8I4Y2l8BBvKP5FyMHtwbz0lraJmuFH0ohtMHxC1YWsaIprrtB8o5jB0Vw2Y9Tx3FsQ
	lSGhJkyLRm9wkW2LhQhq7colbZJN+4KMtAJKNRjNa6rB/t97lH8/xBTCL4iM10dshWiF1K
	9TjcPx4kJb3618M4wQ+ptWV88KXmm2YRD22Txjk3iIBHNZ2JWYzwV9muAe/0qg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next 0/7] gs_usb: fixes part2
Date: Mon, 07 Dec 2026 23:13:55 +0100
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEf0X2uUsTLwX9lSIliavdgtFmYxHEf
 29qfRzOnJkNhAKTQJNtEOjDwpNPQV8ycE/jB0LuUoZc5TetC4W2xEEei1jseSXB2YSYY6W6vqz
 qolZOQ3LnQAdO6h2c8ehpjdD+iSz2RS7+Zs9uoPeSruMpWCOEbhpHjk3mKR72dTTsod33LyGqp
 ni0AAAA
X-Change-ID: 20261130-b4-gs_usb-fixes-part2-50df459390c1
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1505; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xYcCX+dCOf8HKwQRmEMjHLSnb/MjvgSAdfg3420BiGQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW119pseXFgWULP1d8U/OILT/yda8Xv/SNrVoGNUK3p
 dKt/7zh7ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEBDYwMpzo/DcntvTabq72
 kolaLO8ajm9a3rlRcqLSoh9+29RN/t1m+KcS5nC5+VPn8gW8peF1R9drcHHK3vd/w6t0jIv3Amf
 3UUYA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

As part of the integration into the mainline branch, the existing "gs_usb:
fixes" series was split into two parts when moving from version 10 to 11.

This series contains the patches that did not make it into version 11; they
are fixes for issues discovered by sashiko.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes:
- Link to previous series: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

---
Marc Kleine-Budde (7):
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC

 drivers/net/can/usb/gs_usb.c | 244 +++++++++++++++++++++++++++++++------------
 1 file changed, 178 insertions(+), 66 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

