Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373284;
	b=hhAFPnwlMzypYa4lKUGnzfPjNMTSo7F2EGYY1t484z/ni3SjDqIK4zlw+ndkL8HvlGNd
	 R/KXapG8yws+6XnrQV89hAF3KGviGbOSJSLPs+fpT4UmAaNHRc/PzA7hZH9sKKp+WhjOP
	 huE6qfJwF8393td1G9aw4RKCbwUXai4uKt9+jr2LMgjQUEqzEXEb6FHLFQZ44OL+Owy1Z
	 t9eBwWwQfn9mFyk2g0GVfZK/EkgviIStuepCssFcHRUIfT/vYjuZW7w/z8EK/lGMTcfGB
	 kl/F6YhUi3v6rsVNMcIOyYNrGvvkv9sXdZvEY+fIMQwbjwn376EGdM4k1MwSFf1DFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373284;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MT2yLXrLnyGVGokIP3E3RQynAoh3+Ff6AJ7w7L/7wNk=;
	b=TkoFY/FUScmAhaJShGFc8+vDluBes3m/fbXq3SyUDQSj3sCrqBcJDrycPwusryEW3ZMM
	 fX1dGUO61lwFTYQ6Ozl+ASwZ/lmgodqyK89akb7NZbcGhgtaDlQt6Ptu70Awv7ipGxlDA
	 NlFF/+XQvKMUXKc3W0YAjO7dzwHFz/hzMccTvXwKp3sOh8iMeQKjpQo7y8ZzGq924IgmR
	 ALKh9uhj/NFKrrUjdZeT3lK4TmBXlYmHsL35ovHKS4rK7qfg6PI9JD7Izeva73CZeXmcu
	 apb4zycJMAfy74fOHluCN81KJO4CH0KS8XMsOvNEu8OYAgAUlqn75Le5xMTmGRK3NfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haoJjshC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3B9606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haoJjshC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336231F00936;
	Tue, 15 Dec 2026 22:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373284;
	bh=MT2yLXrLnyGVGokIP3E3RQynAoh3+Ff6AJ7w7L/7wNk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=haoJjshC75Pn+wNzujRKkXBYwlpPszLJHiOjiYhw9oZ2CJOMFHL6yFtEFXTgGsmen
	 p+8YqjMvXdxyOLB2K1OGdKxSTKDQBdUkyO2ynnn1jaeeyOg2urO5VQ/aOZ4uJXyIuO
	 290rT54G5LTHKF2/OknfUEJbKaZK54+9Nw+V2NfJBkth/QdSSksq0W+FpcFHzpGua9
	 hHaMI8EpHFlHMZsa3Z1lRbn9NFi0jRtcbA4QHKZp2+i6xO3DvCAWovmmEspbX4rFVk
	 KegNAIRRIP3lvpGPcVWxXYZBMcwdviWke9abjW81zkOJzsi0NHaVU8QhSqCl1likXt
	 w/pJDXQnHRUmA==
From: Christian Brauner <brauner@kernel.org>
To: Benjamin LaHaise <bcrl@kvack.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: linux-aio@kvack.org, linux-fsdevel@vger.kernel.org
In-Reply-To: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
References: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
Subject: Re: [PATCH] aio: overlap the grace periods of the kioctx refcounts
Message-Id: <20261215-rufnummer-amnesie-stollen-c3326267a4e4@brauner>
Date: Tue, 15 Dec 2026 23:21:21 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Mon, 14 Dec 2026 05:54:54 -0500, Qiliang Yuan wrote:
> io_destroy() and exit_aio() tear a kioctx down through two percpu
> refcounts. kill_ioctx() kills ctx->users; once that drops to zero,
> free_ioctx_users() cancels the remaining requests and kills ctx->reqs,
> whose release wakes the waiter. LVM tools set up and destroy a libaio
> context in every command.
> 
> Killing a percpu_ref waits for an RCU grace period before the release
> callback can run, and ctx->reqs is only killed from the release of
> ctx->users. io_destroy() and the exit of a process with a live context
> thus wait for two grace periods back to back.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] aio: overlap the grace periods of the kioctx refcounts
      https://git.kernel.org/vfs/vfs/c/2415fbf8ddc2

