Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013938;
	b=nF+a5g+ONvidSfoCJM/uqf2fGLUc66BN0jZ3DlVOeHRuWDORZskXM5D2XuA7qGVehQEi
	 TZd4tv47/sgfP/rp2jJNXYGD3jb5pyyqSMA9GxgtIfft+iPIS3kFWHb1IFSdMY4yOcmim
	 bHEvbR+hVFhDBoSwx2x16JXNSivOfotRMez7OAJjB3wOTVy/8XhwAS9sxX2pa9S+/t9Xa
	 YzrGfmcQm7v3Ei4re2zhMcVX5NYKvqlM7iY42rYaiCDUSWoFfYvC8BonZDFDQ2/26B6Rh
	 NkvF97CEGukl4jUXSGI7qQr8yXe6E/kPNmWJ9pyJA6nzUw/aCxdKL0Tob7xl7xL45kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013938;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=po/OlI9W+fOaCL7oCLawEPjRFSsE4/5Pufl+og0ebr0=;
	b=iHTXwcPQPKadDkwkq9GhybN3bvyenCutGxKzjoxeRQ2X6Xk1T1k2Qk5JALEEMEV8R9wC
	 cR7+5nTb95Xm0tgS8ms1jmP7NUT8RdjCv6bA8M3G47yIsPou5L+08nV7pzEeU/JCyh65f
	 gLqjuFYgzoRkhzOLVxBDTH3U3W6f3Ub8By/AKOadzM8eNflU3bPb407tLAA2doKxNyFDl
	 MRSQebnLX8t/IOimRUgTxrwjfJxNjQ+jBteYIRp+gZq05i4d6TMEIA3uzC+fAa/UMMN5K
	 Kcbm7RyalRkxM56Fh4wy/82iTSwuIr+bkaUi8o5POfE8OKvW7ykyCLViWKCiyIpGzAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LkrFxvfw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A13606A31A;
	Fri, 11 Dec 2026 18:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LkrFxvfw
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 68A1020065B;
	Fri, 11 Dec 2026 19:32:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=po/OlI9W+fOaCL7oCLawEPjRFSsE4/5Pufl+og0ebr0=;
	b=LkrFxvfw/ZtwxnhzZNzvv9AFL8mdELrf+5kR/bw84Wu9B6VwDAK0kfAVGPwiqjxbEffoma
	Zn+wWJlIG9o+3f8iWy1V5OQj2oeHyOJu6Pf2a879+4x7SN5Mqw0bIX15VSSitObWYl2L98
	zUTHelDZ6o3KDjU/7L8uChbXSv6cqhcV1B10G44zNd5nFDhLrpIK5WDnBUZh/2eswprxXV
	/UFmgY+RaWue4lM/y+blFXGVcz7hWhT28QKr8Uwq7kgHZUNn8S9Zb0fgBAwHinF3gNRG0r
	mgD6Hll2G3gkSOaYZurfxKwsCd9mEK4SBL7uelHp4ejejp0DhTO1Ngf50CLWag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=po/OlI9W+fOaCL7oCLawEPjRFSsE4/5Pufl+og0ebr0=;
	b=ZNDMeawBNS1oTNVTf2UWRWNlYFAvBgCHK5LEEUoOaMHuk4/p9nZryOFsgfdKyuETmUjfo7
	BoCkjWSda8tvon097EHSncwzRGZMM21Pd3rLQYlO0vSjBe/4hgcUFlgU0LXwu7KIBPooNc
	b7F8ogI6jk0/PhA4xVB7m2/EbrxVi+S3o8/2DCsHnyhumNKi1Jv7+1oeZm8LwsEP+hFX0F
	rWMMd5s/h8oRB0bpILKLTaDKPtTDKHjX016JfF1VSh7wPTpbMiNsXuFCP3nBy4V1dQwc9i
	rAZ5UaCnk10AmPSfUcYCO5A/JqZGuNFenbp8wbw7W5t5c0W9dtpkV+dmAp54vg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797013931; a=rsa-sha256;
	cv=none;
	b=J6KSqkSZN4cFIi2KUBi144AFuIq7GEaUhtq7BMyQnirgbtLkGyfz/3brMff1pjhRAzq/N0
	8QNscFq0f7/o+rcCn5jfsI34s5BB8sGrj4bqsXNMcnES4Tw0zPuVL4QWf0sH+u9Mmnc/jt
	CkCD42DYG7DcMHHTkdYIns+UIgtaCq5/1CpJP5O29LudjjzKkJYhHxqurLKYDdmtWRy0TN
	wg6b13RRr0CZy8osoiZ2CpkJsAMauDGEQXTOuGvqQF7d2zT9vkDbIFsMz3LJGOZmleAgHl
	90feF3gDw+UgR9ibhXFpb0EuDWgL5Nvp9il2RcaBZ5d6OIkY82FldI+NW7OCRw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net 0/2] pull-request: can 2026-12-11
Date: Fri, 11 Dec 2026 19:28:33 +0100
Message-ID: <20261211183209.55813-1-mkl@pengutronix.de>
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

this is a pull request of 2 patches for net/main.

The first patch is by Hungyu Lin, targets the CAN Gateway protocol
(CAN_GW) and fixes the check if an existing job is updated.

The last patch is by Tetsuo Handa and fixes a refcount leak in the CAN
J1939 protocol

regards,
Marc

The following changes since commit e5868cdc60f78420eca34ee2e3529de776d26250:

  MAINTAINERS: Stepping down from ieee802154 core and drivers (2026-12-11 16:55:51 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can.git tags/linux-can-fixes-for-7.4-20261211

for you to fetch changes up to 9b66149381ebe95f37deb294b55002d0ed241321:

  can: j1939: fix "struct j1939_ecu" refcount leak (2026-12-11 17:34:51 +0100)

----------------------------------------------------------------
linux-can-fixes-for-7.4-20261211

----------------------------------------------------------------
Hungyu Lin (1):
      can: gw: reject frame format changes in UID updates

Tetsuo Handa (1):
      can: j1939: fix "struct j1939_ecu" refcount leak

 net/can/gw.c        | 4 +++-
 net/can/j1939/bus.c | 4 ++++
 2 files changed, 7 insertions(+), 1 deletion(-)
