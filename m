Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129409;
	b=kPRL5nz/7n3KrcJJ4szDHA7kD0Ej0oSRzBsa5mQGY2yd86hTufqmDKtYFPlX4/xX0al3
	 OavXNdLZXYkP1MEK4bka7nydFintzdmY4zJ9OrqoUPkLs6+D7HMg/M2NYewd1EUJpW3xD
	 0g0njG1QXz7b8pWxj632CJLuTKGymsQHaEyBTksRgkMItNmUzQtsOzuzJPCESyIoiO8Gg
	 v5etMUeR8sqExs1DPzifqrLb0fzdgPPEwkbeHRjzOjn7h+olInILKCjqHL3ySbbrCxuzp
	 c9iYcLeAYAB9GS3F23ErvOl3AIM6O+ImNl+OCS3BBhA2DbBewjn84tAXfOWvW/DIQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129409;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=rh//GvRaeOgiNMKkZgCZFOqd2NkvQPYq/rajmk+wApY=;
	b=RH04MKay9Hd/IqV/M7ZQZ+6ioZIBpPA8l3ePH6OcwvJEoF98Ary4GAKDzTeUEqJiolwa
	 QcmqNrhyE+Ig1tKrPGacb9U9RzNCm1/EK6WEVUBUCyp4K/WWMPaFSp6/htp/QL3GtNHPQ
	 1daW7QFB0lTV18ddk2IWLN7+rrOHODS+dmaXSsaczr+Midy0GFlRiYhAOQBec/naATJrX
	 AAVTMVBrwIBN/l8GMIwGFqGduAy+kpN3JUCfP3MllUS2XeSDmJWCn4xNZXWsIu+JQMKo7
	 M6+k7+U/8H5gmsDLVd7wYojrytVt7K62HOzYluAK3aKZe1UhS1YxFM1uZCZ6rO6uS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+glwQax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032B8606A31A;
	Tue,  1 Dec 2026 12:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+glwQax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B0E1F000C1;
	Tue,  1 Dec 2026 12:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129408;
	bh=rh//GvRaeOgiNMKkZgCZFOqd2NkvQPYq/rajmk+wApY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=R+glwQaxynpTQxqHDCZKY2sIEigqU1xeBXU216VmcmMCGRw2YXzuSNNEwDQcOs4xR
	 0Sg9cnnb8zpRfACXqMrN7nFyVJawSzu5e5ZsPTZpqAHS5SFuwo2JEOdUMzq4YcTlEL
	 ehjOgiMq4QI5hVIxZUHqFMB5R/4ZW29OerMhdBrJGOn2/73SKJ30qFNe2IDmyyzOiO
	 UwvubvzlnWfUFggEYEM3Ax7QvN6UsgR9NXatokDGzhC5+7GLsumdRi6xrkRMGV2QMj
	 ESbyit6CICjnlU2XrBiJRgwc2eH8Ct7JSs7hgVO1n7iNgdTiOxqDmVY8cUS3pXPUeK
	 4F/qAWdFLXsXw==
From: Christian Brauner <brauner@kernel.org>
To: Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>, 
 Shuah Khan <shuah@kernel.org>, 
 Bala-Vignesh-Reddy <reddybalavignesh9979@gmail.com>, 
 Wei Yang <richard.weiyang@gmail.com>, Amin Vakil <info@aminvakil.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Aleksa Sarai <cyphar@cyphar.com>, 
 Qingshuang Fu <fuqingshuang@kylinos.cn>
Cc: linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120033004.1599189-1-fuqingshuang@kylinos.cn>
References: <20261120033004.1599189-1-fuqingshuang@kylinos.cn>
Subject: Re: [PATCH] selftests/proc: stop depending on glibc for the mount
 API
Message-Id: <20261201-fliehen-kursniveau-knapp-e0850a1f674a@brauner>
Date: Tue, 01 Dec 2026 13:50:03 +0100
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

On Fri, 20 Nov 2026 11:30:04 +0800, Qingshuang Fu wrote:
> proc-pidns.c calls fsopen(), fsconfig() and fsmount() directly and uses
> the FSOPEN_CLOEXEC, FSCONFIG_* and FSMOUNT_CLOEXEC definitions.  glibc
> only grew declarations for these functions in 2.36 and does not provide
> the related constants at all, so older toolchains fail to build the
> test:
> 
>   proc-pidns.c:118:28: error: 'FSOPEN_CLOEXEC' undeclared
>     (first use in this function)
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

[1/1] selftests/proc: stop depending on glibc for the mount API
      https://git.kernel.org/vfs/vfs/c/4f03ed86eec7

