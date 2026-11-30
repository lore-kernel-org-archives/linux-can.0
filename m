Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796030408;
	b=2tPEtPcndNEl9160Uyjhw+/hLQcQ4tGr41bKZnVGu3aTYMTquPWQy6BfT0VlbbLMBAVB
	 2tgR7PrzaFKygff+mJfja4bOJtNh2SCBGnCMuMIIjC8apoKAaN6sqgbDjna34vP5VboCS
	 1+uWSIyagcHoZF/nsLdO6mdyYXV37QL2XWsgw8/2Ntf6Jz/iU9OFQipUYhnIOyz0IxP4Z
	 g3rS678N5gTNw9NZMs/kpePjW6uCQnCax6vaJwPV+t/Dc+oWNmpzdhANIYvKxhQtknAig
	 WbrzIsICpy7v9XxDR+OJDMkIeEoL5T62bheWMLTJSRgNbnM58ewbKM6QfTrOhBLmo9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xgZeC0pm1wo8A63fD35AQE4bZ15EwarnoyLmgUKhO/c=;
	b=vp96AJIpaV7pwKON2X9LkLj1ieHzymCVzlt3MLGmhJfeZY4AsmdbVRDRuePSIx0+C9iV
	 8uaulArBANnx4rgZ9ggf5oqLcp3bnY20BYgbddrmRTRL1wAYqA30fzgAQ+e+PgUTBLNKe
	 ohVGFQgR+Chho8UsHnKhaILRpuxci+r7eRjyNZi7SyAq1omS7uHaZd5X92VTR2bR5ITn7
	 W+wq322fY/OUSKfjjjp5GeVm0o2IGDH1c00FcEQIw4zN9Kqq7S2Ty2gr9vLy70/zMCKpS
	 J6FJFRi6ZZ0JsrJKHkM1AqnqZ/dcJpieERZkko2qCKXlfMaHOBJrtm1sLbcHwhOGU1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SwKGO2aL;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A955606A331;
	Mon, 30 Nov 2026 09:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A955606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SwKGO2aL
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 314F2202607;
	Mon, 30 Nov 2026 10:20:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xgZeC0pm1wo8A63fD35AQE4bZ15EwarnoyLmgUKhO/c=;
	b=SwKGO2aLZ1G02GODPngKNSl2qcO72gPxS5VHrrQl8jxRba7GGknbTkmX5SHAu7SRsMQo/P
	t57sSG4MVMjWrRgQBeKdB+Pf2AOzUN9PCDSXJ65XcML5Xu/BWhm2BAXk8Miurse0L47x33
	d1MKwqIi5wfmAyhkArELggY1qJrrfj4+NVilxMbRKWtxXnfKAdHC6KKd0/t3pKGoTgxqqT
	k579s+xRjjdER2SFChJSkJC6qyCq9TdQ2j3XuQ5SEQ1Kl4HsO4ABqQjgeKSXdJvcrtnWV/
	YN4NSW8Yq1y0qMfi6Zozg1Ngm6eUnx7TqU6ot+qFAm2CbVMNO0FGGuR3kuvfCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xgZeC0pm1wo8A63fD35AQE4bZ15EwarnoyLmgUKhO/c=;
	b=gANBwN1zx1zQANhdu+0CgAQ+lCiBGzkFV0j5YbP8OCIQMTvBkiC8uxxj0h/engqHqb9uTC
	h2Cs3gdSSOfhcyZu/kYfHs0LypKu9z7SyTWJ3ZvjbJ1wtkvPY5NaGTuuHo8n/oC9QeJGPq
	BEiyT5aBnByACV92xeX1TpA2k3plls3ZThp7fTX6vpus0PqQKRRvfGtW1dg1reVDsWf+jo
	4iA7zy142LdPD+WNlPxGlR7IO9urzlBh5q72WLazxjf5rOyc65kP8XRGeP4XnmpKZZW0QB
	sEkMKlmk2P7QQTMH1EBJ3IUW+zwBCMUWEl+QOLUbIOFsyqN2jE0CtOKNC2+SLw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030405; a=rsa-sha256;
	cv=none;
	b=ZGCyYeH5sY6UxxVv5dO+5o15rPv7GdUFF/xfjVttva6TSrZZ0ald0S+KcBaz9UJFKXxeBv
	cALtM1ZIhpzDySzP3IhABI2g6rPhxxKb0xEnqoWlKs1MG5+5UM4otTkIBWoiv0KgynGph3
	2vXWelb/yuv1SUwenhpQecEL2X4Vk+IKrN13eDQaj4SdYMvArUNLY1HURVYuaKz1laTVJ9
	PYGa0rESYtVC/U1eqkw7TpUG3Uvi2m7LFQqt4Def4pm4qQa9Oa93Mr9T/u/+ksVrSKgmNt
	cZaacPR4AWiSJTpVTyJ7SiSCupdGPPbHQEYDy3adFSpqPNv0MGFohJO4Ei16ow==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/9] pull-request: can-next 2026-11-30
Date: Mon, 30 Nov 2026 10:15:26 +0100
Message-ID: <20261130092003.1946901-1-mkl@pengutronix.de>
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

this is a pull request of 9 patches for net-next/main.

This series concerns the gs_usb driver and fixes issues discovered by
sashiko; none of these issues were reported by users. It consists of
one patch by Shuangpeng Bai, another by Ciprian Marian Costea; the
remaining 7 are mine.

regards,
Marc

===

The following changes since commit 81159a672c331993566a12ad8e07532b38355cba:

  gve: add rx_critical_low_bufs ethtool statistic (2026-11-29 22:38:15 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261130

for you to fetch changes up to 5725ebed55a274653e504746eb817c357cce8f75:

  Merge patch series "gs_usb: fixes - part 1" (2026-11-30 09:58:35 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261130

----------------------------------------------------------------
Ciprian Marian Costea (1):
      can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value

Marc Kleine-Budde (8):
      can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
      can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
      can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
      can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
      can: gs_usb: add support for context analysis
      can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
      can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces
      Merge patch series "gs_usb: fixes - part 1"

Shuangpeng Bai (1):
      can: gs_usb: fix hardware timestamp state for mixed channels

 drivers/net/can/usb/Makefile |   2 +
 drivers/net/can/usb/gs_usb.c | 218 ++++++++++++++++++++++++++++---------------
 2 files changed, 145 insertions(+), 75 deletions(-)
