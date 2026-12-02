Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199174;
	b=jkJodHg1JQ3OYa7+lJRtVNHwNcidTgnQ7ho26Ewt7GKONO5P3t9//vTWwDhLfQXZJ7qN
	 oAwGkI8P1eVFFquxe0k8Bh2F4RdP0M2RpxTCwEa3jzp0YSwrjsID1Y3eYUjfpi5xWUdcP
	 M/T0HsMXpViNxUWDAytPL1xEbY96mWDi6NVN44RAmts4txoCzJ+J3CC53fV+O6N1G9XzG
	 zxETUCcfrkHVjmF24Ne3CPN0BkIxyCdU5cF/dUqrCFkhZkxK4uIXNauf8TLWod0KH4Vc4
	 AT02FML+mSQSXPQSBDUB2iOSUoOF0bqTRW6jnorO7QRJSiQ1EnNmmTHPQN7KEHrL3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199174;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Kv30TPv63EPIg103qF538MX5YCBl5iHFcTCQmyzhdiE=;
	b=h2SKsgQBsdnwo4vT5iP3pWbJSldS0TDH6eRzBPZJOKrz6SziJde6WIfUVv5WgpxXSmCQ
	 CfZrMBm2UfbDmI9hzbhpxGENs+LOZSJirg/NDiGGEwvbeBmd63+CffpdlzyVQfkuWJ3+8
	 X03GpgEubMSdjUkCH2Ok6T06kshVRcG3Q9vZOO+Q3zwwJ2Zk+jCGvTofFJhvEnexitZ0k
	 zksPY3dmbaMbC0lQxmYOMsex4fimebMEcHuQvE4/dPsZZq4rLpIU4o8mwwJoBnIcJ2XPm
	 Nj6MOLCsqZfKl7WYu4P0QiWxblZL9ujnJJzSH261fRB54PlyZzsrtVbTtwQvMKfNx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m1/R1UP+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C4F606A31A;
	Wed,  2 Dec 2026 08:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1/R1UP+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262F01F000C1;
	Wed,  2 Dec 2026 08:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199174;
	bh=Kv30TPv63EPIg103qF538MX5YCBl5iHFcTCQmyzhdiE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m1/R1UP+7MenFHlwhsf0/xrtV98IXVoG5eDqbL0GZQ+xYyRUuB6eDZX5osJ2Si2ai
	 vD3LLKIFZ3C1vvVw7HYBhhCxQAPGfdhOKXY6G8WqUu9nTcfR7ZpLvqHdHX/nyO28pC
	 h9C8HvD2yMdILIRrWgqOBKkbPx9cVUbd2OJgXPBjwsMhi2qKzoAKT11Q7gx0SSmgGg
	 97ysExxj7aaOmbjqP+0WVx103EQ7IvkntKa5n+yrD++sgtD8SIPI/i3lPCaYz4Ml0q
	 y63yRtR9MwTla0O8AspPrl42E+daMLu+13YETwMHuCF5HmD1/rjLOZTuGzrG4uelRP
	 WFKa+lFv4t22g==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>
Cc: linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org
In-Reply-To: <20261119-mgtime-v1-1-fd28399a5557@kernel.org>
References: <20261119-mgtime-v1-1-fd28399a5557@kernel.org>
Subject: Re: [PATCH] fs: use multigrain timestamps only with nanosecond
 granularity
Message-Id: <20261202-eskapaden-lastzug-abrupt-2df851331ea1@brauner>
Date: Wed, 02 Dec 2026 09:12:49 +0100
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
X-Mailer: b4 0.17-dev-04696

On Thu, 19 Nov 2026 16:41:01 -0800, Jeff Layton wrote:
> Multigrain timestamps promise that a change after the ctime was
> queried shows a later ctime: inode_set_ctime_current() takes a
> fine-grained time when the coarse one isn't past the queried value.
> But it truncates that time to s_time_gran, and on a superblock with
> coarse granularity, such as ext4 with 128-byte inodes (one second),
> the truncated fine-grained time is no later than the coarse one, and
> the update is skipped. The inode is still flagged IOP_MGTIME, so a
> caller relying on is_mgtime() for that promise, such as nfsd deciding
> whether it can move the change attribute by moving ctime, is misled,
> and the multigrain machinery only costs a fine-grained clock read.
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

[1/1] fs: use multigrain timestamps only with nanosecond granularity
      https://git.kernel.org/vfs/vfs/c/efe0b498cbce

