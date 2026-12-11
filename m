Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007212;
	b=znSxjGyeevZY8v/RDv4vL8L16Qpv7NQ9zlmsxOvKM7vsk9hLNGen0Eku2qWn26PkqxQ9
	 ifRf1wiPfJSpE1oW/a6USG621x8cM2lADSJX7OYZshWR3yfXkP1cEDOkLWUG4Zl1hXEy9
	 PZtRA4Mkz/dw8isUBzgwJv5QHqJZcpfLVDw2h4xV2l4qh4P5wGPR8yPT5eF+ScO9JPLgs
	 zaTvY3xx8lDz2T9SHL9EddTZQwZBq7Dbqv4Vv737dJXAI5WI3SctVNt01fwWo1l0uGa5o
	 XWpmbbB6oDiA113pPeDIUaEp3GLRx5mLAdSEzfhnCUD7ooTKBql/GdlKtWI/DBDe7RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007212;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nNZ3Qn1BC3g5c9t0BazdVrssaAYIdbG1gASoBe2fjmM=;
	b=sv/ASaj3V6nL/I9wece/KIxyXNM1d3fSwPanUOwDF/8VjSDdInjTDY5skdhSIkXc3YSq
	 401ihdF2b0HF100nmVV1NFojWKCK/XtMI37LIbWipIancgdpcE2ERkc8NAjnVenL3cKwa
	 YipZS4ZXnkB5Xt486wvhP9F4tLPP0Bi9P9Qa9HAa9mRy5B7pAgqulBOtyacQC4sY0xy2h
	 Op9g9GbbGp/BmWy1qnHTrPQ9A5szNDO6NY6lfYPAuNyw3M/AYlt7a4qbRwKngzt49p1Z9
	 +IVA9e9aro1v1G6mVUBgl60yF0Ayj663SkHdY98opgNpJjQ7Bz/bljB+dZ08bZp6jtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GcnIWs9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FCB606A69B;
	Fri, 11 Dec 2026 16:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FCB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GcnIWs9+
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C7BD120295F;
	Fri, 11 Dec 2026 17:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nNZ3Qn1BC3g5c9t0BazdVrssaAYIdbG1gASoBe2fjmM=;
	b=GcnIWs9+2M3knOkMPnBz3cpMi+jo7I4msM5HJHj5swcJZldZTIs/8r5FtZRLSVdrn5ilAk
	Gam0eXf9vScUgJvNX+QMDnO5U+wCRu/9mPHYuQOckEnMpzKEFbCwF63i5rGYhfxWtripvh
	AGzp5SkF482P1aiGsdsZWY7LxHt+lQA83Auhlub37WuCBN1pfUMetfCp6V5iKJEuS6DZop
	KfA2EmP+1a/oUeKFyVN5p4S95yVegg99sRgTFYwxVa+PqFYZG1Ql1bd5ghS2CYxn31ifTs
	ZZs1O+UOEnh/V1zEgpUhgrknGDzvtdeCqQaWVIe4aCGGfByAWs7pneigPEDzwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nNZ3Qn1BC3g5c9t0BazdVrssaAYIdbG1gASoBe2fjmM=;
	b=BNV7KpATLlCNTF9gBIWzPw5Oc8f5PV/0mIijl5UIu0InWD38BEtAkskxP9Ke9xlEnyfwvn
	1UvmdEwS3aJzc8kvrZypszyKUNxiUIxtPL7YlKQh3vMKMm6T74n+g5yp0Y/uWX94RF9wa2
	F6b0KfrQDrXmvw7NGD7hZJfPvdYEOtHU3cWUPC4SISRPzMbR5DYm5xkJrn9BGjjVbN0nHb
	2uczXgDTKg6JYnDRBIsR9NZ8//z6Ig06ES1AT+uMRS02rXJYpsp8jI1IraQc0AZJRYKn6k
	BMkfmabm3WjlR/0sO6FNNPwwyGZ8NokGB+Zu/+jb67j69jjglm/gpq+Dg2iQaw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007204; a=rsa-sha256;
	cv=none;
	b=feqShh46hER69fb4Lf3EHGLBXGkaD9uv1KoR4IidhxVSi1ErugAWFMHk//aR17KMTT7+zD
	dQrBQKXyuDAmekS/NR4j0c0Dy0hxrSTpcIQH1V2Cm6g3Nv0kZoDfyhegHHdilQBnNCeq+s
	77IdNxH30WwatdCW8WlkoioxRPh9GkaWbxFfu2ihKoH+TaG9wO8j2NuchwnZo6RN6H1srk
	U/V5Mjg335EtzVReRm5A5Ls9UK0x6fzZhVa7CXztHPvx1u/XKq9R7DTDtHueVVYgEffteN
	e/R3VZU3v38Q/thiKVLLSd4dmARSrLjCwMKzZsUbs15MMNH3eDP3PXDUsW3NRA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/15] pull-request: can-next 2026-12-11
Date: Fri, 11 Dec 2026 17:36:30 +0100
Message-ID: <20261211164003.4117333-1-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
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

Hello netdev-team,

this is a pull request of 15 patches for net-next/main.

all 15 patches target the gs_usb CAN driver. Te fist 8 patches fix
issues found by LLM review, non of them reported by any users. The
remaining patches are general code cleanups in the driver.

regards,
Marc

The following changes since commit 018bd271a2e3edce570ac5f9f36f2ada7ba3c1c1:

  Merge tag 'for-net-next-2026-12-09' of git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next (2026-12-11 16:52:22 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261211

for you to fetch changes up to 9ac190f7bee76514770c6b0a88b56c45e2e520e5:

  Merge patch series "can: gs_usb: cleanups" (2026-12-11 17:30:01 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261211

----------------------------------------------------------------
Marc Kleine-Budde (17):
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      Merge patch series "gs_usb: fixes part2"
      can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
      can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
      can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
      can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
      can: gs_usb: gs_make_candev(): sort evaluation of device features
      can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
      can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
      Merge patch series "can: gs_usb: cleanups"

 drivers/net/can/usb/gs_usb.c | 363 ++++++++++++++++++++++++++++---------------
 1 file changed, 234 insertions(+), 129 deletions(-)
