Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444078;
	b=zEYYiTi8MfGksWRP626WdMkjoKDBvQ++On5PmgfC5UyGcQRDfr8F/7rEQs0DxhXYXjHK
	 UbelUUivLuHSLnuYaVEq9ndyCyxvG29NnFiGMwe6ELjKRhRsE4kVrIcbm5GaZykDBT8Ev
	 NHT+c2meGEgENk92GuZtjdTFK5oG+KzBmcdaTZe6Fqq7hRYvQEecD87zq0F9vFVGH/K3R
	 OzFmyackydsKYXSelF6oilDpkkcorn9ct4Z//pxGO/n09WgqCpjsfqiHdyhg/rWfApFo9
	 AkDkZfUt2KgSfVrzYNZMNccaHEG3cmMp2se1KwWIo9Vb/DQyVk2owD+cMTx+EmpWqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=ntgmD5wwKuBIfGnYgLHASrVR7OAJfANjo6CCLZpFb4t8PIhme8YcxPV7rCIBUK7Nu3UL
	 WTl6A39SxyxxC+xnmTXIIBaUQ9qHhEEd77lOYCFDyuw3rOFlruxgf5zzJj7oT7CeIl9ln
	 2C9u0aIDUDAmTneDrK1KvIgbkPv4MCQryMhOm8O/msJB4Gb9C7mQa9jL+rYLv7/ViHRPO
	 tqLrQeN/eItlwP7avtuOdAPls/epDaZCfyLv+pnl2u0mJHIVSImco1Gi31uKGCoP0Sg0w
	 gGwLH7l18Ifwr/+8PZmAwnqRW7Qb2m8KN0z4IxmiZmg2IuTLFPf++h6TGl1DBw5Pbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7ouzyOG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LFRA4TId;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE32606A33B
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 18:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE32606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7ouzyOG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LFRA4TId
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797444076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=b7ouzyOGMhk5krSzqEHmEszUsCSZOLOdzXBhl7FcTP84e/OBjA07fMkGOUPIVwtH5d7OPC
	brgYsF3gGwhOOKE309fB16ND4iEaRi6o5WC/Ynmw7ZknNMJgKeXH//t1kIMo1fGjSICuNf
	QIDxU5RvLlLEBmwJlpafuirfjSWDQdo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-yJp6FB7yPiyo55Nxzjscaw-1; Wed, 16 Dec 2026 18:01:14 +0000
X-MC-Unique: yJp6FB7yPiyo55Nxzjscaw-1
X-Mimecast-MFC-AGG-ID: yJp6FB7yPiyo55Nxzjscaw_1797444073
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1452044f8f.1
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797444073; x=1798048873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=LFRA4TIdAnvf5U5BZDzcff5URORFA1uhN+Rd3j8cYS/dwIFYxlVeZM1uaOsmu/0XN4
         ZD88LC6eP3DmpuBj/QWUASQl3dBU9h9OKTdN9bGCwBcJKHvWNw1zudPJwhiMBQkNoIpk
         1U4EDknHn73O3IyeRKr9jLMljsTru1otj17NtDIxPZmXMep2OfjTbjTc9cLpEeeNhfL4
         JAu3YKafXVzftVkUjQbkmjSDHdwki/NSkKX4QNK5AkHqskYYTA1stt2XPGYFp8HV399O
         QON2K58r0IJ7ovVcpYl2Q4HGp4+0oOR51zA0GIqrSp6iR0+gDeniqxNMiYop8Q0ndHMm
         H4dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444073; x=1798048873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=MLVhGh3IBhc8pBSVVDEqwImecajt1FCAF6U6tk6eDamPOSkRfKSUmXGQqhNOMAQKJL
         7TImf5+u5h4nBnmPtPR1z0y/sAtlHuzcvhbbsyqAV4jjyO6TtSkkhKEm5IRC+O9Y5Hu+
         Bugo1wSjH4qEWzFn4uVFNv6vG23Ma9DnYpc5+YycOwAaIHx3yyr0qdfV2PLyYrxYegl4
         wHzQEPE9h0sS0WWFMujex5OJJLHjlkp5WkobRCtD05KuthuZQL/bmz0J/WKuOgSlfp8+
         Ajlgt67ZrSCd+Z9oZ9yQAOZeN7mG/GH43XjIMemqubV2clbV5nQKvi0+nRNHfpKMmvQO
         Qkug==
X-Forwarded-Encrypted: i=1; AL+hErHKkhHHEKIINMP74VeBKZcUf8Vb5VS59g+6Rd7w3lPkbyj1peHqE/o/rdtAPCEua9HL7RrTvJc9feY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMm/QkxAqul7BpPhZIL8nJiZXoH0JA+rvtK8jIMBEDW6FfTJVi
	JdhHwWe4wCedc9hqj2KK0isT1zcNBYlD7uPad5DO7gooZJvtetI1QaHTeTHKFIZ+Ns01f5nncjt
	tu5K+we+yQcwu1yx3raSqRpRQLBAm2/jyW85TArAHWJEJcx9lf182c11OcoVc9g==
X-Gm-Gg: AZFdTZfmr0PmNadxQa182ujx2qadaUd955yV44F15WtaclbegQl2KpKcQr6/loIKIyG
	200f3F+eNAfBky9wARg+7afoSMlYZKfYjIcPtly1ZxuFBvKPR56nrz8H+eBIhDDOwT8GxsJWypK
	FtZXDdg5S87VAuz6pLX93U3yhEVlEwjuyHWQ/4O4Acz4dinX0WdQ/FaSrKIrhmSI13gV7eAsbls
	pCZuTAMxRW6wXVDES8TIoW+kECSBrxypZTngjLwSn9rH40UqLavnficl+ubm5hvVksOye7E1BMs
	xPlGOTQxx8TPgIukbrodUf+gTAPLVeoM2/5FgE6Nzsl7U6CbJKRt8Kq4VZWq5Pb2B2wPH0fCqk0
	h5Gwxy+BvnNU+jEw6Q2l1FJQdKwCH3qFOvIJ4G12DhcdkbjKy75R+
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974956f8f.1.1797444072929;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974830f8f.1.1797444072116;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm6990469f8f.31.2026.12.16.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:01:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com,
	linux-kernel@vger.kernel.org, kuba@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device in
 del_vq()
Message-ID: <20261216125638-mutt-send-email-mst@kernel.org>
References: <20261216175511.99239-1-elkin@google.com>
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
In-Reply-To: <20261216175511.99239-1-elkin@google.com>

On Wed, Dec 16, 2026 at 05:55:10PM +0000, Elkin Cruz wrote:
> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
> 
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
> 
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).



Please rewrite commit log yourself. I just can't read this style
extremely verbose and skipping important detail.
Format to follow:

	Currently ABC this is a problem if DEF because GHI but JKL as a result
	MNO. To fix this do PQR as a result STU.


> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> Changes in v2:
> - Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
>   virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
>   devm_krealloc, or virtio_can_open) resets the device before
>   virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
>   per netdev Sashiko+Claude review.
> - Rebase onto next-20261215.
> 
> v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/net/can/virtio_can.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..2326b9bf4813 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);

so init directly with the declaration?

> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));
> +
> +	return err;
>  }
>  
>  /* Function must not be called before virtio_can_find_vqs() has been run */
> @@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
>  	struct virtio_can_tx *can_tx_msg;
>  	int q;
>  
> -	if (!vq)
> -		return;
> -
>  	/* Reset the device */
>  	virtio_reset_device(vdev);
>  
> +	if (!vq)
> +		return;
> +
>  	/* From here we have dead silence from the device side so no locks
>  	 * are needed to protect against device side events.
>  	 */
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
