Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712337;
	b=qiSzo1i3aMfOWq7suITM5qDIvlff2q6YQDx8lwuQLvxGbDQOVWLwV1LFBjpMR/EDhEMN
	 j5yQQyhrhHH1oa561SSBFBXTi4imaQdia9IA/n/4Qp8OSbWLreJVLHJqyJzrfnqLcjMlc
	 wEKiekg2ebGIg6EroALD0QwR0bK8t2DeEtvU9AIkcUsJ3y79dmJAyh6nyqm+YYWHCi/oV
	 kfU+4NDoQKHgHUSkaZiBxfsaFoleVba9sCYkCH7yFg8u+zAVNkYSzIYhZC+qMkhKkMD4x
	 O7pirRWOHCf9DeeafQ+qBUVbDlnJ0M9OTbYmB8JcKr7Kr9L4Xz+ynJo3Whj6WqjmIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712337;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=GkWt0hOMP2SlSLetg6XpYgWPjxdNss59j69HpphjPpY=;
	b=FgoobbikmAPdmREg3oD8tg2K3BYtR5ux/mTT9GipTBMmjsNj+ADJjq2uTvVYHQMoDfG4
	 iLSfKgaQa2Bx/EJUeRf0fYDbWexPWVHkWoWuP18rONSwQHjoI4oMkYkYNSrjmRP/CkVCe
	 MrHemqicvFSc1REnq+YqCrZ6rKarD/8cxlvCWgPbsm5i6cLD68TnX1xSoq6BjPrprPpnt
	 odCoTv3xumJjxLWpOc0+xqPaCK+CstQJ8cwVgSTE0z7w2J/C6nrF2ninmNHafZlV2aAts
	 XpJiBJbPvMnZGu5MIZBRI2UmgXjXEAzLNaY4GR+LKGwIch242msvgv3oAdLWkLPj7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957A5606A31D;
	Tue,  8 Dec 2026 06:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:27 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Date: Tue, 8 Dec 2026 14:45:10 +0800
Message-ID: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-Mailer: git-send-email 2.47.1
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

From: Zelong Dong <zelong.dong@amlogic.com>

The Amlogic A9 SoC integrates a FlexCAN controller. Besides the standard
FlexCAN register set it has a second register block holding the top-level
controls (version, DMA configuration, timestamp and glitch filter), and it
needs a dedicated "core" clock in addition to the "ipg" and "per" clocks.

Changes in v1:
- update FlexCAN driver rather than a new driver

Zelong Dong (3):
  dt-bindings: net: can: flexcan: add amlogic a9 support
  can: flexcan: add support for Amlogic A9 SoC
  arm64: dts: amlogic: a9: add CAN controller

 .../bindings/net/can/fsl,flexcan.yaml         | 55 +++++++++++--
 .../dts/amlogic/amlogic-a9-a311y3-by401.dts   |  7 ++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi   | 31 +++++++
 drivers/net/can/flexcan/flexcan-core.c        | 81 ++++++++++++++++++-
 drivers/net/can/flexcan/flexcan.h             |  2 +
 5 files changed, 167 insertions(+), 9 deletions(-)

-- 
2.47.1

