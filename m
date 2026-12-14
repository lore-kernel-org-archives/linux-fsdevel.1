Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242443;
	b=Ei3PFUS2Ey2FRYqm6A/WU59NLqQvgkGvu+7HrQu+QK14fAeCbdyDubvTiI82mCn1E6ZH
	 XMvOI5cUg+9fPA5sdJQ+5wCxQdoGjwgS6cJemc0XzkeYKqIQJ6piTX+9qVjOZZBz/pcli
	 LF7mpFkLE90xNBFxyc5er00xB77pK5hTXZ57ESaCh/v8nMWauYAoYokBNUnrz4hxZI6wX
	 KY9tnzrb8JmdnB6nxxMmOWb2HBaryCdvpCZpCupQBgzjq+fmIMjm30PWC0dxhlLrBVtfe
	 AAMptmzeu9b75S6p3MoQXhAzHqkQeaITjl07oXAaJJ9i6jO4Ejpx8GglumG8CkcnETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242443;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=29qvnkTaWg4ioD7RugIEkKyJYXFblQyAHROMCnUS4y8=;
	b=n6HYqXl9wt9SUWjHkcFt7jQravT0eKtRKRkZrYU2yaLfBn59jXuQ2Fb8v7/jGy68ojFu
	 oB7I3lnx9VBLnzUWP5K3xAlh8K30JRAvwo8ScnsD4DsUc5QlCp5SMqeQnXuPuMmnqsBGj
	 QA5M18qXgXsKkN7XWcL1U7eqqhy1rdYWlQOqaw7OXEzwCUwgn3GWBOE8IUCz0Kw6PYCW2
	 /b1GxZrJLYnkOAJ65qGyq5Rkn8rVLDrXr6AFq3csr6rbMgNdxJGgfwCeQtN9xBB/cepta
	 L2lfp7XaGrh3Ho4enGMUfo6kZsUmIq8w19YECMfE/Wf/QyWzoTHlJKRU4/vlWfdmZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNTfoc4a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562B2606A31D;
	Mon, 14 Dec 2026 10:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNTfoc4a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0F01F00936;
	Mon, 14 Dec 2026 10:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242442;
	bh=29qvnkTaWg4ioD7RugIEkKyJYXFblQyAHROMCnUS4y8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MNTfoc4aR9w25WPezCjmm58z8YFM4bjKVtA7nxI1dSgvAPojcjE6/ug04ejHA08tC
	 lk9z0+1F9I20vH/kdlcVucLTvx9h/eqIT6R6zA0wFqjDk2EiIlsD6Sdpxo0aOP9/A8
	 KIZkYEMDSko+MqV/glFZKR4doMYB+AYA8LIabsc4TMh0Ct5WFGAZwKs+6tkwzKNOnm
	 zT68nI+iLmczhyHF1JTswYJQYH0ifPGtB/EHCj7OzXOJC5VfLsM90+ZXqfdLRupTEf
	 UBrf7hc0nnrTuUfjEMmX3/WRrXNOYRNn04rs3LJoxxb4UK4oSi5MYJdRAzKWD74uRC
	 8+n4b9ALMx8bw==
From: Christian Brauner <brauner@kernel.org>
To: viro@zeniv.linux.org.uk, mdshahid03@gmail.com
Cc: jack@suse.cz, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261119053827.69933-1-mdshahid03@gmail.com>
References: <20261119053827.69933-1-mdshahid03@gmail.com>
Subject: Re: [PATCH v2] fs: sync: fix overflow check in sync_file_range()
Message-Id: <20261214-wahrlich-bodennah-auferlegen-78c2a7896879@brauner>
Date: Mon, 14 Dec 2026 11:00:39 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Thu, 19 Nov 2026 11:08:27 +0530, mdshahid03@gmail.com wrote:
> Use check_add_overflow() to detect overflow when calculating
> the end byte of the requested range.
> 
> Reject negative offsets and lengths before performing the
> addition.
> 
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

[1/1] fs: sync: fix overflow check in sync_file_range()
      https://git.kernel.org/vfs/vfs/c/51e5958d1fab

