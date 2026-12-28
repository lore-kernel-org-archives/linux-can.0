Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472434;
	b=I8T/bmspFkUreBRvQtNqfyPH90lY42mWKBQ4seyA1z3c/FCJMPdC5FJzy3Smb9r6b+e0
	 AZR5IlaTcgUTVBhju425lqBpEVfn8WVa1TfxuwN0PTkRHd/HCnueIFN0NPOEoF3Yl3izD
	 sIRJTpWIX42K5uUfv9bW5TQ+pbQjkKItl5HwCYxLmu/gNnvTbjulJsuGEEUndSnYw98RQ
	 KFhxw4SRYBGKSW5NQiiFg3djl4fW2fjjCGDjG6vUVsvjKFWeI40QkLPM8KmdT+U5D3tvF
	 xswnh4WgTwJ8Axn0VHn++/H167j0a8Y00FnEWAmGX3LAVwfzcV7H9+tagTcvVoxFNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472434;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=edYSbacXMWFHZiDE9cN4aryk55ojkFqNj/vIfkkl1ZyXf1S2Zo4AoBbFp7TJijHE0yoz
	 nDaV+Ga1jPMMiZpU1qrVI9q5DIMZ7SgEDrVqIVEaiCYOSWA+g7/TapEDwp99kM/e6sV/8
	 kiniFyZe4A3MfZGLRDRF+GnahJPEIwXaUaVKTAivYul3ipd7u3XWK+p60IPHlZ3ihx7yX
	 MNukhAQ5euPynXJvSO1xRK0oOoOtCc1YJBvTKStEjBz31rdWxpUN1nJNM+PUpS7u7Ltec
	 V8AtZn++jnOeWsFH2FehpRrOlsBoKLUtS/5AioRQ9j9LIVtNsaoDazpWAifYpiGMgOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KQSndYZR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E62E606A682
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 15:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E62E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KQSndYZR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798472432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=KQSndYZR77iexr4KJnQGigtJnZNwuy1DzCZAhokp2t+u7U2Eu5Ra3gdraHO1oITBAr2vQY
	y/iQk85a0Uymo1e5LynvP9nuAKIT/4/dZk8OKnUzZFcUqv2wOymC8rGezo/BtvAYvt8c4O
	uxW/NasrUCBloZDB+0WGLUMkcsnYn8I=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-39-VUp-mhufNT6Eq_rqSYg8yQ-1; Mon, 28 Dec 2026 15:40:29 +0000
X-MC-Unique: VUp-mhufNT6Eq_rqSYg8yQ-1
X-Mimecast-MFC-AGG-ID: VUp-mhufNT6Eq_rqSYg8yQ_1798472428
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so3320644f8f.2
        for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798472428; x=1799077228; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=Hf4xFOM2bjokZECHnOxOpxkwE/hN1X3QKNYxybDhx7RNg3fdBDsVEegHcrNoQ81vYe
         cTw7MVzDxGLM9woUs2bZRyqqWuZgt8ZAy83upufL+3KDoaX7r/l3QfzSQ0nnTq84Ea+z
         7RGOB1BlYoASRu8TTw5MI4fFPuGEBEDEaslCi+o0o2mz4hxZp0uGpRDFRTmQCUBs/DyY
         J8PzC9MAwsBoGrclLR9QGDAedRTGpMoUfbxtRSDLV3+WNSDzAqi+p6COMtvXJ/EBtG0h
         pskBnGK77N9DpMJ3hjHq/HZYI6muhYrjKv0samMSr5ffrPC+CQueMrszaOYJI6JRGAua
         5zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472428; x=1799077228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=Tb3fKQT17tLwUycswk1rZPjgQYsDgAoJ66Fgn+cqff1uDF8xNNVtvxdLa2YLY6aase
         3dkg1WaKQhGHXvSXJE7GAzx4M4ODcOR3Tw0XIT0xBX4UK55GiZQ+1erN7Bdu+rN677e7
         /UDCubLZESNH60TY9lRT4MMeVYaP0LlRPJdEPyJ52GPQOkwVjK9nA104MO+Q4D46p1W8
         4Hi07gdXauGUtlWJVS7Q+XH/DW62N4NIIzTvL3M1N1ZsekwUg0pDx9ys1qQn5l90LS0X
         W5w2cn3V//3YNTAQs8yK6tngHzhBHGtnfHOT94xrGDicY0hSxD3RrpzSa9fB1/wbthlA
         GIZw==
X-Forwarded-Encrypted: i=1; AL+hErFn3PHGhKjBKGCOLVKqn9wDyH6Vkba580YYu2RgWvQOnG2GYN1GI9ycb76Cs0+8dWkiBVxzb7YKOVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjYML0dUwIjaW+pdgICmlh/vGtRVU7BGqPIWOwA7q0CKx6EGRC
	Gr9jhJbjT7miCbRb2bC/Hq8bcqIluZbERFLBS1d0AOrcNW1NeGY+l+SgjBZEypIIwPCx5LUtO9I
	MwsXu6zszuVv4rzL+WpjcuYa9qVufLlMnu13yHOrdx6dUxs4Pkx8SaVRK7lFgaA==
X-Gm-Gg: AZFdTZe8DGJYfkfwFB9z9fw4R4XlGYxv92H5lt05Nt7VturH5Mv/aWcBfkXf8JsY0o5
	S5nEVf5Ja1Czex+F9RBQCSw90EGQjvPBe6vBaMr2D/1XW7QaKeAlyli9pj4LYd2vCYTQuMdvFhs
	kHRL8uY4myeg5MkV2jAC06nex/WCmSE16YtUtqbv41PKHzA/HmFOxw6KxMUEQ98Jmh1qqB0npFp
	EaM5lhhS/tX/T+mkboXNPVpvbky2kNawq9NoyZq/4inJcc5C9rCOnn54Qd/IbuH5hDceZibV8Ax
	zptWR7SZM1GehHI50ke7WiSWJVDz3YbfwuPatJaTLVt3+HJngEwAecG2lyr5iIRPT6CQj91myut
	Q783gShT2m6XPNak4TZZTmSeByKaCj8hRAKro+0rY+FLvoy8XlQ9WGJoj
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648436f8f.23.1798472428517;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648393f8f.23.1798472428090;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm2415209f8f.12.2026.12.28.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:40:27 -0800 (PST)
Date: Mon, 28 Dec 2026 16:40:18 +0100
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
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <azKC4sNaUUXhVsKT@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>

Thanks for this!

On Fri, Nov 20, 2026 at 03:56:04PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_probe() and virtio_can_restore() fill the RX virtqueue and
> kick it before the device is set DRIVER_OK. The virtio specification
> does not allow the driver to notify the device before DRIVER_OK.
> 
> In restore, if the interface was up, virtio_can_open() then sends a
> START control message and waits for the reply. DRIVER_OK is only set
> by the virtio core after restore returns, so the device may never
> handle the request and the wait never completes, which hangs system
> resume:
> 
>   task:kworker/u4:5 state:D
>   Workqueue: async async_run_entry_fn
>   Call Trace:
>    __wait_for_common
>    virtio_can_send_ctrl_msg
>    virtio_can_open
>    virtio_can_restore
>    virtio_device_restore_priv
>    dpm_run_callback
>    device_resume
> 
> In probe, an ndo_open() right after register_candev() can likewise
> send the START message before DRIVER_OK.
> 
> Call virtio_device_ready() before the first virtqueue use in both
> probe and restore, as virtio-net does. Config change callbacks are
> still deferred by the virtio core until probe or restore returns, and
> virtqueue callbacks that arrive before NAPI is enabled are handled in
> virtio_can_napi_enable().
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  drivers/net/can/virtio_can.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index 9055d7e43235..549e8d789d74 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -925,6 +925,9 @@ static int virtio_can_probe(struct virtio_device *vdev)
>  		err = -ENOMEM;
>  		goto on_failure;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	err = register_virtio_can_dev(dev);
> @@ -979,6 +982,9 @@ static int __maybe_unused virtio_can_restore(struct virtio_device *vdev)
>  		virtio_can_del_vq(vdev);
>  		return -ENOMEM;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	if (netif_running(ndev)) {
> 
> -- 
> 2.43.0
> 
> 
