Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005742;
	b=C9ZmWtQu8f4oClGzajwQLSp8vlCCNBDRXAFA/um0LcvFFY8kMHrYQ8PwRl3rV4SbecKb
	 ZB7s8CYW+bw+xb4uhWytU48RV5swVskdRnuR217ue67Jgw7WO9FDqbtk3dTTaTBZ629G3
	 l9nUfLIJj6zF51d6sc2EWJJJEnXwSED6kKCSYkrgrrVhVHuXuvSzRp+QgTAJiGgoTiOeb
	 e5fc+GQn+wDnjdWEqFp6nWZ4SPKERXPJmbDj5i0y8sEltslN4rYCbVgLO75L2KfqNFLvi
	 vs6F6AxshaE7kN0ZaTzApbCJnZ8IuFW3CzBMvaLPo3qacudXwVrGh6/diKxTP0JCXAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eRc1G0VUqmNAytG9why9nDkDYJC1Pjs76K6uhT2zRQI=;
	b=lBYsmgrFis/TLnzuZQL+/ONLwYzvRNQSC1mMDLb0CFq7tMbCO3ZQEj7Nwo4GQK6HBvUt
	 BrcyofyOgqTgJERP9xazAu8I0zSd9oRmtMej+BSiJm+dg2UllqHfM/tVlhlVeVgkhZbE9
	 kjCPH+aFprbR9ZtDrDRVBd5OL3BxaT3MTQ1UbVLPZDCAWigKiWXihCg14y7nvFvk6ASuJ
	 aBDaVnbkYe2JPohgLFnJgaiJYyGGDoxhjRvj0A/TO8NNQh018zERf0cQLo6Neq4m/1hOp
	 qkX8w4i26FlWrdyf/obrc2eAfW333AE5ToBrLVdXNdwMLh5QhuNB6DydkIj2PpxUIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g12oEvDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF59606A31A;
	Fri, 11 Dec 2026 16:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g12oEvDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A533C1F01562;
	Fri, 11 Dec 2026 16:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797005741;
	bh=eRc1G0VUqmNAytG9why9nDkDYJC1Pjs76K6uhT2zRQI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g12oEvDQyP0VoGbf2Jo7H2D9Mb94MpHnaTw1NiSLQ1u/OfqMP3yD72+cSA+UqJ1l6
	 UsfNyOZEvqrwmJHUa343hRDNsWRu4qJIk07LN8toRY5N3KtmqNZPAGTDpeRb5Z9kOz
	 sjkQ9EDTnqof8xWmrX59PqGvvmMuTrzAu/tXIScY=
Date: Fri, 11 Dec 2026 08:15:41 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Brahmajit Das <listout@listout.xyz>
Cc: Christian Brauner <brauner@kernel.org>, Cyrill Gorcunov
 <gorcunov@gmail.com>, Andrey Vagin <avagin@openvz.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+1237755f15774cab431f@syzkaller.appspotmail.com, Bradley Morgan
 <bradley.morgan@linux.dev>
Subject: Re: [PATCH] kcmp: don't take ep->mtx under exec_update_lock
Message-Id: <20261211081541.865050fbddb8fd5899aeb286@linux-foundation.org>
In-Reply-To: <20261211045857.689640-1-listout@listout.xyz>
References: <20261211045857.689640-1-listout@listout.xyz>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:28:57 +0530 Brahmajit Das <listout@listout.xyz> wrote:

> syzbot reports a possible circular locking dependency:
> 
>   &sig->exec_update_lock --> &ep->mtx --> &xs->mutex --> &dev->lock -->
>   &nft_net->commit_mutex --> &sb->s_type->i_mutex_key (procfs) -->
>   &sig->exec_update_lock
> 
> kcmp(KCMP_EPOLL_TFD) calls get_epoll_tfile_raw_ptr(), which takes
> ep->mtx, while holding exec_update_lock of both tasks. Everywhere else
> ep->mtx ranks above exec_update_lock: vfs_poll() under ep->mtx can reach
> arbitrary driver/subsystem locks, which in turn can reach VFS inode
> locks, and procfs takes exec_update_lock under the directory inode lock
> (proc_map_files_readdir() -> mm_access()).
> 
> exec_update_lock is only needed while checking ptrace access and
> resolving the file descriptors in the target tasks' file tables. Once
> the epoll file is pinned, looking up its target item does not depend on
> the tasks any more. So split kcmp_epoll_target(): resolve the fds and
> take a reference on the epoll file under exec_update_lock, then drop the
> lock before calling get_epoll_tfile_raw_ptr().
> 
> Error precedence is unchanged: the user slot is still copied after the
> ptrace check.

Thanks.  LLM tell me that this is fixed by Christian's "[PATCH RFC v3
00/26] exec: move sleeping work out of exec_update_lock"
(https://lore.kernel.org/all/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org/)

btw, it also claims Christian's change "copies the user slot before
taking the lock and before the ptrace check.  A caller without
permission and with a bad slot pointer now gets -EFAULT instead of
-EPERM" which might be an unintended API change.
