Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590813;
	b=2maWmrCJ1iqZRxka7xl8pooi2UCYoLoSh5jVRzsDfiM2SDPv7j49QxjIsZ9TyF5OzMpf
	 8iNvYJ9KcKau+whPaAQQFvnf9eLkN1Q2Bz38sAxFgxw+xCC96lnyL3C6cp3GvBKZLD2EJ
	 HQe1TzLRjvwvQmUpnzNzIfhqeeT+jXLH12iGG2Fz7TOVCOXqFR4za0cC4mCEPEg1Tk28l
	 7bspJKw13XSvx/1qmxt6iuqXAucT8u9kNjwBfzIRFsFRNxudWhLLQHQnmLScK4ZczKwcw
	 FyblxUgAMdbxRB1IN963YHsz1Bp5tn9dd8JQvL53IF+GVwVP4/UuyPWME1mTiMHBxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590813;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MBd+az+H8HRQy5LvcoGHuWDbBWsHM7c0SK7hFFYI+Bw=;
	b=eYgm2//eXdXZvYgay04ciE4CvhEK1UJ54GK6Y1ClhRey0/o/4HVhivDKpT2lnsxLdoOM
	 idE428zbFcHBp4ndq+4aWvAi19bfhOY5RFsD7D1VzjRlAHStA64PJ49rM4eyGWtxt+Q3L
	 PFMRjgA+B1RphtR0KwQQCG+y8qWIWPIVw+CMENrUWKqQEwfGeCigZbjoqocr861rnEuZx
	 tDouv1KwUEmyEqjZrLFVA/yMR/IzPMJlF4HzB3IsCNpUZ7JBIhJpOUMc5r3MFXCLHPAa0
	 1e46BHpIZBtz83y2DdSKUoxUz9Peik+o9Sv1Of0mAexFNW+QXWAFy8tYP5aVW+ajdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVG8HVST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53218606A331;
	Fri, 18 Dec 2026 10:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVG8HVST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DB71F000D9;
	Fri, 18 Dec 2026 10:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590812;
	bh=MBd+az+H8HRQy5LvcoGHuWDbBWsHM7c0SK7hFFYI+Bw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UVG8HVST354E23xaLBptgQIYBUWjZ/Hg5fUWO7weUzEg2o+l/fWfp4HbL52kqrPq5
	 MB4M2NTqKEtuEjwv2cFaAAgBH2zJOQvDA36IQwDYW247adl+/KMMHy9IC8r97Gv6Ep
	 ytXHXUzptfTu4N5w+oz1nQF7hC5mUozQcqjqw9Jm21/rhnNntOr8Opfk8TCrUH8v+V
	 FFbubvRrO086tqVOMNZXVbXczMGq5ZbYO22vmZnhLBZ8Ucd1y3yXE/VPxUeffGvLxF
	 UH1kGdjO8m3Jgr/7FOx2Me+fyeEPw6+nfPIAfQ6N7ByX3pHBoAVIUug7Kf7aQmAd0I
	 K3DaEjxsVNYXw==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Josef Bacik <josef@bacik.io>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, 
 Alexander Mikhalitsyn <alex@amutable.com>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
References: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
Subject: Re: [PATCH] fs: refuse RENAME_WHITEOUT if the caller isn't mapped
Message-Id: <20261218-fernreise-seitdem-musizieren-3f140e53809d@brauner>
Date: Fri, 18 Dec 2026 11:46:49 +0100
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

On Wed, 16 Dec 2026 15:17:34 -0500, Josef Bacik wrote:
> may_create_dentry() makes sure that the caller's fsuid and fsgid are
> mapped in the filesystem, but vfs_rename() only calls it if there's no
> target.  RENAME_WHITEOUT always creates an inode though.  For example, on
> an idmapped mount, a user who isn't mapped can rename a file over another
> one and leave a whiteout without a valid owner.  Then nobody can unlink it
> until root changes the owner, they just get -EOVERFLOW.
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

[1/1] fs: refuse RENAME_WHITEOUT if the caller isn't mapped
      https://git.kernel.org/vfs/vfs/c/d3552fed23cb

