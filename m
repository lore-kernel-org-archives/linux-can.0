Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=147.32.210.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420548;
	b=5lbxdFGw4whFWDz5yfXa0tlcWrAPet0iNpSswIOQ8i33LCp4X9EoeW/oDPS/xlAfo84t
	 eI1A+TXj3kZcXhUn6dVz/TYIp33hxC1B6L5wpVgsfF8XAhY0JbVqBSycCe81QW/UXFQjW
	 uunAOBAhf0PyIlSClYmoGSnMqiN99YOryiyrsNv3oxfWWUa1J5v/ZGUb1SUzPWknL945A
	 NJ8Lpu6EU9rkTnGlPHeqYvTx5cFYMaBW3ahYjJPYl3i086ixzjgclr+0piu9XwiTXIFAB
	 7K0TKZViQt+fKZY6NSSfwhwhZFDEhxNKUpIw1lOg26pt18Jl42gsT0FkBs3+0c+jC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420548;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:From:To:Subject:Date:User-Agent:Cc:References:In-Reply-To:
	 X-KMail-QuotePrefix:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:Message-Id;
	bh=2SYBiG891qYeFIfb5Xp7TfG0sCGCj5ZcgFRUzuv57iM=;
	b=med7/5095Z92+TPq/E7tjkX+exOz26wW4n6rgCugTvLzy4+x1OWiQa5Xf9deCLmfZns4
	 YIXDk8FYOVRHjK3A2FPT2cS1c0XUdyFiRd5oDL+kPznv4K/V72fkXV/gtp7g70XXr/VY8
	 5w+3/a5O9FWLraZ3Gj0aHyTONg1/fwKoD4S5dZbWeJZAP5qQRIeVCNmaguCILxbGRue1Z
	 1mNh8XXQOkcGR1kFRGOKIKmIAs7WmcVgRg7oEMfDk/K7EZXGrWwAcFEV/syhBPSxg9h4v
	 KagEqnVxl6/fuemL+BLcDsvlaYswNglA7YcaiTMiKvygnk2Rw8p0wkh1/pltTJ+KNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fel.cvut.cz;
	spf=pass smtp.mailfrom=fel.cvut.cz;
	dkim=pass header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b="o9/sOmV5";
	arc=none smtp.remote-ip=147.32.210.153
Received: from smtpx.fel.cvut.cz (smtpx.feld.cvut.cz [147.32.210.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD507606A322;
	Fri,  4 Dec 2026 21:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD507606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fel.cvut.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fel.cvut.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=o9/sOmV5
Received: from localhost (unknown [192.168.200.27])
	by smtpx.fel.cvut.cz (Postfix) with ESMTP id 9CA6F416F1;
	Fri, 04 Dec 2026 22:42:16 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id cDjQnof460db; Fri,  4 Dec 2026 22:42:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
	s=felmail; t=1796420534;
	bh=2SYBiG891qYeFIfb5Xp7TfG0sCGCj5ZcgFRUzuv57iM=;
	h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
	b=o9/sOmV5L8iwv724E6M7achy4lBIgdxfd8hoZMCcblVFK3ktXObIoQtgaGfIFS8nb
	 Il9zQxVBHZNSBUPSTpTgymHY1pl8CmoBMMmQ18C4N0X+3Bf+OMRK4Qtlrvxm8UiSaT
	 RIlTFPuAovxVtvT+ikLkbAckqkc55xUzyOS91N50RW8JoIvL+tShY9PDPBBBkG3FXt
	 ev+i8fT7rqIRgQL6sWXrK3j/Q3DCR7wEphxj74xfh5aUwaEJA/4nn0xCE+GZaIkQ0n
	 zVeT37oiBclseFMDxPUZiBFic0E7pvjmqJwtn4RGLRuHKSgkjzK/AmXelXW0Lt4GnA
	 oFFosw97rG8Sw==
Received: from [147.32.86.179] (unknown [147.32.86.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pisa)
	by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 2F33A4191B;
	Fri, 04 Dec 2026 22:42:14 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: Patrick Zhang <patrzhan@amazon.com>
Subject: Re: [PATCH v3 0/2] can: enable NAPI before starting the controller in two drivers
Date: Fri, 4 Dec 2026 22:42:13 +0100
User-Agent: KMail/1.9.10
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 linux-can@vger.kernel.org,
 Ondrej Ille <ondrej.ille@gmail.com>,
 Harini T <harini.t@amd.com>,
 Michal Simek <michal.simek@amd.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261102230339.1260288-1-patrzhan@amazon.com> <20261201212436.1669947-1-patrzhan@amazon.com>
In-Reply-To: <20261201212436.1669947-1-patrzhan@amazon.com>
X-KMail-QuotePrefix: > 
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202612042242.13230.pisa@fel.cvut.cz>

Dear Patrick,

On Tuesday 01 of December 2026 22:24:36 Patrick Zhang wrote:
> On Mon, 2 Nov 2026 23:03:37 +0000, Patrick Zhang wrote:
> > ctucanfd and xilinx_can open the device in the order "start the
> > controller and unmask its RX interrupt, then napi_enable()".
>
> Gentle ping on this series. Patch 1 has Acked-by and Tested-by from
> Pavel, patch 2 has Reviewed-by from Harini, and the netdev AI review
> has no open items on v3. Is there anything else you need from me?

I can confirm that the patch is applied on our can latency
tester with CTU CAN FD from our last iteration for every
highly test series on mainline and RT stable and we have
found no related problem.

The lines

Applying: can: ctucanfd: enable NAPI before starting the controller

are there in

https://canbus.pages.fel.cvut.cz/can-latester/

in the log on bottom

There is problem with IPv6 connectivity because due to
attack I have been asked add strict nftables and
for some reasons we gen dynamic public IPv6
instead of assigned ones so I need to solve that
with our admins...

But I agree that patch is needed for stable setup
when the bus is busy.

Best wishes,

                Pavel

                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home

