Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592179;
	b=u/V4VA7rNh4RVJAPAg610EG4zHuswSnThJGg3jtCFi7KppAXlKaSSoWZb1Ego2Tns7Af
	 h92wQV4LAd09Xsvi1bfgoGUf6+YnUvtuWaxROaAdhyKAJ3qcIBgutq2pBRsNE9tXUDCOJ
	 kukndBEg8nSJ5hgMRFucq4COKv8osBf/zTKVloYSrHKqnGzN1FEhDT5uiM0hGLxmldRkj
	 FGUqCtH/V4UUrJkwYnBBP65A0k7ifmt5mKbljIb7fjrnNrbIhTHhttgjBSLVstWzFf4U9
	 SUjX7oFOCD5guPC5bqbfCOyMO1blCVu/lSPHepLCewdgF8w1mg2XuALnDoJjZikYspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DqyZ8uRajCt5SJlDtAcRU+CsZklr7dVhGxwQEzldik8=;
	b=n0loUSJi3w+PFcg90Zlihnka1/DaMC9MHTErELVVBzeODnWtUFpg98ieY2hzKZchH/Zc
	 G9N/AyjpZfKOx/dlhvWgy3h1fXPwuzXCJHBaI3kzGU+isDYVoHpcT+FzS04S79JsUXNZ9
	 A3Rxa/tPg1LbUkwzAqoORKX4S+xlsPGvDf0fZABZUL8Ez8wLY7cYW2zkqQ86GVfY5TPqo
	 qkrsjNXIHeWzJqq19+y+O/0eSvozk6pxAameBehgUwIg/7Z+ADQTreKG3S7EqdTNo92Wu
	 tsSqJjDAii8cpgCJOxKctcF9k+jtOzMOIvdUU3lJOj0xFQHwEFZ3JTYpKIygKJhnOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqeskf45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B049606A32D;
	Fri, 18 Dec 2026 11:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqeskf45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF171F000D9;
	Fri, 18 Dec 2026 11:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592179;
	bh=DqyZ8uRajCt5SJlDtAcRU+CsZklr7dVhGxwQEzldik8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wqeskf452snLRu+V04D/yUBS9vA1xwDxNDrCnTHVeRdTLMetX+FLUjkKdmJOu5VKG
	 5XP49U3r9lm7feHGcFz63sbqRwUvn+GdnorwXI9dcn87EkZOdclCZTVuy2SnWroY26
	 i5DOl4+vp7GUtv6upseVHlODDb31jYWXtfH+SnC2EtFDYwb7sEm96Nn72xclI81Aes
	 FOdMThFlDPY6i5igtJVoa/yM/U0t/Ve9dPIvbP3qKl7AZ2RoKfODTGweaKhCJy/IH+
	 BUEeZFgdm8DSBpQO+TswKGF08gNCrszzEmBQpPW5jeRqLKIy8SzB54M9qvJhFZNJLC
	 Z3tDhxqOVySiQ==
Date: Fri, 18 Dec 2026 12:09:34 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Brahmajit Das <listout@listout.xyz>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Andrey Vagin <avagin@openvz.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzbot+1237755f15774cab431f@syzkaller.appspotmail.com, 
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: Re: [PATCH] kcmp: don't take ep->mtx under exec_update_lock
Message-ID: <20261218-ehrte-wandlung-beichten-620be53ecacb@brauner>
References: <20261211045857.689640-1-listout@listout.xyz>
 <20261211081541.865050fbddb8fd5899aeb286@linux-foundation.org>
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
In-Reply-To: <20261211081541.865050fbddb8fd5899aeb286@linux-foundation.org>

On Fri, Dec 11, 2026 at 08:15:41AM -0800, Andrew Morton wrote:
> On Fri, 11 Dec 2026 10:28:57 +0530 Brahmajit Das <listout@listout.xyz> wrote:
> 
> > syzbot reports a possible circular locking dependency:
> > 
> >   &sig->exec_update_lock --> &ep->mtx --> &xs->mutex --> &dev->lock -->
> >   &nft_net->commit_mutex --> &sb->s_type->i_mutex_key (procfs) -->
> >   &sig->exec_update_lock
> > 
> > kcmp(KCMP_EPOLL_TFD) calls get_epoll_tfile_raw_ptr(), which takes
> > ep->mtx, while holding exec_update_lock of both tasks. Everywhere else
> > ep->mtx ranks above exec_update_lock: vfs_poll() under ep->mtx can reach
> > arbitrary driver/subsystem locks, which in turn can reach VFS inode
> > locks, and procfs takes exec_update_lock under the directory inode lock
> > (proc_map_files_readdir() -> mm_access()).
> > 
> > exec_update_lock is only needed while checking ptrace access and
> > resolving the file descriptors in the target tasks' file tables. Once
> > the epoll file is pinned, looking up its target item does not depend on
> > the tasks any more. So split kcmp_epoll_target(): resolve the fds and
> > take a reference on the epoll file under exec_update_lock, then drop the
> > lock before calling get_epoll_tfile_raw_ptr().
> > 
> > Error precedence is unchanged: the user slot is still copied after the
> > ptrace check.
> 
> Thanks.  LLM tell me that this is fixed by Christian's "[PATCH RFC v3
> 00/26] exec: move sleeping work out of exec_update_lock"
> (https://lore.kernel.org/all/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org/)
> 
> btw, it also claims Christian's change "copies the user slot before
> taking the lock and before the ptrace check.  A caller without
> permission and with a bad slot pointer now gets -EFAULT instead of
> -EPERM" which might be an unintended API change.

Ye, this is all handled by my series.

-- 
