Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131135;
	b=aRcJAqR9l3SymnwcHOkuLLuw4/u9XGa7MqnC5vJPLmQ6zQSO96phqsJoAg6IcUdvCE69
	 sqKezQL/Xxh1E9d7IUoK22/seL3emnrznIknC9YDjpck1pmOSgHyX4fU0OwvIi+9Xyc/a
	 k2otuIv/9pvwBz6IdRjLrqJObhP5XozuvCdZS1s5wYtDw0DLYlHOPwUOIA0KM+BHPcrlI
	 NK5H9xn9LRCJyQuB1XOJBNoBZ5x+AmDLhlGKenj+wf+QmnYMrI2lzSX0Iia0FvsdHct0x
	 ylQyVNm4E6T+Z3DPAEg6Wkt3Tzd/bWb1ha3QWRt6pBVt4J5fqMWR3Zu1pWtd/dysamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131135;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=QIbGJTzTdymjrO/iF58ouy7ZNJwJRIKkaAM9NjmbM0c=;
	b=Vkl7A7oYVjDgCkgjJs1Kgh8c+PGO5BnkOebGjyaWJhZK1pfdWyEyNDBOgVg4qd1CTGh0
	 SrBIGH8stSEeLCey6MCdt5sY374CEeuM7TGJVcSOQvXojlZJX+/rOCw82XfWXVoq5FTPL
	 UOBbxz3FbKDpZZydCQOYppdBBbYZJksgjOFdW/mulScAzFQoHSpVSo1u722W/d3YjU1kK
	 XFcI6Gzm99eTDzZsjTyFA+9PiqSeHMuF9vfLA+9hbEzxHYfUGQyS/vX088fNcwu2PcquG
	 encfgBT0PSri8RDIMZrV7KkK4LzP3oQcbd2z65UrcuSU6I8udykaR1kKpWX+zAQPrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/vHUHSU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AB5606A31A;
	Tue,  1 Dec 2026 13:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/vHUHSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E801F00893;
	Tue,  1 Dec 2026 13:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131134;
	bh=QIbGJTzTdymjrO/iF58ouy7ZNJwJRIKkaAM9NjmbM0c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=c/vHUHSUEsLTLNVFoyXmuxpobkNNiV5Xy/8pIEFtPLC6EpKZb14pSMykA9RpSIQcR
	 IEsb5CiEQk6YLUgxHAd8wIsEb2pGzourGdqLWd3jqaMhKbGLiAZyZ+/co0O2G4ijtY
	 qdPpHOgbrNr/BIgqXhAGOfOTl1zkY5V+EzraXXvFSztlnrtJ+0tSjM8KJiBoIwCChM
	 xk4DkFTnkyzisiJWWPpdJiUfaOHmMWgT8tOqoIEJWcpawfDeGphxi9QLrOKY3jzY85
	 I8d/Y32JVSA+llPbA7K9icPR9G+1g7/c5BTDFSQlEoYhgm6cZhrMALNZqw9/MHM20Z
	 SqxoiKDbsh7NA==
From: Christian Brauner <brauner@kernel.org>
To: Al Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
 Mehtab Zafar <hello@mzfr.me>
Cc: Jan Kara <jack@suse.cz>, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128134221.64884-1-hello@mzfr.me>
References: <20261128134221.64884-1-hello@mzfr.me>
Subject: Re: (subset) [PATCH 0/2] splice: handle zero-count sendfile to
 full pipes
Message-Id: <20261201-realisieren-entziehen-mithelfen-1b6956f1b36c@brauner>
Date: Tue, 01 Dec 2026 14:18:51 +0100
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

On Sat, 28 Nov 2026 13:42:32 +0000, Mehtab Zafar wrote:
> sendfile() sends to a pipe through splice_file_to_pipe() directly. For a
> zero-count operation, that helper currently waits for pipe space before the
> lower-level read sees the zero length. On a full pipe this makes blocking
> sendfile() wait and nonblocking sendfile() return -EAGAIN, while splice()
> returns zero immediately.
> 
> Patch 1 returns before waiting when the helper receives a zero length.
> Patch 2 adds kselftest coverage for full blocking and nonblocking pipes.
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

[1/2] splice: return immediately for zero-length file-to-pipe splices
      https://git.kernel.org/vfs/vfs/c/63c480154381

