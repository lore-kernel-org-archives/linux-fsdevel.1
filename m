Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991992;
	b=XGH+o3cQOy6f1/nkRLrY0nTLutAiGZws6YmiaFAJS+Shou/gLBL6XE7FXJ7CuWjdaoQq
	 bG17iAHe1OmCrG2o5GuYNikM/YA4HwaisJzqwWjOn237luWZjUDqpwrNUikWA3N3b90Kr
	 PqMQYuE23YDyiS0WGvUBomYNv1QQ7LpGNQIUdWLkSqlVXVtKxaMdkeRITy0+R/9vyvMV3
	 M+N6Cb/VreAM4QCmouiEL7zOdH5+eC5Qsudr300TreShZs0zeaZMoOSLDqU5zZLqoA9y9
	 o5T2U3tMzES7nQ7MrX1Mk7PAAk1cgEbZc8Ihlt+VStTBFZAqKEjusg1bam2EUjf8l0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991992;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=QjB10m+NzEVje35VdLKGRbrEybiUPQmhJdoWshCqWpY=;
	b=TZ/YHuunpiZvlS5mKeTavzSiS1xt8vth6w2rAOrDTzYq5Nt1IMMMpLAa1zcyeVu9w49Q
	 Qj9CxvoebalZdk3v5cISzVteN7loQBZA00yFUaiOCi4dGKY2EtshD6/t2YdivlBwWTzf5
	 p0NcoAOkqnWUvs+P5rrO1NbOI1FabQSgOCfitUrZTQ9O2FL5dgiFF0ePE4kUK4EZO0qN/
	 euKnYDslPSibmE7mQk8qZ3T7T41GL4v67br2xRvg/MIOyeaUuoQJz6es3P0Bv/7f4t5xv
	 x+gVqHuouzJ7Iw+cyhEUmuOeVq0c1bz5BdEhmGjLwDRV/HxwqqcGye4NhrpcyH9AWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7IsLk8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6603B606A31D;
	Fri, 11 Dec 2026 12:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7IsLk8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E121F0092B;
	Fri, 11 Dec 2026 12:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991992;
	bh=QjB10m+NzEVje35VdLKGRbrEybiUPQmhJdoWshCqWpY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=R7IsLk8OSo+23JTeaMTR/DdZFtZtn0yIbZUIKp7G+ZPolc2TFZMfqT3JJQG8hRxmN
	 BQPk/TbCwoVBtKnxRKi1XoV3hQ3AdORap8gxX33cmNOwLsby8BvZ/wfXiJtXxz/+R0
	 DERPvCOxxcFowUSfuPzzSmOLXI5zF5uQxVt/gybwEQxepnoah+e1duFyl9jS4pajnE
	 95pU9j2WUO8NemjmNoxpmS6iJFENF9KsoAAjHVZny3SXdGoO2w0ZCsUtJEOQ2+0zey
	 zg4qE7usmgc1+Bkb3LVBBGpHhBh1BPpK3nJeQ1JzIsJgRFconP/+eecCqwqLlc10rT
	 UmY13GDc4crRQ==
From: Christian Brauner <brauner@kernel.org>
To: Shuah Khan <shuah@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>, 
 llvm@lists.linux.dev
In-Reply-To: <20261201180855.740952-4-sashal@kernel.org>
References: <20261201180855.740952-4-sashal@kernel.org>
Subject: Re: [PATCH] selftests/proc: avoid an ordered comparison of
 function pointers
Message-Id: <20261211-sandige-fernsteuern-rausch-24e87635225c@brauner>
Date: Fri, 11 Dec 2026 13:26:28 +0100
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

On Tue, 01 Dec 2026 13:08:52 -0500, Sasha Levin wrote:
> ASSERT_NE() finds out whether its arguments are signed with a relational
> comparison on their type, which clang flags for function pointers:
> 
>   proc-remove-mapped.c:132:2: warning: ordered comparison of function pointers [-Wordered-compare-function-pointers]
> 
> Check the result of signal() with ASSERT_TRUE() instead.
> 
> [...]

Applied to the vfs-7.5.procfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.procfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.procfs

[1/1] selftests/proc: avoid an ordered comparison of function pointers
      https://git.kernel.org/vfs/vfs/c/6eabf2c664be

