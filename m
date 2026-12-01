Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160288;
	b=FkDW6Ds9kZxsGAwOTLjOutE3ar4loxFY9fk88QImr4I8CYYss1iqK+1UTquUoPy17y2E
	 j4z6QoH6o8wmNbPr5l31vki4wigkrqrMcisEslLjxe3Pt4MZVOLkgfEhYXQS/DdXR6JfC
	 AvsV/wRuquWm5jLFXrLlwaFbBRbwuA0DsKm7C/e825z7c+s14D/WzntIn/eN3t+wVtEel
	 6tCAbXNtVabcexZmXd8Lx9RYXBP2TkADzxc00eNxNWorC7f5uHtyGY/xgOLu+qAEkH0b6
	 XcFkg4eV4Wa3rth+Z6sEUn1JUXwn+dKIkobUgNiqGZ50nTz/waCREcNH1eL8AoQy+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160288;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2SbQse/LdHjJYfAoIVfTABnfeiLRJ5AFAODM+B4l5K4=;
	b=jDqbkDeD4Nx/4wZPXHc/RWYjprySMYcC5vWRILGMf1rY65g5fMfNjEYEPdltNFrW72g/
	 iZs/QFI4cWJBa/HX2KrjY55IbnD6vY7jdDA89FZXCysVeLxyFEYJFlGIUcGDuEZIlhcJc
	 CFFQi8+6Whs4w6NApa5NGvbEY4STQ9aNzXERMhLbBdZVwC98Po4lOWIGENMARqUuteQor
	 t11TYelg0iXLdxYrGrXa1cPAKT3AiwmAr/MSM6cnjZxr5bt0JZ+1qnsxyvNZifoqb55Px
	 hi7paNQuUh5P8oHwy0cxW7VP5wR/KoqRs1CzESmODfLm/T6aNON43VQCN/PXjYZXXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qu8fqGpy;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0DA606A31A;
	Tue,  1 Dec 2026 21:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qu8fqGpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796160288; x=1827696288;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2SbQse/LdHjJYfAoIVfTABnfeiLRJ5AFAODM+B4l5K4=;
  b=qu8fqGpyB4+Hw4SNZV1r6UDzBS3wzT5UtUGI2x+/C2SCYIbyjz1FrwLg
   cQmjRMXqyiRiL1CWKRxRDjhzBMVclBQ5+Ypf9Mc+zIKryPecGFB7maqek
   PQp+8nnTfLrJEyG/Jef9jKjXcE6Zp1tIWJWlepmivxvB6Tr0NtierPl3x
   CElT+m3v75Rs565WbvCi01ZPFKJnEKQ/OuOD3SRafCIbEJrsTl9cJD3gu
   4A8vftvIO80W0HIs/Pi+PgNXDtC3ScDja4pHBo+uGN7QtBVO9hbQrcMhx
   g+GYJ3QObXJMp8yhXc54bj8izEKJftuOpJskeidaQHZWK58JAu/TRKcMk
   g==;
X-CSE-ConnectionGUID: uk3E31wbRyi4qHqfgJqyPQ==
X-CSE-MsgGUID: nzzr3Q1YRJusOEoYo6lkNw==
X-IronPort-AV: E=Sophos;i="6.27,245,1787011200"; 
   d="scan'208";a="35477503"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:24:47 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:7372]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id b8a66135-9c2e-43b4-b7f6-c0ac9a8a4a55; Tue, 1 Dec 2026 21:24:47 +0000 (UTC)
X-Farcaster-Flow-ID: b8a66135-9c2e-43b4-b7f6-c0ac9a8a4a55
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 1 Dec 2026 21:24:47 +0000
Received: from dev-dsk-patrzhan-2a-52a3f46b.us-west-2.amazon.com
 (172.22.91.11) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 1 Dec 2026
 21:24:46 +0000
From: Patrick Zhang <patrzhan@amazon.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol
	<mailhol@kernel.org>, <linux-can@vger.kernel.org>
CC: Pavel Pisa <pisa@cmp.felk.cvut.cz>, Ondrej Ille <ondrej.ille@gmail.com>,
	Harini T <harini.t@amd.com>, Michal Simek <michal.simek@amd.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] can: enable NAPI before starting the controller in two drivers
Date: Tue, 1 Dec 2026 21:24:36 +0000
Message-ID: <20261201212436.1669947-1-patrzhan@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261102230339.1260288-1-patrzhan@amazon.com>
References: <20261102230339.1260288-1-patrzhan@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Marc,

On Mon, 2 Nov 2026 23:03:37 +0000, Patrick Zhang wrote:
> ctucanfd and xilinx_can open the device in the order "start the
> controller and unmask its RX interrupt, then napi_enable()".

Gentle ping on this series. Patch 1 has Acked-by and Tested-by from
Pavel, patch 2 has Reviewed-by from Harini, and the netdev AI review
has no open items on v3. Is there anything else you need from me?

Thanks,
Patrick
