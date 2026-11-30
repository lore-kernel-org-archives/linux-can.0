Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037791;
	b=5p6cnC5CfHDYaTqM82DYjRyMMUURbEvaOg7VVRFKOOTxG0JAZJwgtsuxX2u4ZLcwcKxZ
	 mqWRMR4FlzqGeLe5869kISwuO699OONAybyq074GjM1Cumyly0Y4OW2XdDhwVMV8QF/VZ
	 VswJ9aRpM6u6pEj5pelGRsL9n9XxhH+4rzgvw28WunCFDsEqbGcYhy61CutAFnThe5Kjx
	 6DKfqIqK+wqOeg5ZbEg+cXp/jJ+8TAFKd5wu+fj8VGIqUWgQ0yzwrL1nqA3M39DFdRad4
	 HiCVlIyi+md+FNpgSlIHYe06EpKbX6Ar4RuOPaAl1SYOFhwZBMd2uTUPdUG9kkF+o1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037791;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QsMtgRmhYS+mioLow0e9zCLvKspM+OKCWdoAoXwVLfE=;
	b=CRzWu/tJGfLt97vtz4Moaw2B/m7fwLeCDAnVk3+pGIhB5nprMXYK8PJd5QnmPKsB5Wun
	 tPlbT2kUvaOVczCZu7VbzBvmP6MmvEXYhrhm3vuBB08XaAPeZnP8XgbhRbfX3YjeYT8n/
	 AMWmbwjs5FkVEJwQ4X12Qnr9b5oaUlC9kq31RNu8EFY9fQoPConrCFeNXsjv+rjf4eNMj
	 qnCksbIRUiiF0Drhvu7PUsKKBR8Z1KgTwWUTeU3vm861N+xhFsimIsTsP9X+hf440c5Uv
	 Uzhr7+ox+s0NiBXTxnAL6Efuu3oryLCdmE6azUtCTB0WkWEjRqqq9r70CY/BmGS+4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU1SwK94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA2C606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 11:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU1SwK94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127801F00898;
	Mon, 30 Nov 2026 11:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037790;
	bh=QsMtgRmhYS+mioLow0e9zCLvKspM+OKCWdoAoXwVLfE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kU1SwK94v8rymQrbn8I6d5A8NVUTYkHcIC68br8aBKM6GjzEKRE9pxpDT9sAWkRhc
	 /UQE5yxY4r+SP5F71VLfDZ+d91mM9vIdiGnj3c2zBY+IT6Ty8wr3RlFSlMMZhZmhU/
	 3NEchsQw8IyJY4g9IgiO7yP5IZ7/YFqiNkwGJvXHRA82bD/a4dfH+sgfA0gjBj5dF1
	 uUv7SDFDCZbfD0z+tKcNTRCEhUe4h6FsTiwlgDSpgaJDvz4QVE4zBgeiMB5fE+k+r4
	 cc7pU12bNTc+P2y2BMUo052Fh3qPbAYxPjDRNVcK/cZSRzVElXsuB04arIn4iC6hCK
	 9+0ZZUoWj1OvQ==
Message-ID: <7064c83c-c234-46ae-a09c-7ae653fb38d0@kernel.org>
Date: Mon, 30 Nov 2026 12:23:08 +0100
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
Subject: Re: [PATCH] can: etas_es58x: fix devlink leak on probe failure
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: mkl@pengutronix.de, linux-can@vger.kernel.org
References: <20261128135423.1298105-1-haoxiang_li2024@163.com>
 <fe075533-2dc6-44c3-8226-491aedc21866@kernel.org>
 <5aed7937.c5a.1a225ef2456.Coremail.haoxiang_li2024@163.com>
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
In-Reply-To: <5aed7937.c5a.1a225ef2456.Coremail.haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/2026 at 07:12, Haoxiang Li wrote:
> At 2026-11-28 23:12:09, "Vincent Mailhol" <mailhol@kernel.org> wrote:
>>
>> The fix looks correct, but with this, the if branch looks nearly
>> identical to es58x_disconnect(). Couldn't the clean-up logic be
>> factorized in one location? For example by moving those three lines:
>>
>> 	devlink_unregister(priv_to_devlink(es58x_dev));
>> 	devlink_free(priv_to_devlink(es58x_dev));
>> 	usb_set_intfdata(intf, NULL);
>>
>>from es58x_disconnect() to es58x_free_netdevs()?
>>
> 
> Thanks for the suggestion! I agree that we can put the cleanup in
> one place.
> 
>  es58x_free_urbs() have to run before devlink_free(), and preferably
>  after devlink_unregister() to prevent new devlink operations during
>  teardown.
> 
> How about moving es58x_free_urbs()  into es58x_free_netdevs() either?

Yes, this makes sense. With that, you might also what to rename the
function from es58x_free_netdevs() to es58x_cleanup(), or similar, to
reflect the new extended scope.

Feel free to adjust the parameters accordingly.



Yours sincerely,
Vincent Mailhol

