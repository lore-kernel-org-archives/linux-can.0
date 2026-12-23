Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007363;
	b=4gNRlEUOEoiTcBQANBACiaPLbd03hmnt4qKejZMek+cGc718QXVLM+m6U4k/SRwUXyd2
	 GCdVMDu7xYlR5vZQT/lEGIzkAeXcknVzdUNpOMEV5rDNo/TW0NZxyr2Eu9uT7okl62pY5
	 WwRZJ2pQ914uHlR9PpjhgzaKTtpHFj0hKFYhnk/KGQJzRyBWWbSiIZ7ulihdntfR9AnGB
	 N3sXTh0+UZSGJA6L0YMdc7LcMkehA03tQJPW0CmYNNn9SbpwrOmrRaEDZi2BKw1TH9WJ2
	 yMDxF7AhJVmS+pCkxxxM1LK4/dpoXLPSO393tXW4ZSBWvfI5GQS0mhBspLkg1jfup8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lhoOVEf0KjmRSRVcDUPUCEI/QlpRRauPQN/qcvfASi0=;
	b=iliRMhcwCC4SHVSOmGj6BtmFoUorlemEwATsm1az/ae507tctuzJ6O80ECOl5JJEZlQP
	 bYMiEACWtoSdlgJ57j5xWNaJZMetExtb4Z/xg4xhUA4UXi5R+QHRSa/jQ7C5LDOYDTQvc
	 dxFPm5zImQ06KWnCJRt8rhMSSTsIVjco1tCeRgxBDz1EkZiYvU/jLsREuThxs3+kk48T6
	 fla5QTrt0AjfI6FuXPTQcsUtWFWCu9XqbDJVrAPFkJfJIxviFTiT7QRcwbBSC51zroL9j
	 4hiG3AAoNywdTXXqhdwxs7BJOT6Y34joaeKZqh88WAATQscFp11HPxVwqUAhMZDUV5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KAnSz6hV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88F8606A334
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 06:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KAnSz6hV
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DDE91200194;
	Wed, 23 Dec 2026 07:29:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798007359;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lhoOVEf0KjmRSRVcDUPUCEI/QlpRRauPQN/qcvfASi0=;
	b=KAnSz6hVjd77cWA62b61hNmr6AWWP1oJardptnQF/JtuLHsHEVB8PWYzbiJNSUQdo8381e
	XJCQox2w4Gx7KJucxWeOad0NsHdImDa7f/zE/w+HP375WzvudZkQ5S+m0UTEgWQS6iNNXM
	cxV/oK4lqqj/XFkLvn7WBIJDywoUfiHJJ9XIjZrVAJbl93rbXiOjiY8SEm2kWEP6EKnHeI
	5bvRjtbwNKgySTwdLqkKNAlwNp1NfxEsLK8edQZ9B0zCM0iEaSwLLpeZchWAhElf4RzhJF
	FKEURLDDZ+ETwIyKF0Ldcizv5NILfKJtZGsVjASYaTn8DeiXdRQBF1o0wOu2aQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798007359; a=rsa-sha256;
	cv=none;
	b=Nb567/5sg01kd2ly6N4LNouW7beNJGD1Z7DhFw+zgXe6Hm6qFttfbGERfRWas47se2JJWF
	SpGr8q6wWmWSCZUb4hm0bcLbLsaXa1eC2F+ejhasDd8uIc+kw9PU+MCFBD+VP0afy3KPOh
	REStkmwHlc4G6V1zeD6Y69cg8ihaNOMDULhj0f0eeAbi3QwsqDUpOg6rrYmpbggX5T4xPI
	6Pv2OLbQAUiV8tyHekzSbj2jOsJeroGY/MlsW7ZmirPW0vcbtyl+Zrwj7Fk2ZB+ShmaMsM
	4QCiz3ReDPeBiUM2fK+3/DMFvLM4czrUr1n7DTF6yQzc0zxNpIdUDJbn6kZmVA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798007359;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lhoOVEf0KjmRSRVcDUPUCEI/QlpRRauPQN/qcvfASi0=;
	b=Jmw/8G7z69gJhaw8yl+GZWeczZfQ1EU+pvqFO9Cakxot1l4UM532CcrY4RWqYl6nz0JxTk
	lvRkLNy6ooUXnD6vXg0fcpXDI7izEp9BEKj04eEReFrOyuXrBGGPbafMzdfCRqdSJu0XCn
	EhzwHeVpqKb6+O55sXqVTegxWPsvhaPrZWfgl7OjUUFbzFUK6P8cSgp+XJymDcrcdijWx+
	1oX3GcAYkkWPa6x3qq99pAwue8dN44OBJP/Rvi7MYn/1rH5/ypZxN2i5PVT/xFtbatQEsD
	TLy6kgYagYP/sCVXZiprYHnjkJKSHxfRUjkwV0YkmaYLDWC4mIwwDoqT1sVwPg==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id BFCA21BFFBE; Wed, 23 Dec 2026 07:29:19 +0100 (CET)
Date: Wed, 23 Dec 2026 07:29:19 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: linux-can@vger.kernel.org
Subject: Re: [PATCH v5] can: j1939: fix "struct j1939_session" refcount leak
Message-ID: <aytqP_D-5fJ4MESe@pengutronix.de>
References: <ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp>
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
In-Reply-To: <ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp>

Hi Marc,

On Mon, Dec 21, 2026 at 11:57:10PM +0900, Tetsuo Handa wrote:
> sashiko is reporting that there is a "struct j1939_session" refcount leak
> in j1939_xtp_rx_dat_one(), for the do_cts_eoma path forgot to call
> j1939_session_txtimer_cancel() before calling j1939_tp_schedule_txtimer().
> This leak was confirmed using a reproducer [1] generated by Gemini.
...
> Closes: https://lkml.kernel.org/r/179653427229.3144.15628492792888012475@kernel.org
> Link: https://lkml.kernel.org/r/e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp [1]
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can you please take this one for stable.

Tested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

Regards,
Oleksij
