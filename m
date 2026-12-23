Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798006690;
	b=Nxhox3HQIm7bKOv7REhu75si0MDab0F2/CW36qH//Eo2TP/tEDVs14DIuENxsQ7bNP51
	 z2dDrlxPNjqIxLmlslGGounBG4GbPoOrAN27MUSc0CX/kwQZk7vkITY4BrZ+sj5c7LLkZ
	 l2Y5SgFyVy0QIUm6O4SFcBSqJ/g/PHIVjtlnAXdVEGV3GnhZE4AL38215JNIWPN5rJr9H
	 PjHs8+r7GOvE3pM7BMM2aw+wNoIXyv+kNWnjmnLVVxcKy1PReTsP4atgZgTAJJA3Ocy5D
	 ERhjX7NdRsE+oFhU1j3rMXx8Knc4wr8UXGgGWbh2kol0teAH+fcAF+p+jPMr2Gkad6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+SLWmEYgtuttwBP0qbMJw22X4AeAt2rhGJ2bFaUPRG0=;
	b=gg5uzbFmfqPavYLsatRbfIHnHO5Ceh5VsTQFCQC9qnU3GkIBE4avvLmpYHgZb8IgD1sA
	 F5i6H8jf6a83IuqA9hn5VbC8J4/cOFDXqolEvtfdC1HlBqI4pwvAduxPC38oINyJlm0rT
	 sY5ls1b4TIPhLPgnTO0M00oIaE87ms6G8j20uTn0KOzRJ3zEWMycd6nb37eJ/bq5zzBTo
	 r0TYO9cqKT/lkGtTAv/c/E3jfbqXzFuzpsEx0MERnywxONzslnSCIcvQZFC8VisNjC+pg
	 YlRwfBunv63WPkE03DClMISB4Ez17fL9uCL8UhQEU46MqtyvCccDtERplpWVmgFBiuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FfW3Pif5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F36606A31A;
	Wed, 23 Dec 2026 06:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FfW3Pif5
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 003D92004AB;
	Wed, 23 Dec 2026 07:18:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798006687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+SLWmEYgtuttwBP0qbMJw22X4AeAt2rhGJ2bFaUPRG0=;
	b=FfW3Pif5PJJPnsv8DeC1UMbJCAgBPunyxZlAO+B1GDCpHjL5k4JXGTj4iIEcdsas0l9K3N
	44JDek1Ej+BP7GfkSXrBnzgP+BjZ8VyY+oTAE/YeNQpDMERep/vBITU5nIZhVx5FXpq7hU
	j0gGcXtufEzKwQzKyIJK8FJF/js/uXd0113OialDSocJERNdlcPEVQeSnJs/1IEo500WnM
	UYLEkqYGDxlFrK9R/q2Fu5ZXlSX8wOdU6saIeffPxCU9SgL5zDbpJq1rNgm9B/MePzI0Oy
	xPMIuQpHCPSDnSdpUwTCXyRMJbv22m+JP6kW+dK25Le1CZpnh4H/N4EHbzGA/g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798006687; a=rsa-sha256;
	cv=none;
	b=Ff23QPaaqLw7+XBgbmBtJa+NEYEa48mHoB/2x3wfEj4+YRTg/pBpks5nvx2IolWC94IhIY
	NCkN+RCnT4lwImADogu/SaGkgjrTzGaPftxnH/BNLIUUsTp9CibgC7jr2rV8RERGGXPdHP
	cEchKN5xeA2vF8L9YwOp6FmFllAi5r+O7SOo+twj9ikLjr5uLIbRoMZsXnA+BzcuMT/Vuo
	hDi2/BzoOcU+x+tgHlKRbydNR7K61etr+apwt8U4CERjaS7xfeJfRKKUIyx7e1jR2yjnHO
	8wPMuJsPZQR3zFtm52MmFkGSXA/fq5DlNRhdrLV6khTWhxYKRL0Y7pN6ti8icw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798006687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+SLWmEYgtuttwBP0qbMJw22X4AeAt2rhGJ2bFaUPRG0=;
	b=UtcQPEZE5Sjm5aEFdaTJ/eEGMutiHcNad/y5xRC0WyZdwy+nXtW47VcbR3mXBEtXm8ZGe0
	jiEhF4vjXPDBaFWoUgT9TfoXnyivTHuOI0bN/6cNuN3U0Fhld6ntGxBl2hTvmdEgdq/7+z
	xczYP1q0dkNNqW8Idoc1LnmLWRm+rM5149/SmsGH7GLXwYtzf4bYAJQ2AAxyX5dExFJGBY
	XAvVuAh/UskJqDLBfa339hQa3rJshe3HKOsHdxu3U7Ux7pskjWB4/vWTQ6j7ReNTazgADV
	sJFPMnHwuWLdw44aOA0ktjN+MaEiuHHksaes2TEBs1NdHtb0DSlnC/yB7Ug0pg==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id D8F3F1BFFBE; Wed, 23 Dec 2026 07:18:06 +0100 (CET)
Date: Wed, 23 Dec 2026 07:18:06 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: linux-kselftest@vger.kernel.org,
	Robin van der Gracht <robin@protonic.nl>, linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Shuah Khan <shuah@kernel.org>
Subject: Re: [PATCH can-next v2 01/14] can: j1939: transport: serialize a
 session's state with a lock
Message-ID: <aytnno6CQI2g5afR@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
 <7ff406b6-50b8-490c-89d5-d892ef2ad895@I-love.SAKURA.ne.jp>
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
In-Reply-To: <7ff406b6-50b8-490c-89d5-d892ef2ad895@I-love.SAKURA.ne.jp>

Hi Tetsuo,

On Wed, Dec 23, 2026 at 09:26:17AM +0900, Tetsuo Handa wrote:
> Do you want to address all at once in "can: j1939: transport: serialize a session's state with a lock"?
> Or, do you want to split into several patches?

Good point. Your patch is the smaller fix and fits stable, so it should
go first. I'll rebase this series on top of it.

Regards,
Oleksij
