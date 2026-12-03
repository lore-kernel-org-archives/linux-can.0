Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297736;
	b=MHC8NOL9ewxdxnsbE/HET5JzLfLY04vXvRGCi0dbGnsTLMBUJRkf7R8gtwPGsKCSGXvI
	 dU2EZT0IXTdJlLqANffiYBmxSXhUeMR8/8ZOXigEU72mlru5YFUCtwAXX3PZOU+F6cf4u
	 a55apSNFm1n/S09qyaPwgkV4OUDnmSGNJ0g/NLUQsrppzj04tCiC5RJll/U+i2AK7oXhn
	 A8g/C+VnCj0pY2ffw2rn9CmUnhZFCDAyoGcRoZaqQD8h/YQRymI/rwvZnvwF80Q6smIZj
	 2hJ4vIy+3B+1e28XDDktrfH1SIIutVUipt74nVUDr4qzjgTkqlzO6mOFcYMSTxpTQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297736;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=i7WvsrrgygZixL84q6FhRDspWjHxI/AhfK0vLuNxdvz55S39+4K/HyGJsvbUg7wRkee5
	 C7f7wpzqqe1z3+mzKChmNVSkh5wqpQGY8oqLcs7x5ymXjI68M1m35nW9sgLL+oEn5BUxA
	 crTEiHy6zExgo6vikYq6pICVS9/3tJOgMgui8G7r01x83N41uU4VpZSfXm+9Qe7X5FGmQ
	 kWN0CaIJ0cT9/thjd2bwUHGsnUMHmQ/kCJiWPacDI72VfEeKxkcB3KncD1DnOYm/LPAKT
	 zW4mFz5nNRKbUJuRnDQ7hpZmtVS0ma+JcB7k6Y9zrYYB5sOZatzkOYjjzycxqfMQ2sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="LR/ioE/3";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B98606A32D
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LR/ioE/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297734;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=NpbqJszcp+tQCY8uDZXV8co7feJo9+NeJp0IlBDpmfpa1v7K2595L1ajRJZk3D//tW2pTv
	xwfJ40YqUVhy7MahPvZ8uYVHaZBqbfZYVxEFOE/FkrVj1Z0jUzT0sI9QIkz/CLusOQUM/2
	+07WWP1Ab1xyOMFpWtzsE9xnpRJbhhs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-wyvys4ooPQ-szM7x8ckiaQ-1; Thu, 3 Dec 2026 11:35:33 +0000
X-MC-Unique: wyvys4ooPQ-szM7x8ckiaQ-1
X-Mimecast-MFC-AGG-ID: wyvys4ooPQ-szM7x8ckiaQ_1796297732
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so7468068f8f.0
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 03:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297732; x=1796902532; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=LR/ioE/3QNrSVbOSomgwfMTWsFn6k9FOo+svtgRlDlnXl3CRpBOfBFFpVbFoJP9i8C
         YwXqHEr1PKxCGOQVe9uComDmKUcXHCYYUJmIGL5bmgiCau1gOy1Dd0dRV5Jao+2940zu
         dS+2yKANXlCsXIONt+utgYVPYLm88WDPzncH4MIm5gjpCxUrjSQ0EVOjgPCpDn9/vaAG
         VqUfW0344AWdAodInM+ZZtx9Gj72qNygWD8jNVadgABTO2fb5wEUdboScdgVOjL3e+2k
         Gu6rI/0abqDo6OH4jTKhz7ut14LdpmjPyvgmLLj5/x928GBXi2CaHRK9wsfAYp/NAqn9
         n2Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297732; x=1796902532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=bXE5AML3SSIbYfmwYu/3Yd3yn/Gm4tS/aB5QquNKkvCgM6Vlz1g/jQaq5y+1VHlt1x
         yBm/liPO5sTcdmjFkZAYUQMLRDV3WbKlfdQA5ib8Cx7Mul1jsyDVa3NgXT3IJA8omTV4
         p0h26Om37w/04jXdGmtQX8t3AOisXBMhrUW2iJFz1JV6EABjfF1XOMXxaRsMh/xF/fTS
         k/ViQnqilDfyqHquUxie2Fh//TYS1oIeQNXpV+Oc3tNvXma4E/h1TwQQ8eYY2DUSOBlB
         fdsG569M7Nxq08QQHl5SlOufQNoS/lXnyjNJm02xlWv7OaRsnM0Tj2YKTIlMGgylwwEO
         mPPA==
X-Forwarded-Encrypted: i=1; AL+hErFZv/qDkRG/eVs8ZT7fogMpsHEE3gAay6GLf7WTKb2ktl61g1dj5aNDhvY0306Dhxqm96OyXfWFiLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zTqMo4kQvNmULkjW1G5bwq+wyeyRFMuQG/JkASrs/xtizaISu
	7L6PHbQfhOAobtqeDGsio62Z8lshTNInswA/R6YONFKqdjIFEzv7nDpxD/RZDbfRkfy2XNdO5mt
	s3zlutnoBnrwUnRWBYp1ZUC7Pt/n4P/sGZyYscKi0NyXomSbXXeosiSs/ft84jQ==
X-Gm-Gg: AZFdTZe8AEszbS0s5P8Wa+aOhPfE+pHGa7E05PTxn4lmYZfcti5qc+NSMLeTRi+Ojva
	Pixvno4X0oRHmU7gK3o9t1pidQCdbzkCgLmHsDHgWB9V753RHHYmSMVMfbevZghz3/6SyUIjJhB
	i9awUSAedXBDBo7EJ4OAcqvmdRa6DeKSbEG3g0zI1cgCGPDqdiVzub1tdZ62GxVChh9PCVKJrlH
	KfRkqrGtLUt4VWtI/EYawBCQFlYtmTnQskuS2eZlnEGfBMkbmyA5DUgtZoK4x9LRqKvixwGJ7jB
	2rc9TRAtIsSNfwZ/UZTt3P8OeyCUX7ZQVDEBw33oKx7c4dMI9Ql5kGlyKQqN1RT1qdJibLxzU8N
	fXnjH5P6Enk/4wi/R1tGdJLsRy3aWzJR711Kj5X/Dqw==
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735334f8f.41.1796297731780;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735263f8f.41.1796297731174;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm104975835f8f.21.2026.12.03.03.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:35:30 -0800 (PST)
Date: Thu, 3 Dec 2026 06:35:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Seonghyeon Lim <forfortuna@naver.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203063458-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
 <20261203033538-mutt-send-email-mst@kernel.org>
 <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>

On Thu, Dec 03, 2026 at 08:19:27PM +0900, Seonghyeon Lim wrote:
> On Thu, Dec 03, 2026 at 03:35:38AM -0500, Michael S. Tsirkin wrote:
> > > +   virtio_device_ready(vdev);
> > > +
> > >     virtio_can_populate_rx_vq(vdev);
> > >
> > >     err = register_virtio_can_dev(dev);
> >
> > But this means device is now enabled on register failure.
> > You have to reset it on failure then.
> 
> The failure path already does that: when register_virtio_can_dev()
> fails, probe calls virtio_can_del_vq(), which starts with
> virtio_reset_device() before deleting the virtqueues. The same goes for
> restore when virtio_can_open() fails.
> 
> I can add a note about this to the commit message if you'd like.
> 
> Thanks,
> Seonghyeon


Ah, right. No, no need I think.

-- 
MST
