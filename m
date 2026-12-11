Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007373;
	b=lT3dOi2luVVhuxkY37JfECI9k95v/Hv1XazqPXYawgH0P6H5K88DQ8456mR9elrJExBR
	 HalfdvEkkgzG+LSMmhhCiIwYs1Ufv2SWh8r8eq7XzwpE5DeuefgFSpon42YeOV7mwT1cg
	 68PHj7RfTr3FHvDDyHBYEG6xqgLoDesII1yJbKPZAyIul9550xgNUBWXHRaYh+4syfWOF
	 /dvp4SiolMfuc+hEvQeWeMxzeIFJTh0z6/4hDtV7OnqG1AX5faggbd1EgsOyt9yfSoaJj
	 cV3g5NDJRusfdQIJnAMk1vkGaD21+aUMkID02DZomRlPHMbAFWbYIRAz/wO326d0yMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=IbFvG82ZeBswPH6ud2T908vchV8RLoE7FZsQV8hobI220ILJWDsK77SYSS9wcrLoeajM
	 W9wIcKCUcAy98T9PZOnvRTvGVsYmL6mxaK8HGiHjJN5e/pso6yR2Rs43ZMbBvMC9ubZXD
	 gETvXnhiw6vrIH6woJJxYeiz3rZL8giVeR33Wumqt3Ce2w4Yj3svwWSNoTHSH9co2mGNv
	 NqOCVWWp6og4fZo49d9DFVh1f4LWd2LJAWq5zUQsSoF5p0UK7zRoQU0Js/H5CAwmFYcmY
	 lx9vHAH9mZTUqI1KZRhnRH3Y6ZPUmGDCcp9qTqN2+Q6RNQ4A0/AwVjWnx/BesyRU58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIT4Kexk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4439606A31A;
	Fri, 11 Dec 2026 16:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIT4Kexk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BFA1F01562;
	Fri, 11 Dec 2026 16:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007373;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IIT4KexkuFJF68UjAbsMD0PMVhhQcN0Nu8vJ742nLj86RZ3064hmdJuXsbQKbeOG6
	 JJs0IHYjDREcEmw3Zs5U/WK7RjR7Wk9DrpV+tvCC6lTHyvWgF6fWhghKXUTOr5NaNH
	 Bc+adOEYlDMJszDIUuugw2qmMoBAmCqHJLf570Rm+LdmazWQc0HKIM/ws8p6GQDH2y
	 S113g43WwUmVHn8YJCiiqcKu9nZVHQ0aSOHbJeP8+YDmCjfqE4dY48LX9nHL1sFUtr
	 2b2fKm2Cq+oCKuFVhKSqkjFtBfIGf2OgnfLwOpYe2z0oM7lagKR9zQAT7ph8ucZe13
	 P5+3bgt4M1+Rw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, kernel test robot <lkp@intel.com>,
 Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
Date: Fri, 11 Dec 2026 16:42:52 +0000
Message-ID: <179700737270.3307.302438633896491852@kernel.org>
In-Reply-To: <20261211164003.4117333-2-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
 <20261211164003.4117333-2-mkl@pengutronix.de>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
