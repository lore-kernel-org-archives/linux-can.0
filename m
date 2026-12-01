Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136634;
	b=NaYDact9Z88P/71Bl7GgJfYBUKru/qpe4rf8Qdr3JjWdP13grIBjJ8kmPg6hltvumS54
	 YMniX3YqViKknM/CAMWRWJ/WDyf6+v94ZtzOK3YNONy+A+H63KwYlP6Hmj7sUPtIWjQgR
	 I+MlzEhdpOn7nvclsFRfFueOCitPslNEoOqEKxGmuijEobW8bMn3TrYJg4VcaapX8UNuW
	 5FCLDPVq20OT3RqybKFbN4knxhDNSDembRCVNfMvJq0KSrc5R0pQD49J4Z6KhQMLqyBoI
	 cjPn3gUGSGBX68XEuSv+MX8/OhVjHh/gjfd1OIfBr9PaX6FVeyJtlYtVQ/SdYhjT7yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136634;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=npKqXSPkaIBwAcVDnozTmY/h16yGYp5Q+mHZA3ek+lA=;
	b=wQd0rnKXV1J2mgBphLRkgwi9xuDofIcb/Ariwjun1s3bSpGIF95a0K5cepaIRmHOqan+
	 1rkpajqM6O+CkWBLsrwb/DvtkNwHWhFjlr1l4/i9yWOS5O9/D+J5t64uq3tBNEWNrCODn
	 L/c3fifBt3V2/Y2IWShsS8N6YZi2e7GrGknwKLnm51A8CsyV9AkDJ7Nei3TPuzfMqb1lj
	 Ak7QzF2D3+YmRedgJ4V7hpHdNiqea2rrhDcuugOVyxzqfcCpuqd4uqIyOpPFD2QxwDE6M
	 3cVXiOu1wm4drIZUWHONHXaq12JzlJ5Fq9AGgzVrPJvG3W4SRnlmC4C+Mn5M422VsNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="FSia/Xv8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394FB606A325;
	Tue,  1 Dec 2026 14:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FSia/Xv8
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0D48C200883;
	Tue, 01 Dec 2026 15:50:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=npKqXSPkaIBwAcVDnozTmY/h16yGYp5Q+mHZA3ek+lA=;
	b=FSia/Xv8tiuDMEGoA1/fhq7o0dSW7d26bDqM7/S3f3ydumhyA/neKklhj8OXMsFqOKQYZ5
	MhLnnt4fH8ZMuErMJUEGV77iCQ5+0hoyILuCMSite6jDFKgordECUEz7ThA3Wwz2aRtLU8
	JlVuqAyaRU6IJPtFBm55URXxwkVgapf6QuOKtSj+tBWXrth+x6h7z0RI4lcaK8nYHS8T6w
	I2GRUyRrlICairpP7CZv3DB9VJ2e6in0YGITTMr9WCosfh+HRFbMNvSKau0VjcAzZtStg9
	5RDXQMxnrqnC3Yj7ZL30HzAqOaAJAB2/ldSu0VjgfgiS+Y4lq7696k//ERp4PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=npKqXSPkaIBwAcVDnozTmY/h16yGYp5Q+mHZA3ek+lA=;
	b=Qd+s02GcVBDWXk2bTILjH8aOpF0LQ5k92uGYUNjnv64Uw/bW6AHntoZTcTXFQsDZaAHy6d
	i3x6QFQqcl7nNlGnCrlJzXpjdQpVdNvawWiF2sdbE1gBoFNJRom8yCKTgMH3ak0x6jH3Of
	bxCia2CMV/BO83CdimK0NnUktCITE2wy3S3kH4ZOOzaWKR96hXQ3PYXstCTNOzGUZlkCkn
	MI7miMT2RN2fDMRDR47T8mrakWQUJp/cp3b4KzAwBhNzsuGpJuBJlNC9gt682vYgLn0VA2
	py9knKSsRRrlnNqRkOsaStwsvrYRjZ9D9euRya7bimEpWR+x+ie621s+AVys8w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136627; a=rsa-sha256;
	cv=none;
	b=H8dkDmsHBuvhCThpc8BnVNR4/l7o/gTfRco/jIfUmOpokXA34oFebCLWImbDHBHrf7afEF
	OvoLCtI814FBTLvlhmxtArARFnAqgbD7ewb8RxlBuhOgW1FuvmitQ9+oZeQHnIgnKW5Iph
	WpNhg9KrWHc9AWC3MMbSp6C3XmWcyc3bkw4YVXxsvkbJg3zrbZ2N1zm8ZijEkvHLsJW5FP
	zULD7zUyk//1SKNAqSM7vgBOkWQhNU8llCsXebjbElKRHpvpAtZBmqIJX6N/aGrem63EK3
	8esmm01XuaaKQwQiDBGPfUzYZU1lhu8A6o3Vz0Iupt+YwJZ1N22j62urFljfuA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de
Subject: [PATCH net 0/3] pull-request: can 2026-12-01
Date: Tue,  1 Dec 2026 15:46:09 +0100
Message-ID: <20261201145025.2264811-1-mkl@pengutronix.de>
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

this is a pull request of 3 patches for net/main.

All patches target the J1939 CAN protocol.

Felix Hoffmann's patch avoids address-claim timer deadlock.

A patch by Piyus Kedia fixes a potential NULL pointer deref.

The last patch is by Hui Peng and fixes the return value of the
setsockopt() callback.

regards,
Marc

===

The following changes since commit 656683f2e292a8ab28b1863a9a8aa0f9417b58a5:

  Merge branch 'net-skbuff-limit-pagecache-folio-refcount' (2026-11-30 22:26:30 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can.git tags/linux-can-fixes-for-7.4-20261201

for you to fetch changes up to 4840da2019ad262ce30a050f7679cfbc48d5039d:

  Merge patch series "can: j1939: fixes for net" (2026-12-01 09:33:45 +0100)

----------------------------------------------------------------
linux-can-fixes-for-7.4-20261201

----------------------------------------------------------------
Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Marc Kleine-Budde (1):
      Merge patch series "can: j1939: fixes for net"

Piyus Kedia (1):
      can: j1939: do not pass a NULL skb to the socket layer

 net/can/j1939/bus.c        | 34 ++++++++++++++++++++++++++++++++--
 net/can/j1939/j1939-priv.h |  1 +
 net/can/j1939/socket.c     |  2 +-
 net/can/j1939/transport.c  | 14 +++++++++++---
 4 files changed, 45 insertions(+), 6 deletions(-)
