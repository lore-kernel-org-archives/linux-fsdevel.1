Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373321;
	b=QzvjEHK7R4SIwDvREPdbKf/W10jpM8qfGOfLH7RG+YDVwZ1duimLgxF8PG1Ii94c4gGU
	 Gy+vRwWhOD/a2lzZf3zWDdEMghSR6YfFCpwWRW+dwuJnY5ZhXStXGzOX1txGTUlv9q/et
	 LhUYXYKUMCPFA//ivuTGGgb/75+sQsmxra85vLCpa+Yq4l8FltuJdYXyMZAUyNe+p470C
	 AqKAkBVtkktlOf53dJxyyqzzvnmUPpGZcnaRE5UcFNUgvgo5fhuuCRVRin7b9ipWQgguh
	 uTc16qSzObeC1Cl9XqOVDma3GhwOeZgdeikIDaYSOox+vxnPd8LTyO+f6isWmzMMnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373321;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=IM9zdYZuGcZ+6U+yxl2N8VSQLdjyd4x+yuso18218ZY=;
	b=QPDqGRnP8U6D5X4qH+1gAdK3DEKSvkUw113NXuC0NLkFPCFolM4ulYVUx5yriWd/kEHr
	 WR3MAZrglzme3xDorUGqSALAeX+CjrQ65ctIYOfASf3hv6r3mYTtbrCxkp7SjQuNMPZMR
	 daPTR2KRmxB3b9PmkyI0RYcIehxFz4K/QYlmAf9C/CQvTCGG+q/7sJXyazKBtBBzGEHev
	 7uS/azKv7clJs8B8BWCHsV1wY4X4oCqRbdd6R4HE98I4SdFvszuOBVOk+FTvoTU1mlS6l
	 qpxyO0Iig9GEeE6LZsqkJLmd6F3KbjT8ed9aCafKc69JfHYnE9Jbk/edrjW/FgiPKYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCqczSpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D60606A31D;
	Tue, 15 Dec 2026 22:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCqczSpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC211F00936;
	Tue, 15 Dec 2026 22:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373321;
	bh=IM9zdYZuGcZ+6U+yxl2N8VSQLdjyd4x+yuso18218ZY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JCqczSpxSh4a0FKV8hcYBsHsYPI1KcurAekoIFgMeXA43LmAYZBB5awJ3ISxPNbqu
	 VTzF3PEshmD1HKh0bq5eqd75InZzZW8r39td1gjOStOnEA2ldUsSdNVqdzEZB3iN4j
	 mOigQscTtnRji05qdzAklv3UmQ8hn+vHCt7RvFN5MmP+xZ0lNfsRuCIjdobAN9XTNI
	 MnOiMTzaMQFG9UcWfPZrAAd5/xtStRDLwco4EYU4ys2w1K5L7mGGqLfT8CUUteWmtz
	 9yihIUbKqTdgYxOSwATr91T7EKep77SFZh7zz2dC1ZbFHkfRewVCf7Z0CifI4iwkkw
	 54LX4EyfmrDOQ==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Emanuele Rocca <emanuele.rocca@arm.com>
In-Reply-To: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
Subject: Re: [PATCH 0/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
Message-Id: <20261215-wohngebiet-eisdiele-beieinander-47eb82c4c731@brauner>
Date: Tue, 15 Dec 2026 23:21:58 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-61706

On Thu, 10 Dec 2026 23:28:13 +0100, Thomas Weißschuh wrote:
> The compatibility machinery around struct pidfd_info only allow the
> addition of new fields at the end of the struct. Any changes in the
> middle of the struct will result in garbage data in the fields after
> the change.  Currently this is not enforced in code.
> 
> The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
> coredump_code field to pidfd_info"), breaking the supported_mask field.
> 
> [...]

Applied to the vfs-7.5.pidfd branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.pidfd branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.pidfd

[1/2] pidfs: Move the struct pidfd_info assertion to the toplevel
      https://git.kernel.org/vfs/vfs/c/3acfb42797ab
[2/2] pidfs: Add assertions about historical versions of struct pidfd_info
      https://git.kernel.org/vfs/vfs/c/93179d1efbbe

