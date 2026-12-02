Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199733;
	b=tcMOOEb1fJ3aoTJx/O0CPSFjCnQR9WwOdfaYVAvIOsH0E8z4AulDrBERB7k4taVlXFvG
	 x8PEsR2TweLN29l5JgmPWvSXymYAwA6gkSid1kCduzCYnTzpZtxff7BSh3IZAFjPAicOn
	 sbTKcPkYX2AsAX4cOoNEJJ30nlDIXuLRlSg0Lq4q1lWRWYYjPjsaS97AOZvkytfrezCEQ
	 csew5hdww0wTDV/K1twFddgqL38LO+IAusabHdaAAXHLDxjFgwFVnC8U7Y2n10enoBeUt
	 UER8X1dzqxiDvvoaToswjpA0SXIaSKdgZgn1dWAW4AnVDWR22pvYnYNKdc2tIWMJlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199733;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zn0V0QKMVm/sBcE+PvjQLwUAcrcUXAix8o6dOlLMAzo=;
	b=HOdnlZUTMkF9D8fK8DD3gu+sJVfuB8WLYiamjphh9Puwl2Vl7pVab24hYf14vp0JQgEe
	 +dJ3jS23ESTnl7mFvyXQASWrC8wEoZHOMVhaitztr6IyUCrDnCp76Hpej8skzrHXDmIYP
	 uSHHDik7yZxSvXtiQNJI99QFKeUdp3qLyyd41RUHVcfi8wd5c7hNX45FWPYt+FvbkhAgo
	 nt/dvkIGMBkypre1zrOlGfzPCx5WAEAmN0rQufPh1JPHqHymskwyi30uVWy9zCbhJGVi+
	 0PanUeYfHHWZO8f9VkfUIRTvEveQNregvsy5941jz/eDVrmp2NaZ20iqEDIJnnRYriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gToMzt7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1161E606A686
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 08:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gToMzt7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABED1F00925;
	Wed,  2 Dec 2026 08:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199732;
	bh=zn0V0QKMVm/sBcE+PvjQLwUAcrcUXAix8o6dOlLMAzo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gToMzt7LLKXxbgA8EKHkbjLrvLxDxJx5JrHNI1u1S4lWnWmNRsoREZNrP8p9CK469
	 zXR0SYAv+wra61wumaFu11E96FxKuCgpG4CmDH25llbYSIoAqlPK3slO99pg+wPI3W
	 IR/fCNw61Qw6oEhc150w2UGxOquiLsgNJ329jJVHrBDoscc2k4IjJBVt4+uN6f5AeX
	 Mg/gTrJYrsI0ZzVSkaQsutxbvxrjPvHH4F/oNOaJ8baTar2hbliYuyXP9yui45cVSl
	 6P+RdymeXVuQdk7IvarPAl9jjUK4ShiIBX/xpuZLuR0KAKi3QTWrQMqn7ufkY0kBob
	 nZa7xN3ta61pw==
Message-ID: <5b7b9e4d-b1d1-496f-ab9f-649afb703b9e@kernel.org>
Date: Wed, 2 Dec 2026 09:22:09 +0100
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] can: etas_es58x: fix devlink leak on probe failure
To: Haoxiang Li <haoxiang_li2024@163.com>, mkl@pengutronix.de
Cc: linux-can@vger.kernel.org
References: <20261201133915.3457834-1-haoxiang_li2024@163.com>
From: Vincent Mailhol <mailhol@kernel.org>
Content-Language: en-US
Autocrypt: addr=mailhol@kernel.org; keydata=
 xjMEZluomRYJKwYBBAHaRw8BAQdAf+/PnQvy9LCWNSJLbhc+AOUsR2cNVonvxhDk/KcW7FvN
 JFZpbmNlbnQgTWFpbGhvbCA8bWFpbGhvbEBrZXJuZWwub3JnPsKZBBMWCgBBAhsDBQsJCAcC
 AiICBhUKCQgLAgQWAgMBAh4HAheAFiEE7Y9wBXTmfyDldOjiq1/riG27mcIFAmrTM8wFCR1O
 HxcACgkQq1/riG27mcJ2KAEAhG19xBSkjiA9dtatvq2WJnGaes4SUmY+LSn7dh1Lf7YBAIwB
 lsMMmigMTk3Qgwymg1nT+Z8z1Owc/TGtRlo4ZcwMzjgEZx4y8xIKKwYBBAGXVQEFAQEHQJrb
 YZzu0JG5w8gxE6EtQe6LmxKMqP6EyR33sA+BR9pLAwEIB8J+BBgWCgAmAhsMFiEE7Y9wBXTm
 fyDldOjiq1/riG27mcIFAmrTNKcFCRUFdT0ACgkQq1/riG27mcLEVwD/VmnQtTf6yhowaIFj
 AjUtwiyQz9ja4NRu9GOvz/pb2L8A/3QcADR0dcxADGsmOiBpN2M9KI7nqdNIq3VPM/3/5fcB
In-Reply-To: <20261201133915.3457834-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Thanks for your patch!

On 01/12/2026 at 14:39, Haoxiang Li wrote:
> If es58x_init_netdev() fails, es58x_probe() frees the CAN network
> devices but leaves the devlink instance registered and allocated.
> Unregister the devlink instance before removing its ports, then free
> it and clear the interface data before returning the probe error.
> 
> Considering the duplicate code in both probe failure path and
> removal, introduce es58x_cleanup() to help unify the cleaup.
> 
> Fixes: 2c4a1efcf6ab ("can: etas_es58x: add devlink support")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Vincent Mailhol <mailhol@kernel.org>


Yours sincerely,
Vincent Mailhol

