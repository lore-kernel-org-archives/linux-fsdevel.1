Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057543;
	b=CwuSfF0kHLo8Rb6ghTcAH7h4XqmLk6pI9waCaC2HDWvUpjwuLFMolgni+nM+h+xAv1DL
	 hlbUNofvMBJn2YD7D/J9fHtAd6JzWuUaU+dYiWfJBUK9Yqe0Py7nxU2Nw29mLWs1KFOgQ
	 vPWgTZ28TjQjKUr3I1u0hhnFGtkmn5n/LMzSKdUwujOfm7g9xlDTdb0p+nu6BZlqA6V1V
	 dTRV2YUeOLdIT38t9G6qFS2vLbMVIyny9GhV+NutuUIp38WIkl2f4X7IeY2tye1AuHc6t
	 MHzuTAmAD7rRFlEuk5c1WXMmghHaM9wl3kDITkfW0DA4Pe1khPZgKtEjq/N3pFntcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+5xXq9Hy3NxpcAP/Z8/URjeaiSfk3dHkNdhslKdyDbo=;
	b=qES3m4CFKp1wfmMjZyM0zYqOuqMKE8cU+Bl3CqUCn6cOhVH5oYu1+IvAQotuCJ2bGobN
	 +XreUsniCNZhaRzuNz02HDDemzPx+3KZNFECZ6yFRJ1Mx33zupByaOGRaeMgudxkaszp9
	 FrA+60Yq3UOnd8ewnoFmtdj3QLKTOjRa3LdLiy215FEAef0j/TjAaXzRa2Fyfu0BTDs2M
	 xo9t2nA6cQxm2umfTkwt9fx8XYQ0V9gumbr644HOSKroOZ3vYfVThLGiiqzMiXUivvFGj
	 ycKt9//7AIXKAV9DLeGypwvJSeydy+zHJGvuNQL2Fj97Db3ULopZ4ZYu/c2mKUb0rDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fpAq/5B+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CFD606A31A;
	Wed, 23 Dec 2026 20:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpAq/5B+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE771F000D9;
	Wed, 23 Dec 2026 20:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057542;
	bh=+5xXq9Hy3NxpcAP/Z8/URjeaiSfk3dHkNdhslKdyDbo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fpAq/5B+PSHoZakImwyYCmSG3vMrL4EVVo4j/IpA3E2MlnlML8rxnQbEe8nJz3bdg
	 t6Ac6wRHYuibBmb71NIsqYlq+IZlwwKu0ImcT9jc+KmoF2tWMc4vHzjsqev4BxZSmj
	 NGRZUB3TdJngyStu8j6+2HuOrRQ8fbSLZaJyz9TFL9Ioz1bAD4Dp+ddIejZoe9qDXQ
	 XVIVYVpbvjPzJr7giXZnTpsxHgQQbJRSBLh5v0Aw1YKiR+eNiBw4ocPY3Eed7F9/jH
	 e2JWK+eClzmnv9iYsuNO3s4haf3BTuT2TkclqlEEIzNbxfKimT4btv3RSqyvY585+I
	 kphyE752gqdvQ==
Date: Wed, 23 Dec 2026 12:25:40 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>,
	fsdevel <linux-fsdevel@vger.kernel.org>, boris@bur.io,
	dsterba@suse.com, fsverity <fsverity@lists.linux.dev>, clm@fb.com
Subject: Re: [PATCH] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Message-ID: <20261223202540.GF6642@quark>
References: <20261222094943.463506-2-aalbersh@kernel.org>
 <20261222190402.GF817903@google.com>
 <ayuRD6GYsETEZPFc@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <ayuRD6GYsETEZPFc@aalbersh-thinkpadx1carbongen13.rmtcz.csb>

On Wed, Dec 23, 2026 at 10:31:06AM +0100, Andrey Albershteyn wrote:
> On 2026-12-22 19:04:02, Eric Biggers wrote:
> > On Tue, Dec 22, 2026 at 10:49:42AM +0100, Andrey Albershteyn wrote:
> > > The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
> > > Filesystems could return verity status with GETFLAGS, attempting to then
> > > pass FS_VERITY_FL to SETFLAGS is not allowed.
> > > 
> > > The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
> > > however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
> > > doesn't work on BTRFS for fsverity inodes.
> > > 
> > > Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
> > > file that didn't have it before. This fixes get-modify-set loop for
> > > BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
> > > file_get/setattr() path is fine here as this flag is cleared right
> > > before fileattr_set_prepare(). The future fsverity support in XFS would
> > > also need it.
> > 
> > It would be worth tweaking the third paragraph to make it clear that
> > FS_VERITY_FL is now ignored in all cases, regardless of whether the file
> > has it or not and regardless of whether the filesystem supports fsverity
> > at all.
> > 
> > It does seem it's ambiguous whether that is actually the desired
> > behavior for FS_IOC_SETFLAGS or not (vs. ignoring only when it's already
> > set).  But I am fine with doing it this way if you think it's the
> > desired behavior.
> 
> The ext4 and f2fs already skip it regardless the current state.
> 

Yes, I think it is acceptable, just the commit message still doesn't
fully describe the change.  The "on a file that didn't have it before"
part is misleading (there is no such condition in the code), and this
commit also changes behavior on unrelated filesystems like tmpfs without
explicitly stating that it is doing so.

- Eric
