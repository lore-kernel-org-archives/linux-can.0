Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474788;
	b=Uj7DMll8odVZguS8hhWpY2VidVqyelJ4zwxsjKiauzFmt6NbHI+YHtusS+htBJ+Y6MU0
	 eaKLvEl3Gm9N8kUWeadG+PJmKeOFXhyVR8Fl0HCALFQDnDd7CQC6eK9jo1d0vk9LDIPMS
	 +3z30okABd6Q1FtsKWtJ858JVOfh1XjkFLfX3WKDqWck4zxUWmu7O12KbRLU9Jtjkz1bt
	 MxCEUe5xOfNWMQbz2SFyIqno5yC/QPMy+OZiQA4675h6eJe1hXG21m8muNFTzps77LRrP
	 vyeU5ilQHdFSMXtjv+ZKNdISJy9NUsfMqTMYcp7qxGpSHkmg8uFXhiWVSCNE8PeFfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474788;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=u0S7/iW2v2NTEPxrWz/z6JNI+LgsIxaRdY+vbs7VStVQnMv4GcNK4JWufIWOYUhS7/Xm
	 OcAobx+SckkK/4GTYpHFtMHC+aw34c/2cYqJuwupxWdEhlDZBWu8D1okeaft1+Y5aq2C+
	 UN2djHWfbyPMIOoJZbQt9/9Pri3FtFt9CAAlUGmOGhsECUbmNrPYyL00t4mnf2g8hAmOY
	 VzLcnwJ+y+7o4l9dwb8A9nqpWmOsA+viS6WoKAqv+LIaXxz/O8gk90hi2fkIYk5Y27UU1
	 Kn1lCKtIEomag1bI1CPOMU3kw5LARr7C0ghHX/0b6D+06+b0PrqD64IW07cA8ywp7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L834wLaK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8E5606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 16:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L834wLaK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798474786;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=L834wLaKPXcrbnKOZFRa/XJypHqSnnvgoLOhclX9akTnnx2H9ljvvTljKFev2ZzLKz19aZ
	jtjfpJUifwgNa4DiCc+WevV+SkU9ItC9W7qL1Jsp+G4E5JTUk3C+Xg1nafxoOay+FRMTDG
	MY2j9ZRhQjYQb62rI4wFr6AUFYeOE+A=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-633-LCgK9J0PMIS7KngRImnraQ-1; Mon, 28 Dec 2026 16:19:44 +0000
X-MC-Unique: LCgK9J0PMIS7KngRImnraQ-1
X-Mimecast-MFC-AGG-ID: LCgK9J0PMIS7KngRImnraQ_1798474783
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f16611b2f6so857260f8f.0
        for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 08:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798474783; x=1799079583; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=ZztzN9fwVnMXUWg6rNBdYAuTzQ5R2gW6IMY6oaMnUtwUnKypoC00ybOqY6DWEXrKQT
         W2Js07y81kAG8pT1nt7Xmj9x+DHYT8g3uZ6XkfHztmDgGrD+Zac1ddrdo9e1BGKs/CE+
         8d/kc3BqcqRFNqxCRtP/9dD0nIjVJ8PZJ1TkRu3zELptN6ohKjfZ2ZwrlnM7tLmumu7X
         JvgcqGLumIJ9wGXniZxLJsvloFbM41xXMUCdSGwacGP7ao/07vfBIJepa2VyGnpyMVXK
         lPvHDYhPFKh/oDF8Vkx9WESbRhr3ZbnjxVFyLdDZ1lfG41lyekTP2X2MC8xvxgV7zZxN
         bYug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474783; x=1799079583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=1lV1GpbkgaizUNqJRIM4Jh5cv1Sv2DnBbqzyFlLe3RNvw0UuhJxLc7XcY57t6FRXsd
         Nim6UmGw61DqqP5SgHmLx+oMN4ImUuz3X529X+hCwhnuuMkMwhBIvkgfzkLs/hcIpqpE
         gWHVdijTLXPombz3ZBR1jKPw22s8CrpGjE93PVJn1Z0VXrHiS/9bouRgol5ZS6OaItFM
         AOz6DithXM1Es+5U/7E3BnQ83PAb3zu0Y9gI/Ju8VBSNlgAk05/rlKyvNqxJASadX18r
         HYN4xDbQMGQV2z4R39raWqoHbl7ivgq60x5E8d46rzqxwfbOERCjHUrv6C8ZhkBN99K7
         X43A==
X-Forwarded-Encrypted: i=1; AL+hErEviIB9KnjQAD3QIpi4felEU9biEaPbrhv3gW8y8CMdkNRP5uHx0Ihn4dXKeDlbk0jXH6D1Ay/+WWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFqzfwszwaAOzKS0ZPjz/HkrRGcJOnzmULs7cSxyLBnl18Kobw
	cPkN7xtYLaZitngDcva27O1WHnoMqby7b+oEFEtFlXvQh3nOBWnP80oJTy5R+5VnaHr67z0/zGD
	9uSB39JQoAcL9HDe/W4LDlSSay4Y0Vq+klp6q38uNJoqAbI0GEoeQyO/fpBaraA==
X-Gm-Gg: AZFdTZdUGrC34cr0z8TpPg2kVu3ZbkpIWn3XQB8DBPL52pU7wybvU8KLJiZCv2i80Y5
	Q9oAxNDOpcdPITZH6edtLZv3JktQZHyrVyTeu3qrDQ4DeS5GYd+/xqpjulHE4CNa+EJWIdG+Aup
	XDYOJJHOZCQBVD7YCiDCIiftDeYJVc5OHLyKzmYdnvS/Z49EECwTCEjST6JT7PwxsX298FqrAId
	DnkAvsV++m9URcd6mfvytCTXen9gmLV09q8LLhTU8MnC33rWKot0xJN0ByKIuZGKA92Hbpnd9SU
	lH8tCvX2c7z8jkrT6BMRiKTWxD8Y9cdTpQPhec6W4Tg3/kcFvgOmqSJraribYrlXoywTNFazpET
	o45HoyfA/jWPgpqXcCR9W1GIjsM1QnWn8h6mTflBMOhUu1QqEFfa+fwTS
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551395e9.0.1798474783405;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551135e9.0.1798474783039;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm565918685e9.1.2026.12.28.08.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:19:42 -0800 (PST)
Date: Mon, 28 Dec 2026 17:19:34 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] can: virtio: fix RX/TX stall on interrupt before
 NAPI is enabled
Message-ID: <azKMFvd95rdGxv_u@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>

On Fri, Nov 20, 2026 at 03:56:03PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_open() sends the START command before it enables NAPI. Once
> the device has started, an RX or TX interrupt can arrive in between.
> The interrupt handler then disables the virtqueue callback and calls
> napi_schedule(), which does nothing because NAPI is still disabled.
> napi_enable() does not schedule a poll either, and only the poll
> function re-enables the callback, so the queue can stall until the
> device happens to send another interrupt.
> 
> Schedule NAPI once after napi_enable(), as virtio-net does in
> virtnet_napi_do_enable(). This processes buffers that are already used
> and re-enables the callback.
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  drivers/net/can/virtio_can.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..9055d7e43235 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -116,6 +116,19 @@ static void virtio_can_napi_enable(struct virtio_can_priv *priv)
>  	if (!priv->napi_active) {
>  		napi_enable(&priv->napi);
>  		napi_enable(&priv->napi_tx);
> +
> +		/* An interrupt that arrived while NAPI was disabled has
> +		 * disabled the virtqueue callback but could not schedule
> +		 * NAPI, so no further interrupt may come. Schedule NAPI once
> +		 * to process pending buffers and re-enable the callback.
> +		 */
> +		local_bh_disable();
> +		virtqueue_napi_schedule(&priv->napi,
> +					priv->vqs[VIRTIO_CAN_QUEUE_RX]);
> +		virtqueue_napi_schedule(&priv->napi_tx,
> +					priv->vqs[VIRTIO_CAN_QUEUE_TX]);
> +		local_bh_enable();
> +
>  		priv->napi_active = true;
>  	}
>  }
> 
> -- 
> 2.43.0
> 
> 
