Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091350;
	b=NOaZeq5FwAr1/yOtWC+lu6jO/kGI2poH7ldrJ1hDoCi1c4wkVNPZjaQwXFxv8hJQG6w/
	 SJK55bVH2gXq0BCjRCGHRSbc75sMfj+yQsAOMWesWF2oy0/v875j72knDouj6+XbvVMuw
	 eOko4G4UUYxT+l4lrjdgLu+5508oHXf8LgZHcDBINg7c7LH3XwHCePNnIT7niR425SYts
	 q+VwsbH7E2Pq4qkqKunjBpLnsbTkfU8Veggt3DmWy3RGAEK9cxo2MoBOcX7p132RbP1kr
	 ywkC7AzsaOEsv9h6+buegWiIXTtCO8BXgsOU60gWIblsnQos3KYTYDD653Z+lcgYdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091350;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sSqN9omRvq3C/Pu4tzNw1nN+ww2B0UjZS83Vv9CwTbQ=;
	b=trD+3DZ51/+5kCUQjzGG4evjvIlHChDHj02AGE4VOU1jj1kSR9YVdb3BYuQQOSTBIowe
	 /vLEBWVZYS8mBOqDqKLJEtZ12U9Y67QmMC+/LzzpZmY1W+Ky/GxXrSbKbAHfGEwaH3iYF
	 EZ98Cp50NMzt9a//XlMLNitPnY2Vu2pRJlfGAoqg6pvBlNhIh5UJfXErZ2WxGUIMZn4KO
	 Odz2/mMohw2l1x1eyA6XWARRde2iK+x/bg+flHaHAGXeYBrX+QOPBAdSecHOhGMMWoKqc
	 KioaBp9BIiok8pU8ADaddAK0IezzHtucds+AmuFr7dRjsrsjOlPIzIdchXpLarcii3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=QY+8Xx5R;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=rS22kk9a;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A079606A32A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 02:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A079606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=QY+8Xx5R;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=rS22kk9a
DKIM-Signature: a=rsa-sha256; b=QY+8Xx5RiocnTY2NwdZcaPAMfsh396QLhquEk30kEkMRqEoGmzJqnSauwYNpqSETgJrEpYF1/EP7VrOIGvc8Ef3+VPxqfhn1NltS7xp6tj2uIxx9Vq1WybCxVcJIxhSWl4Ph0WfqrJwc8I0e5kMabte3R/fASP6OIkUfODJ8OT0EqpJwg8QGPKpM3lpK0e8nX1DIu97KQzN+6QnwHEIX4BipEH3qSydwet8u1C5k2UNEIzHqonpk/ooe0i7eAQIHFT9077HXolRUwhDblLPjPaNqWLEdkmT9d/A12nDoguEcJdGVPDg9tijX7htb6a3chNAsxTi0sumcbsOI9sEOxg==; s=purelymail3; d=atomlin.com; v=1; bh=w83YM2pPeiGuQcKCQpQDlsfSF95Z6QxqgDnqWxXMrlY=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=rS22kk9aTe1iVkUar/RLGDsMmYy7mOQjI41LHoNhPClW+KKeOibwnxBRrl5T6Bo8Px8+zox2BCZucBCUNEXR081bxNRHRnYEKRP1nGNCjsyaVILwtu4TpCqwE/AbQfNoBlsgKikhNdUi5+PNxV26t/tFkD4tCMuoQJ6N3RrHCimuDpO27egWjkBlR91ZYsoZWvMgyp39iXNJp93elMt43o63XZ4moBUsoPN1vUZRS3gShDC92zUrIVvc+Ce3ccqoRpU0Oxbve2PA8cuTUAHsXeiipssAnUcJKS+fkAEU114zKAobD/BlqnlOvbGlaGI7LqRnRbYa+DN8pZUXUL0Cgw==; s=purelymail3; d=purelymail.com; v=1; bh=w83YM2pPeiGuQcKCQpQDlsfSF95Z6QxqgDnqWxXMrlY=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-fsdevel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1021576464;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 01 Dec 2026 02:14:42 +0000 (UTC)
Date: Mon, 30 Nov 2026 21:14:41 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, bigeasy@linutronix.de, 
	gmaglione@redhat.com, vgoyal@redhat.com, stefanha@redhat.com, miklos@szeredi.hu
Cc: dwagner@suse.de, eperezma@redhat.com, tom.leiming@gmail.com, 
	ionut.nechita@windriver.com, corbet@lwn.net, vincent.guittot@linaro.org, mingo@redhat.com, 
	peterz@infradead.org, radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, 
	sean@ashe.io, chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, 
	nick.lange@gmail.com, marco.crivellari@suse.com, rishil1999@outlook.com, 
	linux-doc@vger.kernel.org, linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 6/9] virtio-fs: honour isolcpus=managed_irq in queue
 mapping
Message-ID: <b2hkyu4rpiu5fbfj5tszdgoe47ftctf3r7ofw3tfue7ryzs2bw@zcethwiccnih>
References: <20261130212830.373057-1-atomlin@atomlin.com>
 <20261130230343.377682-1-atomlin@atomlin.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130230343.377682-1-atomlin@atomlin.com>

On Mon, Nov 30, 2026 at 06:03:37PM -0500, Aaron Tomlin wrote:
> Since commit df28040c7f24 ("virtio_fs: store actual queue index in
> mq_map"), fs->mq_map is zero-initialised to 0 (VQ_HIPRIO, the
> forget-only virtqueue) while virtio_fs_map_queues() populates entries
> only for CPUs in get_vq_affinity(). When isolcpus=managed_irq restricts
> managed interrupt affinity to housekeeping CPUs, isolated CPUs remain at
> VQ_HIPRIO; requests submitted from them are treated as forget objects by
> virtio_fs_hiprio_done_work() and freed via kfree() without calling
> fuse_request_end(), corrupting slab state and hanging the caller.
> 
> Cap fs->num_request_queues to the HK_TYPE_MANAGED_IRQ housekeeping CPU
> count when enabled (or num_possible_cpus() otherwise), use
> group_mask_cpus_evenly() in the software fallback path, and spread any
> unmapped possible CPUs across active request queues so every possible
> CPU maps to a valid VQ_REQUEST queue.
> 
> Acked-by: Frederic Weisbecker <frederic@kernel.org>
> Acked-by: Marco Crivellari <marco.crivellari@suse.com>
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> ---
>  fs/fuse/virtio_fs.c | 99 ++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 76 insertions(+), 23 deletions(-)

Hi German, Vivek, Stefan, Miklos,

Sashiko AI [1] suggested that the "Fixes:" tag should be applied for commit
df28040c7f24 ("virtio_fs: store actual queue index in mq_map").

If you feel the above and stable backport are appropriate, could these tags
be folded in when applying or would you prefer that I send a v19 with them
included?

[1]: https://lore.kernel.org/all/sashiko-outbox-242218@kernel.org/

Kind regards,
-- 
Aaron Tomlin
