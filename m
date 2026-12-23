Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018270;
	b=brAuZXOF57A2pb3UFxxLuZJPLab1JpHOTnh07zPzAyOxWfn6pIlAwZ482/rtPbONcEfa
	 GyJ42d1pAki1pgwPpjAytUG+wkgmaW6rbchcKzFFj5rG83BhiPhFgUa5E1NUiya2FxUmq
	 puHW0B+yz9RxMxjft5hXD7lJvzl+QxKPgZ09G3B49oHsijhw1a1/6hi4bE+APzQEyljSL
	 NCkpbny/we89YPaocR4DMl/t6g7sGbqoMyoVenFlf3OIBbt0Uvl5tVhMglD4bJ4Xes/CI
	 ND5nbk18mWCzfJODDLhPy7PlFILFJX/ojFBNdKmcaWyffsC4ziZi2AvESXcsJQOKRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MWbSO/m9GmUktVVgLVhmAshMaJV0nQpuWD6/wp+jM5M=;
	b=z2030bRly99iunLT9ygEtknNUHQFJiAgQoiqU4aEPrV+0dgOFmrVKEIfLUueFLhqjmYQ
	 qF4t0E7QP/sQBOR0bidMsSBptlb34Cd2CM2kGjwhX+fgSakoK2tDczjV/EtdYLLwIsK1t
	 /JiCoJatneOjJvWzOXfGRZ2ooYH+XG7L/6bUh3+5eMBorg/ZgrhDeRVi4CdNI0DlKtive
	 OdvFb28MHrqbdgpeObGlgTR9jPNYv+tPh657Hq1l5vKNk5hKYhBQ4P7K3F5n3ygZcKmor
	 VjqtJBmLnMog+DYuF8d/YejFz2ihPia4CP906Lgihv2atyDOuN0aK5qFOdXz5RX/EZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O836w//4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C180B606A31A;
	Wed, 23 Dec 2026 09:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O836w//4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBF01F000D9;
	Wed, 23 Dec 2026 09:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018270;
	bh=MWbSO/m9GmUktVVgLVhmAshMaJV0nQpuWD6/wp+jM5M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O836w//401inRdIXjrMs0U1JA/6DTYhDfcIwMrNDE2NdQBvNXdy7MAER0Wbeh3Ur8
	 R2nbUTe+gCnJH2saikXQAycf2P9FNuLUQTCSW77N5ndkBZlXcvhBsKi5YiKAuuDket
	 R8yB8F+9FDxQM0tpyZDU0gH7i5X5i0q4M8eSIXNea4PLGQa5mZ1DqIiYgqnq9tZOVT
	 jl/9rMZpkh4VtBxCta2kMneXCasSeglYRtCupfnUHevR9xqqi8fbXI6trD1e54Wdic
	 qunX72wySkb968B6y7DKNqLMQXeVKXrs8vAn0jueulHu/x2tWRxe76H2Y+RxRLRHeR
	 cmtQtLYrJHgXQ==
Date: Wed, 23 Dec 2026 10:31:06 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>, 
	fsdevel <linux-fsdevel@vger.kernel.org>, boris@bur.io, dsterba@suse.com, 
	fsverity <fsverity@lists.linux.dev>, clm@fb.com
Subject: Re: [PATCH] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <ayuRD6GYsETEZPFc@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261222094943.463506-2-aalbersh@kernel.org>
 <20261222190402.GF817903@google.com>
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
In-Reply-To: <20261222190402.GF817903@google.com>

On 2026-12-22 19:04:02, Eric Biggers wrote:
> On Tue, Dec 22, 2026 at 10:49:42AM +0100, Andrey Albershteyn wrote:
> > The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> > Filesystems could return verity status with GETFLAGS, attempting to then
> > pass FS_VERITY_FL to SETFLAGS is not allowed.
> > 
> > The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> > however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> > doesn't work on BTRFS for fsverity inodes.
> > 
> > Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> > file that didn't have it before. This fixes get-modify-set loop for
> > BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> > file_get/setattr() path is fine here as this flag is cleared right
> > before fileattr_set_prepare(). The future fsverity support in XFS would
> > also need it.
> 
> It would be worth tweaking the third paragraph to make it clear that
> FS_VERITY_FL is now ignored in all cases, regardless of whether the file
> has it or not and regardless of whether the filesystem supports fsverity
> at all.
> 
> It does seem it's ambiguous whether that is actually the desired
> behavior for FS_IOC_SETFLAGS or not (vs. ignoring only when it's already
> set).  But I am fine with doing it this way if you think it's the
> desired behavior.

The ext4 and f2fs already skip it regardless the current state.

> 
> Acked-by: Eric Biggers <ebiggers@kernel.org>
> 
> - Eric
> 

-- 
- Andrey
