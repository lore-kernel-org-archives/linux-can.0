Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024880;
	b=zFDph/W5qP1OX6QAlTFTAWr9/XC1clbBJ+I4I+KmRY8K9Cw4DsbmzrnKt83uPbYlF+wa
	 tqbEGjF6EH+5WnFQNIczyrpoMwoVkZcyteMCa4/yKv56k3xCGkOdL925HGb0Ws9XT11f6
	 p46AlOqJoWuU5xoMSYJ4W7y8qvAYKfiWswY0CWjeN9sufbNd5mSWLim1qVcRJ5PWqOcW0
	 M8WlkNCQKKG2QFSMH3/k/42UquXKLobfK1WOQRgNg0hHvGIsJoloy/tsbjV8oyOA+xey+
	 qkcvMiuBNVspRFlk8bMNlTB5wUlOHP5jwFlW+nn24v/4NtyMePCvNAPVt/SwE29MtYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Lu5IJGhOAbmtPIxrYAu1caYrZv1vsdG/fqtpqO7f55o=;
	b=zA1bkl9Du1bI15cWZqqrA7rLFXp9pzLof6AfVatlYqtEPOGcnoW4ZQwbxg7E8rPNwd5h
	 d1ZD8fUSdIOteU+4dejW63so1DEjWf6TpDlOSCqVMOBpaOg+ymMZ2kAjOXFhYYU2qOQ8H
	 Lk9uPn/nG7QbzmiTmL59N9ySeTQS3H7Cs9p2VvEX7YT/sjwPaZ4Up8SCoX4EE+pJrf8l7
	 +aPBj851Y+jBQR+vKDuDBevAzz/m5SwbXpKWd6KAQGkz2mVpoHKToq9OSUHy5BYLuhCuE
	 3SnEsRzsaL5Tl0r5013pLSFkUkyua9iMcpVZ89duQJg6X66euHWuQZTnv2td3dwhtgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="IfMgiw/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F86606A31C;
	Mon, 30 Nov 2026 07:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F86606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IfMgiw/H
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5EF8620200C;
	Mon, 30 Nov 2026 08:47:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lu5IJGhOAbmtPIxrYAu1caYrZv1vsdG/fqtpqO7f55o=;
	b=IfMgiw/H54R30mKGYpoIFg1pgoxOg53e4gu5bcuwGucL7bi31IA/c8S8Qq77OPCKLq1Pjl
	GIHPjKA7iC/FtZuOShfUcgY3eQXYvC4bp9wq0ILvY4BTrSutTZQ6OhKDzfVjvtuV8Sua12
	phWfpkBbffmJEHRNgI8V0JN92TA82cRFZuMv9FzMoLHEQJ9ce9AwHiZ9yq59AgzaPjNWhF
	Xov2+b1pf/SByVdGlMhbDaLqj4LYIw9DLjnGK7fxaiiWdbOU9g2QOUMhhZU8r6J4QPZPtT
	vk4kIKBQrD+ejcyvuTDByyCnc+zcGo3xfcbgpgOH2+q9AXip1Ysluc51UsbH1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lu5IJGhOAbmtPIxrYAu1caYrZv1vsdG/fqtpqO7f55o=;
	b=VMawwzgbTcYsu0egSe1wmC+7Sac2HZbctLZmQnl3V8z4pL6CXrq31T5dXvEKEfqR23rrjE
	ZQB9g/eiCtCHBwhAJyah0s3VO6DQqFRKawcsM1e0e+9dr/9rsj3wCowYq22/aqkClOZsB2
	341LfdB6tH8xqsWDztPr5yZpIyDfBfyM06ktFZx2UP8DL5AggCHHf6BpiAVV+mz/7AFLKB
	jCIdUEApaDq93RMaMhTGmcful05TkzDQXVyzYzuyB9lAILKHhFuES3MDgTLBHKZII4nJhl
	T0kTcf0MyGa0/SerjJGdLkPE4lAqeepA62bWWIqjiIWKG6hvKH6g/8nYzJvXww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024876; a=rsa-sha256;
	cv=none;
	b=QERccnI4vJubK4on2X2nFZ7UE4O3J0O99xPfGULTdz8sh5fASCO44TkZBfI6f0XSaKROXe
	xaeGe/x7ymqfgmmdrSMFYd1Or/+a69/3pon5oMwvM4AeG1TRJ9AU7nV2U1ZmWQhRYUMtO3
	4eoYhs6NGKUn4rPrY/N+SVyVLDsXhSEXtm9EeF5IhTbHEiOJf5g2Uzb1wn+hnteaB5k/8S
	Ni2ooPrHjYDnEQSVnEHcALBfy2ku606BxUchEvDMCWcG0khRriembs4A/02PDxlxPUj8dq
	ZamZIECGEN2pSpeVChV0Ni1vNP44AARiXBmISkJUt3X2UTRYfyyptUhEz2jGxQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 41F5E1BF65C; Mon, 30 Nov 2026 08:47:56 +0100 (CET)
Date: Mon, 30 Nov 2026 08:47:56 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Robin van der Gracht <robin@protonic.nl>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>, linux-can@vger.kernel.org,
	kernel@pengutronix.de, linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v4 0/2] can: j1939: the NULL session skb, split in two
Message-ID: <aw0qLO4QmE5Kg_ux@pengutronix.de>
References: <20261130033422.2143435-1-piyus@iiitd.ac.in>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130033422.2143435-1-piyus@iiitd.ac.in>

Hi Piyus,

On Mon, Nov 30, 2026 at 09:04:20AM +0530, Piyus Kedia wrote:
> Posted as a series rather than as two independent patches because 2/2 does
> not apply without 1/2 - sent separately, the second one fails to apply for
> everyone and for the bots.  If you would rather have 1/2 alone first and
> 2/2 after it lands, say so and I will resend that way.

Yes, please send 1/2 alone first.

Please use "can" instead of "net" in the subject prefix, for example
[PATCH can v5].

When you resend 1/2, you can add my Acked-by.

Regards,
Oleksij
