Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231017;
	b=I4MuELz6IB6GmP8jQ9+yCvu2bgZ+CM5f9C8kWc8Iid5KPAW/jhtEzRE41dNhKOyanaGL
	 f+o3E6dUhB5sLX9E4IA0E1e7HiCyOdd6i5v5K9Il9vQukKR8Vbbk3P163Bau8mNY3qhvG
	 W4Ybf3tFzlWCZot08Ui36YWSYQdNLRFzhd426VM0ve9Fe4dCbaxhtGlEy2ByoTYj2qD3r
	 uPJLI3BJ5IzeBcsMSCvRA/fiIuggbxh803rtkkOsEPzOXjQ52BNGLrW8oBCUbxPPZdSYC
	 3Bm1l9IgqG3VjIMJRvpcKwh/QdTD0yMPikwuc7CEFFOrWrQDSb5k9Delin//ni6tWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231017;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=q2OPzO8ISsMoSxA8U+ay641iOljsU4BuVUIwGn+e5FE=;
	b=1eSF15ouuouvZbXozeiIz1aQQ+JIZRHg7Waoy/YhydJwYggQCZep0JQ4iYzqjYRVbpyn
	 fcN5xkMANyE5PVwwufIlmTDid6ELjKyMsBw5Fx2HyiarBhxUNWuEAlhmByVFh4tVnP0lb
	 cw1kSa9bIjkwNvv7Omq5miK5kgx0VWA9lBCZWVAq3oc/dWaqNwGc7LFIbs1Z1C8j8cmlB
	 JhtJyiBrwtX7UyDaj5zxD6sDnGh5hVm5wWXgU7314KcmdkvYuT7dchM7FrnzR2iUcKvpL
	 7sjIF/nM8UaJPCV5EDQ9AjaoxFcN24pxaj708C/JWO/GmAvp24Z2xtxmqNdFcEBPuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=ZGiX43hi;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C6C606A323
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C6C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=ZGiX43hi
X-KPN-MessageId: 4f2b0312-ee72-11f1-8e60-005056992ed3
Received: from mta.kpnmail.nl (unknown [10.31.161.188])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 4f2b0312-ee72-11f1-8e60-005056992ed3;
	Wed, 02 Dec 2026 18:03:35 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.189])
	by mta.kpnmail.nl (Halon) with ESMTP
	id 4f282385-ee72-11f1-be6b-00505699693e;
	Wed, 02 Dec 2026 18:03:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=q2OPzO8ISsMoSxA8U+ay641iOljsU4BuVUIwGn+e5FE=;
	b=ZGiX43hitW2CyKxqaXyxArft45vHpwseBdneFKlmQM+63/27HdNt5+EPEbP7Q1gcjyI5Ojec6RxsC
	 +Nb+iDbnh3qoP7sLVNpXAdOQrONfyGAVU+wh702GOW2IG4tLc/8/k63EiHKGLtG7feuHm19XyYuoAh
	 uW+fpNdcNw/HlIzAbX7xcPcfBB2mbXSQGJiu7tdyxeNxJNtl3nWe2FFMTVTobQjoShgDDdpFjvuWrI
	 JGLpTePQ1dk92jQn/1lwacTTS8ZI1GuGALMJeszIxu5kK0Cilr6vqTrCCMMahSO7HIPExsEDyqAD52
	 eTSl0OwLe9hvLJAvI6Pfuu2OnPYF9kQ==
X-KPN-MID: 33|oUV/0m7qFyiWMzNwLo1rePSGrtw8+FGII8N66wTAaYGpYUN/z4JC3HV7MbxKS5b
 zrKLNyS4/kqGmY2MVHuiTfYRq7Yob7jibcugVNDR9PHk=
X-CMASSUN: 33|JYO6xXhAGTiR8/x8jrL09jflktZTF3JzzutVspamYmKv/QGvEGnozAsAoYERueb
 5e1rG//kz4cRwC04kZIlTlA==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh07 (cpxoxapps-mh07.personalcloud.so.kpn.org [10.128.135.213])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id 4f1de1c2-ee72-11f1-acfd-00505699eff2;
	Wed, 02 Dec 2026 18:03:34 +0100 (CET)
Date: Wed, 2 Dec 2026 18:03:34 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Ian Kent <raven@themaw.net>,
	"T . J . Mercier" <tjmercier@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Message-ID: <143496383.3598462.1796231014619@kpc.webmail.kpnmail.nl>
In-Reply-To: <20261118220154.2965621-5-shakeel.butt@linux.dev>
References: <20261118220154.2965621-1-shakeel.butt@linux.dev>
 <20261118220154.2965621-5-shakeel.butt@linux.dev>
Subject: Re: [PATCH 4/6] kernfs: don't take kernfs_iattr_rwsem to publish
 KERNFS_REMOVING
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal


> Op 18-11-2026 23:01 CET schreef Shakeel Butt <shakeel.butt@linux.dev>:
> 
>  
> __kernfs_remove() takes kernfs_iattr_rwsem for writing while it marks
> a subtree KERNFS_REMOVING, inside kernfs_rwsem.  Commit 507d8ce13f5b
> ("kernfs: Don't set_nlink for directories being removed") added it so
> that a refresh would not set the i_nlink of a directory whose removal
> has started.  The refresh no longer sets i_nlink, so the lock is not
> needed.
> 
> The flag is only set here, under kernfs_rwsem.  Inode setup reads it
> under kernfs_rwsem.  getattr reads it without and reports the old link
> count or 0, either of which is right for a stat() racing the removal.
> 
> Drop the lock, mark the store and the load, and read the flags once in
> kernfs_dir_nlink(), as the type bits share the word.
> 
> kernfs_iattr_rwsem write acquisitions (lock_stat), before -> after:
> 
>   5 dummy netdevs created and removed     1110 ->  740
>   100 cgroup mkdirs and 100 rmdirs        4500 -> 3000
> 
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  fs/kernfs/dir.c   | 10 ++++++----
>  fs/kernfs/inode.c |  7 +++++--
>  2 files changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index ef23eac684c6..890aca5d8d70 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -1604,15 +1604,17 @@ static void __kernfs_remove(struct kernfs_node *kn)
>  
>  	pr_debug("kernfs %s: removing\n", kernfs_rcu_name(kn));
>  
> -	/* prevent new usage by marking all nodes removing and deactivating */
> -	down_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
> +	/*
> +	 * Prevent new usage by marking all nodes removing and deactivating.
> +	 * KERNFS_REMOVING is only set here, under kernfs_rwsem.
> +	 * kernfs_dir_nlink() reads it without that lock.
> +	 */
>  	pos = NULL;
>  	while ((pos = kernfs_next_descendant_post(pos, kn))) {
> -		pos->flags |= KERNFS_REMOVING;
> +		WRITE_ONCE(pos->flags, pos->flags | KERNFS_REMOVING);
>  		if (kernfs_active(pos))
>  			atomic_add(KN_DEACTIVATED_BIAS, &pos->active);
>  	}
> -	up_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  
>  	/* deactivate and unlink the subtree node-by-node */
>  	do {
> diff --git a/fs/kernfs/inode.c b/fs/kernfs/inode.c
> index 2f463c0354a5..ca234f69882b 100644
> --- a/fs/kernfs/inode.c
> +++ b/fs/kernfs/inode.c
> @@ -165,9 +165,12 @@ static inline void set_inode_attr(struct inode *inode,
>   */
>  static bool kernfs_dir_nlink(struct kernfs_node *kn, unsigned int *nlink)
>  {
> -	if (kernfs_type(kn) != KERNFS_DIR)
> +	/* KERNFS_REMOVING can be set concurrently; read the flags once. */
> +	unsigned short flags = READ_ONCE(kn->flags);
> +
> +	if ((flags & KERNFS_TYPE_MASK) != KERNFS_DIR)
>  		return false;
> -	*nlink = (kn->flags & KERNFS_REMOVING) ? 0 :
> +	*nlink = (flags & KERNFS_REMOVING) ? 0 :
>  		 READ_ONCE(kn->dir.subdirs) + 2;
>  	return true;
>  }
> -- 
> 2.53.1-Meta

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
