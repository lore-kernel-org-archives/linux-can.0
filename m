Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=zCIbG2gSYmt4DSSWhPV87qMgtUMXTpIXOKnWitF04kA6s8fYL8xsW1FWzhJUhzG6uwu4
	 IBHzUZiFjeF8C/A6NU9Ixlw1h+VeoqwjlnCE4tVNXUAMjuGIt1Ys9A64pJrRYcOThDSHt
	 +xbGY+vsdlEgsAL3Sr8SaejMN3hOqZ2G7OCw16BDALPHIgAR3oa740VVP2OLWSCYh+Iu3
	 DkMQcsHJ4ZwpPjL3kE1yIS20lODw8z0qQfrVxbZbU3XVYTduNuR9NPWO7O9grhaZ51ApH
	 4qm7npP2A+p4PgooW3jw1MioSKaDNkjjRHdALlCtYyUFB7LYxNDdeIJuLaIaEHDg9BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=fDSHgGIWgNuwW0asRq1pjEAOQwQ19aaktugBv/FF92kWzz3MKMu2l+I0zSvk3Y6ZAbA+
	 IVSrpf2+FAB5Tfm59Vvm0C5S+WawtHqJVxUio1U9eOarEeM9H2FdJUGoSBDWOpALIGj7N
	 EpOtc9k1aFD6sILWt1JEz3czv4fwysCgR6v1XqtmGtKKM2fynrGHfiR/EBIWRqGBz7N2W
	 +mQKmEvKK7wyOOliPmIdc9WrVae8uk+UvzYcdFH+faAeS9Fmcl9xCO104GnX/qvNg2pLb
	 YJ3IUMZqdaoZZliYOadBgkX1Tki+uqiXHKZM6x0H/MA2oftExHTlv32hBewRDnrttaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3DA606A696
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D3DA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso21949686d6.0
        for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=Ond97+AaXRxF2LX3uoTCnD0etFFXP/khNq1cM5sPzkWDVZ8CsQpYlTlsdJSkFzaW5f
         tSHEWvwMyDECsY9MFtC4MmOAK+49q6Sszyvu3uPNndJ5AEh35x6N86vxcp4XM2tWAzHe
         BJdcMl3uOvW9Jy0zrGOLdz1av5zSc/awBqlssXx0hj0XZOjImzVUSyaxl51L0o4r8pNY
         +8qLCUrFqTjclZzG/QOyQdrcX4nMtFea7VsRG5lKBRcF0AUrEC6BQzJqQd2QbMP2Sbfj
         RbcaGjwbZO/bBb4FZX7GnDRsmfZqPzuEgJ5HRTNHd4Ln/K6W5u1zMOZ5XVxdYeoAteQV
         GZ2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=E5woPjzjnoYmAFDVMzkuNYyYh2YnD70dIw8rcUh3A0Y=;
        b=pmaUg3Ul7LrF28168bjl8ORsTiYrpcW4ciAJ+vdWZx2Ex88/rs9/qBYWw2vJ+MdhuO
         zA7mQ+VmcsB/3+NsxvIkDTPVdCuPr6XpKG5hJ6qMllg8q6NJ940HXNJXyaSbaStt49R9
         6zmMls7mlog8zUUm9dc91KJOdkuRYIkcsutn4DyH7qULdnnnKpByXPSm/PYjw7pwcbt6
         pJEjSz6RT6qYHKuH09COIAhKxXVEOX3R7H4VeE0xaWHFha1U0ofmf8bUTjbn6GUqCOlX
         6RW06UNI6EBPj2LMFx2iaR9VCXuf1Q2Y/4pithYvcSnviorNK/YuY8oO4s2Yw+cspVbu
         ZweA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=VbXdFgm2/M5aXE5UDh41IZSbSEzdvUUQnyYalq73xDY8iCagtNHWVjskhUrG0dEjaf
         0YqW5x1X5wHq39c2JiUA8PyCHGog3p6/64FKuHwOh/MsRDIPWszppZH9jA4VHPOfQPHF
         P8XzICGMQAqhWiu2HiwSA9kFQg5YrJPwjpicZhkvg7HKpf5965X2D/FsEl91cst985P9
         hRs5GcyK6su/C6b1laXcaJ0Jnzkse/YUmVlamOAaMzLebCmtKwJU17n6viGJRHxjBLxH
         ATZa9TvRqK4E41y75C2p+H7t9xmjJu2OuWwrlvA7O0KD1KVjhQyiWw4eO87BS1+iuYsL
         HUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=NwiKOP931uhQgbA+CPEUGB4iIz7DIRkGRegcsTtCcY1rJMhBslU7ZYcXxZ2TnhsVNu
         qtBfCPWLz2XA9LVGTnizxAmr41itOG0BWnlYHv3HH+7KDArs831KZ4Mzoqnjp1yHyb+D
         MjHCNI0uZizcsduqi6MOgABhfdhCdJWywFPQHzM/DdCbT3mNlcgsULqJbd2yFF/50Yqx
         YEDxbWSxTmHQmIUt2nr5r6p60uThFPQkI6YZmenRN4u6Gc4CwBX6oG9ePxwJNWkJNPgK
         ga/s6KgrjqlbI5eOomA+X6wt7LE/EHUIY6t7Ggw4GuycZCbLOJfHp1ZHzBOh8NuxzVtG
         Waxw==
X-Forwarded-Encrypted: i=1; AL+hErEN88ZevivtAuYQ9ewyKM0OqR02IxZ1Qhk9/iDyQsZhQJrObyhm0BYWlFcAokdknAe6yNtz62kSyZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlTs8Mp101GLvxJ1MLrxdTk2M2ocOkMe/kUm7+Jj/zruRlo8Ks
	t5PQFqKFM4WTlaEJQRuYHAVgcT+xZ3AwAhOb6RApeDEpKNCh6NgAmCvTXa16tC7A17rBuwy6mNY
	6cF1DLOl/daqenHcxhVQuE0TSjpE499k=
X-Gm-Gg: AZFdTZc53RyncGnaRrElgtyQGqwVPr6VHfSyfhy0V3mJMEe/xVNIac9TmpVBUvsqmSe
	uEWzjt2yX/+VlC8Hct6DasgXpIFOXzzdefligwsQxIW24uk7fBG+iBYUE6VRdsbkjlaVET9oipe
	E+aa7V0wgehgeZsAIye28YxojInNKo9eTM59L+yHrEsykstUmq70tnc1qlloEke4t3T480FCkQ/
	TLOglCtNJZyNjGcL8dcdwGReEoceaaLEn3y1vFEp7h2yATBROu3i8WHRpn6A3BBue/R2Bo6LaaC
	fqOILaNhMmde90zdEk27Frl2bgJPC13a+NYg0GDdoFVFAhC6WLo/yB/5ljaDTy81+87XLY0JexD
	i44PmgzGGnEC/j2w4z2WZznbg6Xsk9whRJNln0jVqPjr9LVgKXalopV2OunM=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue
