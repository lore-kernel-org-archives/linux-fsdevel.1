Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198026;
	b=yM7+dK6VhZxGgPKSCrsuKifUX8gwLh40Rd3jBbP94kkQUi1IzMvjzrBfdg/nYHGtH37D
	 tZBcxblGSYqQ0kurl36D1leDv939OUy3u/3arfO7GRMb1YqMIzV6rgvkJm4cshqrgIvEk
	 0iTI3vZpJdoIoqh8x4AWn+nEwLP+DjUWIKe9VoZBYYAZCT9c4ZRdmj9RIrdEBIMiSAVfm
	 Y7N0NiSFIdiN6ESTNWooxFSQbiwjkRW/EWaqv3s28N+lrYyNnxuQlLfJk7BnOZRhh5Z2G
	 SCAXUVFJTEjvMo22UjpWq6Qq6qv8uBKIZcKonNZnpY91DLKJ31eizg4dK+Xy0AqNa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198026;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Cc:
	 X-Original-From:Date:Message-Id:To:Subject:In-Reply-To:User-Agent:
	 From:Content-Type:X-Lms-Return-Path:Mime-Version:References;
	bh=Wujg1dGLGolVPWCKjkIG3NVGDGUml6AZawI1zurLSiU=;
	b=PmZuRD0kfDZm94gnOXkLcCrMFFGFa7To3S4mnqlx/ZubCVBjVFzNzAiy46NnaQmJfpyx
	 xyjqRTVX7XCIG1C9bU1CGbxBjYkqnI8zrChvSI29elQrjbc/+mC+Ig8s0yAme+t/SdlcF
	 6tpbfhpYkV5Eu/z+/ENzUnAeDlOnsngjBbFxyCYgbOLKNbbCO4mvHeIJw66+iE6hTV9/a
	 vrQWzYJ5fRgpo2QTGrgwSzesuwNzmgg7vuGiCMfPK6Ya1PhHD6kaucVy0hcfo33FI2zHD
	 ZuRIuUnTvVrDkg81tOeIwtZOktsb1typuBL4tEBf70Zk0bZJg2TUmYf6NhKU2tyZ4nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ISYygrYr;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E326606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E326606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ISYygrYr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796198019; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Wujg1dGLGolVPWCKjkIG3NVGDGUml6AZawI1zurLSiU=;
 b=ISYygrYreeLSqu0v9r/qpsiykfhK9FzBCqCz8FRDo0I7VgMjXDrZHhchzXeDM12sewZqXq
 RLl+4KhBTKGgwr96KPjXTC0S199SjB9ha0sKQo9QolNV0kvm6FvCGWkUf5FHmWgmbm5TfA
 c/7QElkbQQJiorhMJLl4pdvUiGfI4x8q+ZeuCnqdPG4lNvC1xB676RxBj1p+H4tGFX1Uyk
 3pUktHyEbQsrh1Qiz3x5g2zv3IM5WMdquDot6v12FPq7u2uKc8dJjSf03B57uqXyzYJcrU
 PvR15uUeLhzfdLq6dyHoIYGnzUqG115HVX3x9GyD6xV7s/o3f7clw0fgL2G1iw==
Content-Transfer-Encoding: quoted-printable
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	<linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, 
	<linux-ext4@vger.kernel.org>, <tom.leiming@gmail.com>
X-Original-From: Fengnan <changfengnan@bytedance.com>
Date: Wed, 2 Dec 2026 15:53:14 +0800
Message-Id: <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
To: "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
In-Reply-To: <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>
User-Agent: Mozilla Thunderbird
From: "Fengnan" <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b0fce81+0b176d+vger.kernel.org+changfengnan@bytedance.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201034922.203226-1-changfengnan@bytedance.com> <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner> <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>

=E5=9C=A8 02/12/26 09:56, Fengnan =E5=86=99=E9=81=93:
>=20
>=20
> =E5=9C=A8 01/12/26 21:26, Christian Brauner =E5=86=99=E9=81=93:
>> On Tue, Dec 01, 2026 at 03:49:22AM +0000, Fengnan Chang wrote:
>>> +	if (wait_for_completion)
>>> +		iocb->ki_flags &=3D ~IOCB_HIPRI;
>>
>> One question. wait_for_completion can also flip to true after we've
>> already submitted, no?
>>
>> * partial -EFAULT with IOMAP_DIO_PARTIAL
>> * -ENOTBLK fallback
>>
>> In both cases it's set after the iomap_iter() loop.
>>
>> By then the first bio might have gone out with REQ_POLLED. Can't that
>> end up in the same stall? I might misunderstand.
>>
> Yes, you're right, thanks. Both the IOMAP_DIO_PARTIAL -EFAULT case and
> the -ENOTBLK fallback set wait_for_completion after the iomap_iter()
> loop, when the first bio may already have been submitted with
> REQ_POLLED, so they can hit the same stall.
>=20
> Clearing IOCB_HIPRI up front can't cover those. For v2 I plan to poll
> from the wait loop instead, i.e. call iocb_bio_iopoll() while
> iocb->private is set and fall back to blk_io_schedule() otherwise,
> similar to what the loop did before sync polling was removed. That
> covers the FORCE_WAIT case and both late paths. I'll send v2 after
> testing it.

Hi Christian,

A correction to my plan: polling from the wait loop doesn't work.
blk_hctx_poll() gives up after two jiffies and no longer keeps the task
running, so the waiter can sleep with nothing to wake it. I still saw
30 second stalls with it.

Instead I'd only poll a bio that carries the whole request:

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -68,8 +68,14 @@ static void iomap_dio_submit_bio(const struct iomap_iter=
 *iter,
=20
 	atomic_inc(&dio->ref);
=20
-	/* Sync dio can't be polled reliably */
-	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
+	/*
+	 * Only poll a bio that starts at the beginning of the request and
+	 * carries all of it, and only if the dio does not wait for completion.
+	 * Once that bio is submitted the iteration is done, so a short I/O
+	 * can't make __iomap_dio_rw() wait for it later.
+	 */
+	if ((iocb->ki_flags & IOCB_HIPRI) && !dio->wait_for_completion &&
+	    pos =3D=3D iocb->ki_pos && bio->bi_iter.bi_size =3D=3D iter->len) {
 		bio->bi_opf |=3D REQ_POLLED;
 		WRITE_ONCE(iocb->private, bio);
 	}
@@ -729,6 +735,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *ite=
r,
 	dio->error =3D 0;
 	dio->flags =3D dio_flags & (IOMAP_DIO_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE)=
;
 	dio->done_before =3D done_before;
+	dio->wait_for_completion =3D wait_for_completion;
=20
 	dio->submit.iter =3D iter;
 	dio->submit.waiter =3D current;

Today, a bio is polled if IOCB_HIPRI is still set when it is submitted.
For a multi-mapping I/O where the first mapping fits in one bio and does
not need completion work, IOCB_HIPRI is only cleared after that mapping.
So its bio can be submitted as polled even though a later mapping may
fail with -EFAULT or -ENOTBLK, or the dio was going to wait anyway
(IOMAP_DIO_FORCE_WAIT).

With this change, a bio is polled only if:
- the dio does not already wait for completion (sync kiocb or
  IOMAP_DIO_FORCE_WAIT), and
- it starts at iocb->ki_pos and its size equals iter->len, i.e. it
  carries the whole request.

Such a bio exhausts the iterator, so no other mapping follows and
wait_for_completion cannot flip to true after submission. The existing
IOCB_HIPRI clears stay, so mappings that need completion work are still
not polled.

Normal single-bio I/Os are polled as before. Besides IOMAP_DIO_FORCE_WAIT,
these are no longer polled:
- I/O that spans multiple mappings -- including fragmented files and
  reads whose initial mapped extent is followed by a hole or unmapped
  space past EOF (today the first mapping's bio may be polled while the
  rest complete by interrupt);
- the tail-zeroing bio after a sub-block write ending at an unaligned
  EOF (today it is also marked REQ_POLLED and overwrites iocb->private,
  though note the data bio itself still matches pos =3D=3D iocb->ki_pos &&
  bi_size =3D=3D iter->len if the filesystem did not set
  IOMAP_DIO_FORCE_WAIT).

Does this look OK? If so I'll send it as v2.

Thanks,
Fengnan
