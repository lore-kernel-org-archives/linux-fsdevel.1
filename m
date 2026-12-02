Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222352;
	b=fQQaovGVUjfZYZu2X8DwGIhKQ8Uv7MGeZgMo5/I5phTLZ92ICghcVc2As3BXXSZYvIjq
	 Awj+oWrLJX326GNuAhV7z4gZwLGVmIE8w4lL/caVs1N+zQcClXPAfyXSZwi+OhHeekKp1
	 xpEikwaBeJ/MP4jbQwC6uAnzutEJRIgck/+YOX7dkgKdyMVNF0APwUY5DVl9+TDQn0ey9
	 0XrvpuqAlkDnmrJQpBrTT7zs1Ep/w59g6vnOxumHvcKvkx50Q9qqYoA4lEPO5zd59Oku5
	 R40ixhTauRbnvyW5srdaf8cjIEauFAjqzsISW7TkZE4a4EgA62Cl7y7N1VG/1UDnUSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222352;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=+05arjCPOXRthPhrDd0Ye7ue9vNe5lvwCEfRLTzAq5Y=;
	b=qqG0uH600qicRcqro8Ina9BXjr0IiCEfX2u3+keq1XTR3crUfVb1ltoOUlXPfXbcQD98
	 b51hoHcyH1Y7i3qM+n0woaft+0nC1bARRaw9kv0VkV+wk/nGOsmHHVlbpmo1iUpKs2Ci5
	 Z9WtY7GuniLmrzSVbP0CNawA0cBmUWx6Ce7ejl657SW7bofheuplXzwq5EaSoJFapyflY
	 htBJ8Lj6GbwI+CKjON2NYyA2ClfNDiFCKHO8yLJVwTNb67JaobCdfW6GNjN7loVDm7rSa
	 HWmIgrxuX7uxGHgDvoSUewjS2pWArH74DmdrsS6hKKkyzMe1sd8+yr9PvyUvkU1lPyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=vTaqcYi3;
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF2606A323
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=vTaqcYi3
X-KPN-MessageId: 22a4c8dc-ee5e-11f1-964d-005056999439
Received: from mta.kpnmail.nl (unknown [10.31.161.190])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 22a4c8dc-ee5e-11f1-964d-005056999439;
	Wed, 02 Dec 2026 15:39:10 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.189])
	by mta.kpnmail.nl (Halon) with ESMTP
	id 2293859b-ee5e-11f1-92bb-0050569977a2;
	Wed, 02 Dec 2026 15:39:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=+05arjCPOXRthPhrDd0Ye7ue9vNe5lvwCEfRLTzAq5Y=;
	b=vTaqcYi3rYbQP/fDI6duy+pYyraD1kGAaeJ12NVfTFshRSQBLMKcxVRoa3GxnFdVihhyAWUPK75gY
	 q532qlDsTd1yvjWCAPIQOupYuWavT2UzYP3Vv7rdW5G/OViDatiMYUW2NTN4/73FRGdUaYrp7Z9BNq
	 N/EB2jxFrgc0ip5swCY3LEbxo8a1S3bxKMS6GZ3Zpl7X/JBs6sdebz/5k4RkgXCLDoBTRHBdGy237U
	 HL4pWbdc0O1hdD2kB7zihwOl/vE+i/pHtLB0RhbtubzU0bH2j0B88bvMtY0tzEfbTt3HUFdu2POw5Q
	 doysNcErrLr5XHWeW3H5VeH6SGwgX1Q==
X-KPN-MID: 33|MopagRDs+rS5gXZROsjHcJ7uN5SB4WnoT5Eevtz2lI0Ssk2K8MC1b25ehcnstEt
 fDTZDkXY+qLze7d9H7huYIYth+34jYwkh9Zve1wn/rCM=
X-CMASSUN: 33|Cw2Qc//mSzG6xvFxNTZjm6RfWbQBvULFUP8IsogmIYtZ7lWu2FO8OEcjLBRW4de
 ke4Ku+C7MYGUazARZSRp0aw==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh01 (cpxoxapps-mh01.personalcloud.so.kpn.org [10.128.135.207])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id 228779ce-ee5e-11f1-acfd-00505699eff2;
	Wed, 02 Dec 2026 15:39:09 +0100 (CET)
Date: Wed, 2 Dec 2026 15:39:09 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, "T.J. Mercier" <tjmercier@google.com>,
	driver-core@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>,
	Ian Kent <raven@themaw.net>, Meta kernel team <kernel-team@meta.com>,
	stable@vger.kernel.org
Message-ID: <871107479.3496122.1796222349878@kpc.webmail.kpnmail.nl>
In-Reply-To: <20261120-work-kernfs-delete_self-v1-1-514a35d04431@kernel.org>
References: <20261120-work-kernfs-delete_self-v1-1-514a35d04431@kernel.org>
Subject: Re: [PATCH] kernfs: clear i_nlink before deactivating removed nodes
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


> Op 20-11-2026 21:59 CET schreef Christian Brauner <brauner@kernel.org>:
> 
>  
> __kernfs_remove() deactivates the whole subtree first and only clears
> i_nlink on a node's inodes later, once it unlinks the node from its
> parent. In between kernfs_dop_revalidate() already fails for the node,
> so a lookup that runs into one of its cached dentries kills the dentry
> while i_nlink is still 1. For a file of a cgroup that is being removed:
> 
>   rmdir("cg")                          stat("cg/cgroup.events")
>   css_clear_dir()
>     __kernfs_remove(cgroup.events)
>       deactivate the node
>                                        kernfs_dop_revalidate() == 0
>                                        d_invalidate()
>                                        dput()
>                                          dentry_unlink_inode()
>                                            i_nlink == 1, no IN_DELETE_SELF
>       kernfs_unlink_sibling()
>       kernfs_clear_inode_nlink()
>         i_nlink == 0, but the inode has no dentry left
> 
> The inotify watch keeps the inode alive, so nothing ever sends
> IN_DELETE_SELF for it and the watch only goes away once the watcher
> closes the inotify fd.
> 
> The window covers everything between the two loops in
> __kernfs_remove(). kernfs_drain() drops kernfs_rwsem and waits for the
> active references and open files of the node, and the clear itself
> waits for kernfs_iattr_rwsem behind every concurrent permission check
> and stat(). In a VM with a few threads stat()ing a cgroup and one of
> its files while the cgroup is removed, IN_DELETE_SELF for the watched
> file got lost in 16 to 33 out of 150 rmdirs, and it didn't show up even
> after dropping the dcache.
> 
> So clear i_nlink in the loop that marks the subtree as being removed,
> before a node turns inactive. kernfs_rwsem is held for writing there, so
> no new inode can show up for these nodes while the loop runs, and once
> a node is inactive kernfs_get_inode_locked() refuses to attach one. Two
> overlapping removals may clear the same inode twice, which is fine.
> 
> Fixes: eea5d2bb34ba ("kernfs: Send IN_DELETE_SELF and IN_IGNORED")
> Cc: stable@vger.kernel.org # v7.1+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/kernfs/dir.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index fb1dcf35d900d..aab5f5f12036d 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -1604,10 +1604,18 @@ static void __kernfs_remove(struct kernfs_node *kn)
>  
>  	pr_debug("kernfs %s: removing\n", kernfs_rcu_name(kn));
>  
> -	/* prevent new usage by marking all nodes removing and deactivating */
> +	/*
> +	 * Prevent new usage by marking all nodes removing and deactivating.
> +	 *
> +	 * Clear i_nlink before a node turns inactive.  From then on
> +	 * kernfs_dop_revalidate() fails and a lookup can kill the node's
> +	 * dentries, and only a dentry dying with i_nlink at 0 sends
> +	 * IN_DELETE_SELF.
> +	 */
>  	down_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  	pos = NULL;
>  	while ((pos = kernfs_next_descendant_post(pos, kn))) {
> +		kernfs_clear_inode_nlink(pos);
>  		pos->flags |= KERNFS_REMOVING;
>  		if (kernfs_active(pos))
>  			atomic_add(KN_DEACTIVATED_BIAS, &pos->active);
> @@ -1638,8 +1646,6 @@ static void __kernfs_remove(struct kernfs_node *kn)
>  
>  			down_write(&kernfs_root(kn)->kernfs_iattr_rwsem);
>  
> -			kernfs_clear_inode_nlink(pos);
> -
>  			/* update timestamps on the parent */
>  			if (ps_iattr) {
>  				ktime_get_real_ts64(&ps_iattr->ia_ctime);
> 
> ---
> base-commit: ccf2a4692fed0fa77751d32d2690585127a152c5
> change-id: 20261120-work-kernfs-delete_self-a1fdb64ebcce

So the only change I see is that you mind end up with more ilookup()s when
you have concurrent removals, but I see no issue with that. Can't imagine
this is a load-bearing operation.

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
