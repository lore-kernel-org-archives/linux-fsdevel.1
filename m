Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797306427;
	b=AMWXRQPQ4bPzFUN1+TaDPGZPgySJ1VNiBmzrwSRlmsm6SeMcEmZPDCrgGoOSDYjvWGbl
	 gumFaEPA6RVkiRpIzNwABnM9pb2aPkcrfgFheS/10EWSDXQEvvSq6/ZxgtVc6hZNDw3Lm
	 nHf22HQhPlHH9G4PcI1RWsen4ozDKAO03y20csN6TJ76eKhPCjQebadSVRaEGFEGEBUwO
	 8ryD5jGgbzdLFMm31P9PST7Ad8D/wOS3/KTsjDxRCvh3la9g0jQDZcJymE1ssbWL4X++6
	 ctkONlUF1CaIcYbfCV1ayNiheCWXlljSmrWtB6aZrlSduMNxKIhO6yUesUnrcXHuHTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
	b=n1W+4unbwq2DXODbaMYKslVkVk806Zv0q1LRJ/OtECcXfBiGPu4SmyAMgx9CytvKLvcc
	 Ne+pGZN/iCjou2jjUKkT8gWkutpshLn16Nvc1aXUxt7YHB0nX+DIqaHj8fXxA4C0V5f3E
	 Yz7t6Oc7/K3uJF1ZONFoyi/E2sRQEmPKE7sFy9IotBPNiMbq3xk+bmpU4mMYfXtKktFFr
	 0ck5rtlhGTTR5hT9ISKCpvPUjABnd3iyXAoaiXxok9vO/7AErgqlAjxTo5t6Fdej/7XrR
	 8RObgg3D7o7/2mK86O5fKK7eVyfJEpMhPau5/1XuYUUiGkItqjKBG30ChzE4u+RguJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOCtCWWu;
	arc=fail smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74796606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74796606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOCtCWWu
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c7445cf85so152781cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797306425; cv=none;
        d=google.com; s=arc-20260327;
        b=IaQPULeKbmp+vdVA0J++/gjY1SBVL3p0pa+BOoT9iH72G0XZCkgMAQcSZpNe2DG7GN
         nP/RrDwXX4j9G9RyYSlaxcWlTZs/GyhUHMrjaR4u7xjsDvfLZZ/Xk6Bd7lKSGVsnFPbY
         q0YtyMD09hu2uksTm7815jV/vnL1kSgyelW0gUTrklNYBVBJdAbax5J5ws+syVfIkB31
         xjp2JVHykTN9ECBPzmyUM+3W4ElH0Gfq2OwnwTD6ybz9WF3Ey+kqTCHEaKp3dcKE7msJ
         wSZiqlwFXKAbPwVRZdfFGAgN191EJqaxAvNG/6HxUtCBTy7hlZ7Grp/+0mIJPJ9KBlON
         2Y3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        fh=788OrKCLRcLXv7GpHdiaUBj/ymAjjB4BLsboKAomftM=;
        b=G24WZhC8pHSXwgu8+6tzDHCWY9D/dMHjbnCAPQB20x5EZoqaCbIruWlan+rx4iiBBS
         hsd03NaU/PQgHXf1e81EdGpp3tFIXJP8iMZQO6VetBxqDPZIO+SuDZUCDN6alQs27p5e
         mCj3ZVdP4kwIZZhtLdgh+5BS3LaE98D50x9QqMN1mjSMPPkWGfeRrV9I66Pee6yqXu6N
         NaGLEm8aZiFA5hF+GPczsCRm7tDDFlYoChB/0BhuBRBqkqLfzCQ7oz4WDkRdtZC13J6m
         IO9U0a7ZzkPVc+CWgAGtfaQzgDgt7n6AKAlyzEE5l89dbJcAnSkIVMmBEwXvLq1JXIbH
         0Uaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306425; x=1797911225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=VOCtCWWurab2YZWiwhgvpI8I2BFuFqCp/hicqLn1DfTjdyfo7p77iH+nOHrKGA6aH5
         aUO+EYQZsX8C2MhDyu2Ya2S+pXzOHj2MdZ+1SxgjjpVhXnQf9NT+WJDzkmtSxGdGyxEp
         dd3liR8a9hndFBjTMGukg0xBWxwREecTbRiHdMUL4c7eFrOgtgYaknrWhTL7OM1uT+hO
         Tri/TBFzBfsAeghzT8o1bYt1dRXoVI7kv+ZzPXA6J0dkbkNk7UyHVMYaEgeLV1lMmwfa
         ce0GdLcFWCQpbRh0TNfKNZhDqhudCXi1bGvD/QdzZuXTT8rB5XE9KRS913cyGDERbYlj
         2fFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306425; x=1797911225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=m+MRLa2ybkyANYocbnU85GD2PbNhN6kbPlYJ/XhU4OwXQP9sJLfUsyIBoy2Ld74svR
         Hr8sUiLDSxI6WZ4b7XXjSI89vZmplAFaVf1iffi6vvfTk9v3JSBGeobqPmWpUxHBOPRe
         GxFwRMYc9D1UaSXSqj03BbuO0LiZgYpBYaX5RTYLZBxoi+PLY00QlaxZsK24YckJaK0k
         smEYSztk0XSbR6LC8QoeUQcUDUiyASnyfMRB9PXJgMl4SBNwxRccyvO6shF0lcsBJjk2
         kE6bPIl4qAUr8lYD1RAqHiwIH+frLTgNG7ZTG7ZAj0ONxyWWHB6eetHz95RzyRNbjpYY
         O7Rg==
X-Forwarded-Encrypted: i=1; AL+hErH4aQMbD3AF6kFa4+TctGa+20aREik7l54wv7IaFmx91rcz+ib/8ZFdImV6+8o86R9MzEp2sMOjuHS+J8H6@vger.kernel.org
X-Gm-Message-State: APuU4Z/mwJ+bdFWkjyMFH/0N2aVKf3+OUp/OuhuwvbGsPUI0OYKtBIGa
	PofMOrQqUIUjjxLGibP5ZuYxdB4h9gKuubDlBto/47QVqYkRHLRM47WXctK1204slwx0I3xYZ77
	0018DaFNg82MS+JfXQVvEnvDT3Diu5C9Dyc1F6jBLbz01pr5JTIk3Ku4CCxqYmg==
X-Gm-Gg: AZFdTZfsPTJdC2THAkr+z8d2BnM6xCU2Holf90kTMqsKSXT5L8hNO9y3X1MvstW51ud
	lOzTjtmoO36Bz/XtHLMqjaRWn6AQNsvdVx0yaN348321X/RExnm7WfZFD70MWFDv8RJPd8VSLHk
	t64o+yTQFyjWYIvAminU9k6iuddivfZ7JkBItadpFPFXXLW5POVO0i5bGjHquOWUqG8L8EUp5MA
	db2wV5MSG8tDFQOI5Rf+19CBgieXqk+Q3NIBStJjqJer+8A41Vsg5Dd96S/ClYP2AC/J6/MyE+1
	BiP+jMGNI9sRWNMEiOpAb+HKqyc++YlpfHSZfMRuQZ7wABvq2jNx8u/ctVDsdsQP/FTYpu3ZUHV
	BfFSC7FRVyYlC9s9+a39A0PFhXrEr0Z/Dd8tXOdSuT26ZamGDocIAhCoRsfxEHuPNy6nN5DeaJz
	zRVj4rocBxuwtwtjeUoOd6f44cvCBnc/9sD6eK8cx4X7+zXw==
X-Received: by 2002:a05:622a:992:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5602f3acd0cmr6019451cf.16.1797306424799; Mon, 14 Dec 2026
 19:47:04 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com> <20261214162237-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162237-mutt-send-email-mst@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 19:46:53 -0800
X-Gm-Features: Aa3M54o1Vjxn-evnOxdHY9-W5Gwj5_1pSlgIQzXy-9cZA0eQEmOHwN3Tw9G5kEc
Message-ID: <CANruzcRZB-kmLP=VWMR4cakSXWB8imVquJAcX+OAaxB886PEJw@mail.gmail.com>
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:23=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Mon, Dec 14, 2026 at 03:04:45AM +0000, Sourav Panda wrote:
> > A virtio-pmem guest can ask the host to flush the region, but it cannot
> > tell the host that part of the region is no longer needed.  The host ha=
s
> > to preserve every page the guest ever touched for as long as the device
> > exists.
> >
> > Add a discard request, negotiated with a new feature bit
> > VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
> > discard_granularity, the alignment in bytes that offsets and lengths
> > must respect, and max_discard_extents, the number of extents it accepts
> > per request.  A request carries a count followed by {offset, len}
> > extents relative to the start of the region.  The device validates ever=
y
> > extent before it releases anything and completes the request once all
> > of them are released, after which the guest reads zeroes from those
> > ranges.  The status word, so far only zero or non-zero, gets named
> > values so the device can tell an invalid request from an I/O error.
> >
> > The driver does not trust the advertised values.  A granularity that is
> > not a power of two or is smaller than PAGE_SIZE, or an extent count of
> > zero, turns the feature off, both when features are validated and when
> > the config is read again in probe.  A discard status the driver does no=
t
> > know is treated as -EIO.  Flush is unchanged and still turns any non-ze=
ro
> > status into -EIO.
> >
> > Discard requests go through virtio_pmem_submit() like flushes and are
> > serialized with them by flush_lock.  A call with more ranges than the
> > device accepts is split into several requests, so a failure part way
> > through leaves the earlier requests applied.
> >
> > The request is installed as the discard operation of the nd_region, so
> > device-dax can use it in a later patch without knowing about virtio.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
> >  drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
> >  drivers/nvdimm/virtio_pmem.h     |  5 ++
> >  include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
>
> Please note any changes to this file need to be
> accompanied by a virtio spec patch and sent to
> virtio TC mailing list.
>
> We do not want feature bit conflicts, they are way too painful.
>

Yep, my apologies. Thanks for the guidance. Here you go:

https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

>
> >  4 files changed, 163 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> > index b99679611f5c8..1b13d68f2ca0c 100644
> > --- a/drivers/nvdimm/nd_virtio.c
> > +++ b/drivers/nvdimm/nd_virtio.c
> > @@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_r=
equest *req)
> >
> >  static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
> >  {
> > -     req->resp.ret =3D cpu_to_le32(1);
> > +     req->resp.ret =3D cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
> >       virtio_pmem_signal_done(req);
> >  }
> >
> > @@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >       while ((req_data =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
> >               virtio_pmem_clear_inflight(vpmem, req_data);
> >               virtio_pmem_wake_one_waiter(vpmem);
> > -             if (READ_ONCE(vpmem->broken))
> > +             if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->re=
sp))
> >                       virtio_pmem_complete_err(req_data);
> >               else
> >                       virtio_pmem_signal_done(req_data);
> > @@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
> >
> > +/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
> > +static int virtio_pmem_resp_to_errno(u32 ret)
> > +{
> > +     switch (ret) {
> > +     case VIRTIO_PMEM_RESP_TYPE_OK:
> > +             return 0;
> > +     case VIRTIO_PMEM_RESP_TYPE_EINVAL:
> > +             return -EINVAL;
> > +     case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
> > +             return -EOPNOTSUPP;
> > +     case VIRTIO_PMEM_RESP_TYPE_EIO:
> > +     default:
> > +             return -EIO;
> > +     }
> > +}
> > +
> >  /*
> >   * Submit one request buffer to the device and wait for the host to co=
mplete
> >   * it.  Takes ownership of @req_data and drops the caller's kref befor=
e
> > @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_=
region)
> >       return status ? -EIO : 0;
> >  }
> >
> > +struct virtio_pmem_discard_request {
> > +     struct virtio_pmem_request base;
> > +     struct virtio_pmem_discard_req dreq;
> > +};
> > +
> > +/* virtio_pmem_req_release() frees the allocation through &base */
> > +static_assert(offsetof(struct virtio_pmem_discard_request, base) =3D=
=3D 0);
> > +
> > +/**
> > + * virtio_pmem_discard - ask the host to release the backing of ranges
> > + * @nd_region: region created by virtio_pmem_probe()
> > + * @ranges: physical address ranges (inclusive end), validated by
> > + *          nvdimm_discard()
> > + * @nr: number of ranges
> > + *
> > + * Sends the ranges in requests of at most vpmem->max_discard_extents
> > + * extents.  The host releases all extents of a request, or none if it
> > + * rejects one, before completing it; the ranges then read back as zer=
oes.
> > + * A failure leaves the requests sent before it applied.
> > + *
> > + * Return: 0 on success, -ENOMEM, or the error reported by the host.
> > + */
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr)
> > +{
> > +     struct virtio_device *vdev =3D nd_region->provider_data;
> > +     struct virtio_pmem *vpmem =3D vdev->priv;
> > +     struct virtio_pmem_discard_request *vreq;
> > +     unsigned int i, chunk;
> > +     u32 status;
> > +     int err;
> > +
> > +     for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> > +             chunk =3D min(nr, vpmem->max_discard_extents);
> > +             vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> > +                            GFP_NOIO);
> > +             if (!vreq)
> > +                     return -ENOMEM;
> > +
> > +             vreq->dreq.type =3D cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISC=
ARD);
> > +             vreq->dreq.count =3D cpu_to_le16(chunk);
> > +             for (i =3D 0; i < chunk; i++) {
> > +                     vreq->dreq.extents[i].offset =3D
> > +                             cpu_to_le64(ranges[i].start - vpmem->star=
t);
> > +                     vreq->dreq.extents[i].len =3D
> > +                             cpu_to_le64(range_len(&ranges[i]));
> > +             }
> > +
> > +             err =3D virtio_pmem_submit(vpmem, &vreq->base, &vreq->dre=
q,
> > +                                      struct_size(&vreq->dreq, extents=
,
> > +                                                  chunk), &status);
> > +             if (err)
> > +                     return err;
> > +             err =3D virtio_pmem_resp_to_errno(status);
> > +             if (err)
> > +                     return err;
> > +     }
> > +     return 0;
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_pmem_discard);
> > +
> >  static void virtio_pmem_flush_work(struct work_struct *work)
> >  {
> >       struct virtio_pmem_flush_work *flush;
> > diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.=
c
> > index 3e06ff34c4afc..f654c4b0af283 100644
> > --- a/drivers/nvdimm/virtio_pmem.c
> > +++ b/drivers/nvdimm/virtio_pmem.c
> > @@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *=
vpmem)
> >       vpmem->req_vq =3D NULL;
> >  }
> >
> > +/* Read the discard parameters; false if the device advertises unusabl=
e ones */
> > +static bool virtio_pmem_discard_config(struct virtio_device *vdev,
> > +                                    u64 *granularity, u32 *max_extents=
)
> > +{
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, discard_granular=
ity,
> > +                     granularity);
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_exte=
nts,
> > +                     max_extents);
> > +     return nvdimm_discard_granularity_valid(*granularity) && *max_ext=
ents;
> > +}
> > +
> >  static int virtio_pmem_validate(struct virtio_device *vdev)
> >  {
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >
> >       if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
> >               !virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SH=
MEM_REGION_ID)
> > @@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device=
 *vdev)
> >                               VIRTIO_PMEM_SHMEM_REGION_ID);
> >               __virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
> >       }
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         (!vdev->config->get ||
> > +          !virtio_pmem_discard_config(vdev, &granularity, &max_extents=
))) {
> > +             dev_notice(&vdev->dev,
> > +                        "invalid discard config, disabling discard\n")=
;
> > +             __virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
> > +     }
> >       return 0;
> >  }
> >
> > @@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vd=
ev)
> >       struct virtio_pmem *vpmem;
> >       struct resource res;
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >       int err =3D 0;
> >
> >       if (!vdev->config->get) {
> > @@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device =
*vdev)
> >       }
> >
> >       ndr_desc.flush =3D async_pmem_flush;
> > +     /* The config is read again here, so it is checked again */
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         virtio_pmem_discard_config(vdev, &granularity, &max_extents))=
 {
> > +             vpmem->max_discard_extents =3D
> > +                     min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
> > +             ndr_desc.discard =3D virtio_pmem_discard;
> > +             ndr_desc.discard_granularity =3D granularity;
> > +     }
> >       ndr_desc.provider_data =3D vdev;
> >       set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
> >       set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
> > @@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device=
 *vdev)
> >
> >  static unsigned int features[] =3D {
> >       VIRTIO_PMEM_F_SHMEM_REGION,
> > +     VIRTIO_PMEM_F_DISCARD,
> >  };
> >
> >  static struct virtio_driver virtio_pmem_driver =3D {
> > diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.=
h
> > index 81082a4a215b3..82377a1ffe902 100644
> > --- a/drivers/nvdimm/virtio_pmem.h
> > +++ b/drivers/nvdimm/virtio_pmem.h
> > @@ -68,10 +68,15 @@ struct virtio_pmem {
> >       /* Memory region information */
> >       __u64 start;
> >       __u64 size;
> > +
> > +     /* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is u=
sed */
> > +     u32 max_discard_extents;
> >  };
> >
> >  void virtio_pmem_host_ack(struct virtqueue *vq);
> >  void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
> >  void virtio_pmem_drain(struct virtio_pmem *vpmem);
> >  int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr);
> >  #endif
> > diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virt=
io_pmem.h
> > index ede4f3564977d..2698f7a7410a2 100644
> > --- a/include/uapi/linux/virtio_pmem.h
> > +++ b/include/uapi/linux/virtio_pmem.h
> > @@ -17,6 +17,11 @@
> >  /* Feature bits */
> >  /* guest physical address range will be indicated as shared memory reg=
ion 0 */
> >  #define VIRTIO_PMEM_F_SHMEM_REGION 0
> > +/*
> > + * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the=
 host
> > + * to release the backing store of ranges of the pmem region.
> > + */
> > +#define VIRTIO_PMEM_F_DISCARD 1
> >
> >  /* shmid of the shared memory region corresponding to the pmem */
> >  #define VIRTIO_PMEM_SHMEM_REGION_ID 0
> > @@ -24,12 +29,29 @@
> >  struct virtio_pmem_config {
> >       __le64 start;
> >       __le64 size;
> > +     /*
> > +      * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
> > +      * @discard_granularity: power-of-2 byte alignment (>=3D PAGE_SIZ=
E) for
> > +      *   discard extent offsets and lengths.
> > +      * @max_discard_extents: maximum number of extents per discard re=
quest,
> > +      *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
> > +      */
> > +     __le64 discard_granularity;
> > +     __le32 max_discard_extents;
> > +     __le32 reserved;
> >  };
> >
> >  #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
> > +#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
> > +
> > +/* Host return status (struct virtio_pmem_resp.ret) */
> > +#define VIRTIO_PMEM_RESP_TYPE_OK     0
> > +#define VIRTIO_PMEM_RESP_TYPE_EIO    1
> > +#define VIRTIO_PMEM_RESP_TYPE_EINVAL 2
> > +#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP        3
> >
> >  struct virtio_pmem_resp {
> > -     /* Host return status corresponding to flush request */
> > +     /* Host return status corresponding to the request */
> >       __le32 ret;
> >  };
> >
> > @@ -38,4 +60,29 @@ struct virtio_pmem_req {
> >       __le32 type;
> >  };
> >
> > +struct virtio_pmem_discard_extent {
> > +     /* byte offset relative to the start of the pmem region */
> > +     __le64 offset;
> > +     /* number of bytes, non-zero */
> > +     __le64 len;
> > +};
> > +
> > +/*
> > + * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
> > + * multiples of virtio_pmem_config.discard_granularity, and @count mus=
t be
> > + * in 1..virtio_pmem_config.max_discard_extents.  The device validates=
 every
> > + * extent before releasing any backing store (e.g. fallocate(FALLOC_FL=
_PUNCH_HOLE)
> > + * on the host file) and only completes the request once all extents h=
ave
> > + * been released; subsequent guest reads of the ranges return zeroes.
> > + */
> > +struct virtio_pmem_discard_req {
> > +     /* VIRTIO_PMEM_REQ_TYPE_DISCARD */
> > +     __le32 type;
> > +     /* reserved, must be zero */
> > +     __le16 flags;
> > +     /* number of valid entries in @extents */
> > +     __le16 count;
> > +     struct virtio_pmem_discard_extent extents[];
> > +};
> > +
> >  #endif
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
