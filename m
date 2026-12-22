Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966244;
	b=ep3u7y1nP24YLmDfRT+I2UdSof/GplXbztyjUplitG9bk5+r/BrKWtUB6CAYOv5nCtep
	 HjKEe2ejJ0Z9jE+BvBX0XuLzuVUX6Hc2VpK9ZWsDMvP+4rAyYHn8ZFGRqPneE63PR1G8U
	 ZvuPq60O8c04p4MoLzo2YCrhmHghAxpOv5haS6ruDtUd4QUCU1F0PE50/E7AugMUNPKVM
	 Nd/fPCZ2AozavfvO10fWu/7g0RiFj1hHttdjej7qA2kOU247TIlx5QBUGLIwRBhVK8BsM
	 BqKOYx+plMnhSOqVTkvRIj1W4Q+71z7ICHRfmjvPs3Oc486sZT5sHgsH6QS0oHjmiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U8ZqngbK2I68kzFn+cBf2cJDw5+bi6iC2K+0TfDVBu8=;
	b=TiNY+I5j2/vuJaZr6pAYJx+EKe5kTF6J3rguPduFMQz9QfOYxq24WSW1oNT0ee7J+Kyx
	 cb412VZulbwuP4Lx1ZOUJndwsyJk0ExyAEOzyvlqXLvQ/uJK4LrIV9xd90UTKXexXRW2m
	 Q4t9DuBHxaTKwY2GVhERp6EmLKNYZW7FYlUt/7Yiu3kmXvisrOg+sEJXkISHPox9QcHCd
	 4RtqF83m9LsYjbKcu3z6yiwlopRC4o1nh/NLuHxRedh/7rayvDwpGrJzISlIK08TJ8NEV
	 +m9xxOABZFYg7ZVNILHCsMuAkmBRUqPImGvKbKhc547xsDxEMNmBuUvUWOxKEhmrB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFZOIcAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34A7606A338;
	Tue, 22 Dec 2026 19:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFZOIcAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0E61F000DA;
	Tue, 22 Dec 2026 19:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966244;
	bh=U8ZqngbK2I68kzFn+cBf2cJDw5+bi6iC2K+0TfDVBu8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HFZOIcAlPTZ9FHOoRZgtyAxWhYKRWsOppinWgpRqeXq/qsSzs+7wzY6F3Pkgwr8sm
	 vGbhQEZC5bDU5YtRfbmbD6qgdnYQri7T2Fx8bhzlD6OpOD5ynFQ4vqMcbINbOvEGN7
	 xmv+YTjHSy+Ls+kwFfTPfaYFHplHiDJstIANpkIDwLn1fRD5dDuP+mCtNg/r76RfEs
	 YsKuYVOaCjjr2COcrijr/VnLQWrZYUMqPTDLIifqOFqAKfSey+S52nl7s9itjnv20b
	 LSUVlF32t5tWyRNQJfXwhmDB983wOojLrgdfynniW2tT2Nxyut5TeX1YF/7eLwNDDk
	 56DZYdkbE5S2g==
Date: Tue, 22 Dec 2026 19:04:02 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>,
	fsdevel <linux-fsdevel@vger.kernel.org>, boris@bur.io,
	dsterba@suse.com, fsverity <fsverity@lists.linux.dev>, clm@fb.com
Subject: Re: [PATCH] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <20261222190402.GF817903@google.com>
References: <20261222094943.463506-2-aalbersh@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222094943.463506-2-aalbersh@kernel.org>

On Tue, Dec 22, 2026 at 10:49:42AM +0100, Andrey Albershteyn wrote:
> The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> Filesystems could return verity status with GETFLAGS, attempting to then
> pass FS_VERITY_FL to SETFLAGS is not allowed.
> 
> The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> doesn't work on BTRFS for fsverity inodes.
> 
> Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> file that didn't have it before. This fixes get-modify-set loop for
> BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> file_get/setattr() path is fine here as this flag is cleared right
> before fileattr_set_prepare(). The future fsverity support in XFS would
> also need it.

It would be worth tweaking the third paragraph to make it clear that
FS_VERITY_FL is now ignored in all cases, regardless of whether the file
has it or not and regardless of whether the filesystem supports fsverity
at all.

It does seem it's ambiguous whether that is actually the desired
behavior for FS_IOC_SETFLAGS or not (vs. ignoring only when it's already
set).  But I am fine with doing it this way if you think it's the
desired behavior.

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric
