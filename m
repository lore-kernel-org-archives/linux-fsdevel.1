Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230999;
	b=nICwYZ4k4IJLa8cx4hGlrXsjVGc5MPMr9EiHIPK00b3oX14QDIY7f1h6UvmW1zwDx4mP
	 cLxtLKHqiA9+8gO7AKuMbmXVYiKlFnJHovGRjNELrgvEA21B0qNAVFOBkNN3HyOr8fT3b
	 x9cgxRxhug8y1t/M2ZbMYmyKZd6R9XXR25TSqXunGCOdQCc1Ub6EfBuafuIkqf6cXPJnP
	 psHulr1DTO3zGFjDH+B4Ik+l+sTiqsikr53e1N6yZY5kxCERQdHrj0tEo9Cx0c4AHcC+S
	 uyrRlJD8aHCtYyOEXtsBcXvJHmgGypl7hYLnKlHBI36Jwgg9MlK19ptxGKjPAPiyIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230999;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=ZJFnDmeYs17QmISclfY3XNdEJA0nXuuFDiie0fDJIMI=;
	b=z3LcqGQUyLS87Y55DQ/o3h+znxTxsR0n+h5l5x8gMZtLwoBLgsOUTid80TVOMV89FsPp
	 xhJAN98FLZlnRUOei3O8uhty74KMfNHCySrAWqIESO7kTGL/mr8YgUhlT5nZjbDHAloFV
	 MY4ykEGyju+0A7gYiVLnfwiso6dcHXIPaqq6Zog0JT5L/2BqWcPO6ImwzGSEiJYOkjL0v
	 5lt4ipAfcQd+CRsE8JcVzMBOH/hNXg02YdBvx0nRa13Ozqc4HSnb6MEf1K6cFpJigf0pQ
	 qsf/k/FuDzleYEskUV63xzd1eyiyuG+uuYXEHzDNPOq/W7CVhxYfpA8pS4if91O6pTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=LKvkkiZB;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5298B606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5298B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=LKvkkiZB
X-KPN-MessageId: 4075abe0-ee72-11f1-8e60-005056992ed3
Received: from mta.kpnmail.nl (unknown [10.31.161.191])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 4075abe0-ee72-11f1-8e60-005056992ed3;
	Wed, 02 Dec 2026 18:03:10 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.190])
	by mta.kpnmail.nl (Halon) with ESMTP
	id 4073c801-ee72-11f1-b893-00505699891e;
	Wed, 02 Dec 2026 18:03:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=ZJFnDmeYs17QmISclfY3XNdEJA0nXuuFDiie0fDJIMI=;
	b=LKvkkiZB9P88LX3QEwEX7ONKOcqzKG/+RB757jdPXeBWISp71vvTsTKXsX3Nv4dVqHzJf1+RtmPd2
	 pbVm4QULH1Dd/c19ncKa2/clHsrzWDbTffuN040KnvLIBfMAzEt7MaaXaX6k++mw2YwoEopoYKsCtn
	 0MS5ijZfwUQXJA/kUwCkPJcjbrZEIEltEi5Ftet8aAs52dxRnJ26huCukFQturx3hBPRj/HV3xzrP7
	 BpvSIg2Smx44SmqKvJMKrHtxpvNgHMV3YTAxrJhQfa2Wp2GO0b6gofQrKTbry6zei9Hj7sWZ+y6HdW
	 QJZ5CyP3zpc2WsaZlSKzFaz6yqmHv/A==
X-KPN-MID: 33|sKRqUcKjvpa31Y/NDm9koyftr59ANGdX4/SEzxp5rRAC+Wbhgqjdg+TykHJUaFM
 ddukQ64G5IzfFBOdRSiUaPZeEp5WTlLK4i+WMT0XjGKw=
X-CMASSUN: 33|gILnGo51IfYeFMwUSLz6np5cWH5lxCLlMl0srcx8R5eCbCDLFNysq+KEiX+oZX8
 L7xzlL3gahBbvCoXAVsJwsQ==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh07 (cpxoxapps-mh07.personalcloud.so.kpn.org [10.128.135.213])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id 40697259-ee72-11f1-94bb-005056995d6c;
	Wed, 02 Dec 2026 18:03:09 +0100 (CET)
Date: Wed, 2 Dec 2026 18:03:09 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Ian Kent <raven@themaw.net>,
	"T . J . Mercier" <tjmercier@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Message-ID: <685081110.3598399.1796230989950@kpc.webmail.kpnmail.nl>
In-Reply-To: <20261118220154.2965621-4-shakeel.butt@linux.dev>
References: <20261118220154.2965621-1-shakeel.butt@linux.dev>
 <20261118220154.2965621-4-shakeel.butt@linux.dev>
Subject: Re: [PATCH 3/6] kernfs: don't take kernfs_iattr_rwsem for the
 directory counters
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
> kernfs_link_sibling() and kernfs_unlink_sibling() take
> kernfs_iattr_rwsem for writing to update the parent's dir.subdirs and
> dir.rev.  Every permission check and getattr takes the lock for
> reading, so under load the writer waits, while it holds kernfs_rwsem
> and, for cgroups, cgroup_mutex.
> 
> Both writers hold kernfs_rwsem for writing, which is enough.  Commit
> 0559f63057f9 ("kernfs: fix missing kernfs_iattr_rwsem locking") added
> the lock to keep the link count stable for getattr, which now reads it
> from the node; the refresh no longer copies it.  The other readers,
> kernfs_dir_changed(), kernfs_set_rev(), kobject_has_children() and
> resctrl, never took the lock.  A racing stat() sees the old or the new
> link count.  While a subdirectory is renamed within the directory, it
> can also see one less, as it could before.
> 
> Drop the lock, mark the accesses, and assert that kernfs_rwsem is held.
> 
> kernfs_iattr_rwsem write acquisitions (lock_stat), before -> after:
> 
>   5 dummy netdevs created and removed     1850 -> 1110
>   100 cgroup mkdirs and 100 rmdirs        7500 -> 4500
> 
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  fs/kernfs/dir.c   | 12 ++++++------
>  fs/kernfs/inode.c |  3 ++-
>  2 files changed, 8 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index fb1dcf35d900..ef23eac684c6 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -387,6 +387,8 @@ static int kernfs_link_sibling(struct kernfs_node *kn)
>  	struct kernfs_node *kn_parent;
>  	struct rb_node **node;
>  
> +	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
> +
>  	kn_parent = kernfs_parent(kn);
>  	node = &kn_parent->dir.children.rb_node;
>  
> @@ -410,11 +412,9 @@ static int kernfs_link_sibling(struct kernfs_node *kn)
>  	rb_insert_color(&kn->rb, &kn_parent->dir.children);
>  
>  	/* successfully added, account subdir number */
> -	down_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  	if (kernfs_type(kn) == KERNFS_DIR)
> -		kn_parent->dir.subdirs++;
> +		WRITE_ONCE(kn_parent->dir.subdirs, kn_parent->dir.subdirs + 1);
>  	kernfs_inc_rev(kn_parent);
> -	up_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  
>  	return 0;
>  }
> @@ -436,15 +436,15 @@ static bool kernfs_unlink_sibling(struct kernfs_node *kn)
>  {
>  	struct kernfs_node *kn_parent;
>  
> +	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
> +
>  	if (RB_EMPTY_NODE(&kn->rb))
>  		return false;
>  
>  	kn_parent = kernfs_parent(kn);
> -	down_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  	if (kernfs_type(kn) == KERNFS_DIR)
> -		kn_parent->dir.subdirs--;
> +		WRITE_ONCE(kn_parent->dir.subdirs, kn_parent->dir.subdirs - 1);
>  	kernfs_inc_rev(kn_parent);
> -	up_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  
>  	rb_erase(&kn->rb, &kn_parent->dir.children);
>  	RB_CLEAR_NODE(&kn->rb);
> diff --git a/fs/kernfs/inode.c b/fs/kernfs/inode.c
> index 2d8da8b4e7da..2f463c0354a5 100644
> --- a/fs/kernfs/inode.c
> +++ b/fs/kernfs/inode.c
> @@ -167,7 +167,8 @@ static bool kernfs_dir_nlink(struct kernfs_node *kn, unsigned int *nlink)
>  {
>  	if (kernfs_type(kn) != KERNFS_DIR)
>  		return false;
> -	*nlink = (kn->flags & KERNFS_REMOVING) ? 0 : kn->dir.subdirs + 2;
> +	*nlink = (kn->flags & KERNFS_REMOVING) ? 0 :
> +		 READ_ONCE(kn->dir.subdirs) + 2;
>  	return true;
>  }
>  
> -- 
> 2.53.1-Meta

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
