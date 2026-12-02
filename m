Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231150;
	b=le6rL2OxEvzOSYr3Ot2GhdBSoeUD+h5d/sXJe8oVEZk+DbbstHsOO03BlGVzNJG6jpyg
	 d72CFor1hU2u9iswkyV/bf06r4kNV6IrgdZm6uL7N6W9/+QHUfKkj8t2+h+kvmhc6fx0w
	 fGrlE64y1qmgQbuK2WEugJXXYAYSN/gg0Es2ur5EDLhubQjBIXorFiU2FetzHBPh5G+5e
	 gqkws5179puCGlPGCfEH/WURVzYRrYs8arTmym8c+JaeBE3tTehSo+W/zzc0vqzblpXSA
	 YNWxL04n3KiDOa/zISp95dxO72ZgkSWtBp/o1d7JDcEJ0MsvFqF21WNJtGhM//EuDLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231150;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2yT3WDLx16tGztavV9zmZAgmJ9e+fsmFjPuSyej1wsk=;
	b=HQYSoEUvoKZytJK19kRvMzbByQ/4O3nbWtIh52rzahtLiyVmhALXoBHh/UCquv7PASvv
	 YK9P+giOTGupx+dnEdWcxYA/9YWPjXIH3OVp97m+jW8eOO4R/AwVi6oPOwecF8cnlUsLs
	 U6y9goRMcKMoHZ3z1AfU/sYMk6+dmV0Indn0l6txLCPE1sv7eNJUHiV2qc46leOGieYBY
	 ZWSYEFrQumlg7gHRTaGAxzgxTeioOOUSXJneTwBJt5L9gzsVHJtZEdzWycC2hjn2X6Kgi
	 9+BqP5JbMFL9jswlRuCi1BpLioO0kOgZXv3htBTqS+Ql+Wtf1XzSgtCOpBoDUd4zcYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="A3VD/JZX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367E9606A31A;
	Wed,  2 Dec 2026 17:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=A3VD/JZX
Received: from pengutronix.de (unknown [185.104.138.144])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E3F48205BCA;
	Wed, 02 Dec 2026 18:05:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796231141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2yT3WDLx16tGztavV9zmZAgmJ9e+fsmFjPuSyej1wsk=;
	b=A3VD/JZXfYSFBM2AfdYITyRXX4NrFTLgnJj8NI6cecve7K4jsQZSSpV9JnfJWL8aHIfRjL
	XndLmn0zTsYqQtls4Eb6urY5nFMylU7zS5l6/zHjOUQYQsRGqHZ29z68uTXRqGWjsyiVll
	rZZI5jrB9uVtJnDzuVRjz+fY/quXwfxDqARZp5giE5w0C6pB450eMg5qRdDxvI0cYYpSBs
	G6lJRP3rrJjkMWesuGFXkuP++xKmGm2Q742Wugq03rL6+UkMed8TXoUFZaTTrX1fVAwxLa
	0QW03mLaEwB4Y+RWbwcIubcVnzSWbfvsIblSCFRmKtDKywQvJyhUUxF22/tcmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796231141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2yT3WDLx16tGztavV9zmZAgmJ9e+fsmFjPuSyej1wsk=;
	b=D8up0IE3MncAgSagmffgxyeJYIPkiUDg+xnHwb2pwJQQLM1U4VA5a++P+PgyBCB38bplxF
	DNQ2m/4U+1YgVus+WZ5vOcjhWzeiRhVriUowW2ErTc20kWt4B7mms9QIutD5hIhyPe0sXY
	zqX93/40mQVYBxyEt91jN7n5oYX4hF0hHP1X1jpLhI4+MUrPewhcgL/xJCWWcOExrnx75S
	qXmURzpFuSF01zb7LCF8IABjDgvIw1e6Fk4yMy2uydhk7tVK2ep8Of/OhFWMeJXuULgGJ4
	dgyT/Vt5HUBVivkHgqKo5OTEKNen5z8JDDDTTIMEfiZzPWxcvFR2QymHKK+6xA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796231141; a=rsa-sha256;
	cv=none;
	b=FSZBYCLQt8mJr8QrGVNndNehvUnsDo7OGMGhdGgou2Zy/a86G+cvo6lujlFzRq5jLmHfF0
	Tl/B5fSrmV+gURfcPVrQjjktVkTPhRbGeYeWUsDbPyYa+JhiPHaRQD6I0TU+12qJy5HmnN
	7JSXy8vbv39i907yxKpd0JdeBELuyrMuq15M74XcKL6I/kbdhmyswPAnD5B0Unn65QCjgG
	xjTf/OP8NNQnR6QpPMfHH1bMbmF9me5GVtgYcEHCpDAOofb73pJ3MRcjsWrV9Cn+6Ba4n0
	7C7/4n2SElCMVlR7VF9NmyBz1lwQCLC8nQZqGwq++GGJ2xvtPZuWEJp7qIxzEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>
Subject: [PATCH net 0/1] pull-request: can 2026-12-02
Date: Wed,  2 Dec 2026 17:59:05 +0100
Message-ID: <20261202170513.2552933-1-mkl@pengutronix.de>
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

this is a pull request of 1 patch for net/main.

Nguyen Cong Thanh's patch corrects the order of the RX and TX
completion, which is critical in CAN networks. This effectively
fixes the CAN-ISO-TP protocol when used in conjunction with an
STM32 bootloader peer.

regards,
Marc

===

The following changes since commit c1c39137dcc3134010566ff29a81c93124efa539:

  net: don't leave napi->timer queued when deleting a napi (2026-12-02 17:35:50 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can.git tags/linux-can-fixes-for-7.4-20261202

for you to fetch changes up to 73d308830c6f624695c4a69991e01605d8ce4205:

  can: mcp251x: deliver the TX echo before RX frames of the same pass (2026-12-02 17:51:42 +0100)

----------------------------------------------------------------
linux-can-fixes-for-7.4-20261202

----------------------------------------------------------------
Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

 drivers/net/can/spi/mcp251x.c | 36 ++++++++++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 8 deletions(-)
