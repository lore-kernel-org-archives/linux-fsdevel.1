Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948532;
	b=fFRiKm1FXM5PKhTUbSO9Doh8AnmSDTHwft53gs/cYv25GWdhn2/bMGbjfMGBHTmR4QeV
	 z6reuLr7HLcrSg/C+tFFfRkrLXJ7Si2N9KdMNRPP6zOkfBTA+O22q9ScfHJvHS4yRe8Rf
	 0RZhQRuUHT3wxtRfoaQotWBOdyYntJRMlhy1riMcb6d5FcbiUg2+YH/kewxxQk1/XIjmP
	 5GhKDO3JG3AlZM7Od+Tqv9GD+Hiqqg5RG3i+kbAzH5JKsCYSYk5LGVxwafh1Nm7NmlpCf
	 357N00xN5ih5C6a5zfFWC42Fkz6ksO3HJIX4SYeuF2q7l38seihAg5rIRKkuuwCbtWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hS6QnwNeCCpnHzlGWfBZTT7BzxZt2OJhiQbsF8IVRTc=;
	b=MYngO4VcoEI0fouLj6SrxXpHG9JBVOhXFLwP1pRX652sWEtol/jH0QgJKITlkGhQtDX+
	 0DE4H8Mwc22E3Gkt7B5DmwlkEt1UP2ZEUTiFqz4tAh90tHAI1Fj+/gK4H2yT7bmGFe+F4
	 43MNqeZtTBDBYG00trVJW3k3Sg8W3UQmbeu1sA8ldraT0HLX31orSzvnUbnsxA56h4fZ3
	 dQbIc7mCyjiVmtEBZnNQfjzJzPwTnhkce97+Ut2QLlZ0HrLUqT6xqbAw0rVbibchU7sOd
	 dgBFQ8M9arR+izBQ4E89fBSR3XK5l5x+PODOpqEHL753ejfZF3YEG8nXUQpUQBu7ysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B08B54iO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CA4606A329;
	Fri, 11 Dec 2026 00:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B08B54iO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CED1F0093B;
	Fri, 11 Dec 2026 00:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796948532;
	bh=hS6QnwNeCCpnHzlGWfBZTT7BzxZt2OJhiQbsF8IVRTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B08B54iOUAMB3XzCn/XCYNMV4OJxLfGjwIirnT/bR1QelV/MtMnXPg3mpKYjuRtPH
	 G4efJcI1E3Fs6UH9IMi8mfykZIwZetC2TJGmX7xaIuWDO7MrwQ8Ia/gJmcAJ7LEJ3m
	 im7EHnVdOedlf5UkN2ntR2MP2Cu1RhiHRpOhWbcGbY4eIC5DpQiUC52cWX5tXwsyyt
	 KBzgcCCMxaywhueYtCXaxNZpalfuG+mVIoLNhcRL1VbF7VqtfP/mkY1VVQoLzBJUJn
	 VdEw+TtINdtSYB4sSGYsU80kp+d8GL7aFVQEThaiSXyCiOuPLJeOrZll5pjC09tAUi
	 /ZyTLPcTBzbSA==
Date: Fri, 11 Dec 2026 01:22:08 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
 <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
 <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>

On Thu, Dec 10, 2026 at 04:05:45PM -0800, Linus Torvalds wrote:
> Could fuse just be taught that we will call it in a loop?
>
> IOW, maybe we could extend the context that iterate_shared takes, and
> let fuse know that we'll call it for up to X bytes in a loop, even if
> the *current* context buffer size is only 4k?
>
> Maybe that's what you man with FOP_DIR_ROUNDTRIP.

Yeah, it's the same idea from the other side. FOP_DIR_ROUNDTRIP just makes
getdents hand FUSE the whole 32k on the first pass instead of 4k.

Just letting fuse know the total isn't enough. It can only emit what
fits into the current ctx and it drops the rest of the reply.

So with a 4k buffer and a 32k hint it would ask the server for 32k, emit
4k, throw away the other 28k and ask for them again on the next pass.

IOW, fuse needs to learn to keep the rest of a reply around for the next
pass and drop it on seek or release. Then getdents could pass the total in
the context and the flag could go. But that's more FUSE and the series
is big-ish and I think we want that for 7.5.

So maybe we just keep the flag for now and do that on top?
I added a TODO next to the flag:

	/*
	 * TODO: The rest of a READDIR reply that doesn't fit is dropped and
	 * requested again. If we kept it for the next pass getdents could
	 * tell us the total it wants and this could go.
	 */
	.fop_flags	= FOP_DIR_ROUNDTRIP,

-- 
