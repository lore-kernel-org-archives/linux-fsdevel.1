Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832152;
	b=D+sHG5tilTwsiS3Ff+63hDjJI2ae+wkgiTY/EGlDUQEQ2xJjxzt2Hbitxyc2Gnu8te6m
	 HYC3tvAlKsKcRKIv6v9tZHWy8VuPLlYUojOfJ6xMjFYVJqTMwLmZDesqjAlgPUsWYrLH+
	 TyJABwsXYP4BCNnWyw5Tkh17HIHHq0UP8I/GJPg3KKpK11K4+zRbCsbGTwCLTPfPnDTNh
	 7niiPkfKCzYqpkITb2Ysk9mKROFsVoIYKZgE38CAnzcfFxTOSaMqIi1FatKEyjC4aS9Fn
	 nD4tHVyoG5aPRvL1Jga9i6jXaNw97l7YaI4FKzpOBSTi2tOtqRRA4XfyAzxKt/a6TMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832152;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jOOjWrj+WStknuyusjtq+MjfusyTC3yMEKWRORmqBzg=;
	b=qEZ9tpg7A+Tm+aUPSIEY+WjSwl6CUgoGTwig28zywNYdqI6m9I04UP5WT163OWU8y46/
	 kjSvri7MKSXDey/SwJGSMwIpnK780oNjWPD4sJKO/8sO0wqms1eM5Wivuw6NdaPHxTqo8
	 /TqJB377NLsgCyMEDjxxbLfMKV1cq8PVe84H1nYe5MSlJbo9wftKCzdSBJvGej0n0pffx
	 LecMAruXxa0Q3ZbyBTvtuMK0s3VutUOTRAFW0PWQZfG9jIrvjSTnLG4pXAyA+ufrVwtTf
	 eFxoHQ7SqtHGFWP7P4J8sUN/Ndyn096C8Y4sZBKx6JXvvdnRGprfgk+2CdVxo7MDPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0uZZY3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD4D606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0uZZY3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6AD1F00A06;
	Wed,  9 Dec 2026 16:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832151;
	bh=jOOjWrj+WStknuyusjtq+MjfusyTC3yMEKWRORmqBzg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U0uZZY3xiZH0iFZcjwYLfrN6tJBfME43dFN873VizqDfHsM/IolswcStGmZDo/vSz
	 C1Ix9FoMbrHPIHCkocMMhZZH7/pBlWfXlQyHAcNKrUB2JUK+2dAjkUL9qxIdduHyrZ
	 JGaVMf3lmFeqVLdxukaIx0zTNZ/CSczO4q7GrsN9Omx62IcflyiClpU8cTFxiHOYqv
	 0w8cqjCAI8owNarqSEGZ2Le6F49rSWFvFAlc8G3r+ZMMmHydYCRz11SNu6mJInhfzE
	 ikB6KfJiDL0Bhty4dRa8HUh9YoIaqh/+tmzOjFUabbVr+XaNNtEUcdBW/whWu7w0L6
	 UBuH3WrBk/IhA==
Date: Wed, 9 Dec 2026 17:02:28 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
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
In-Reply-To: <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>

On Wed, Dec 09, 2026 at 07:35:18AM -0800, Linus Torvalds wrote:
> On Wed, 9 Dec 2026 at 07:11, Christian Brauner <brauner@kernel.org> wrote:
> >
> > +/*
> > + * Names are short and there is one per entry. Checking and copying them
> > + * inline is cheaper than the calls to memchr() and memcpy() would be.
> > + */
> > +static __always_inline bool name_has_slash(const char *name, unsigned int len)
> > +{
> > +       const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
> > +       unsigned long bits;
> > +
> > +       while (len >= sizeof(unsigned long)) {
> > +               unsigned long word = get_unaligned((const unsigned long *)name);
> 
> This is disgusting. Not because of the idea, but because it looks like
> an LLM that did a mindless conversion of the old code,
> unsafe_copy_dirent_name() in particular.
> 
> If you actually do this whole word-at-a-time thing, then just do it
> *in* the copy.
> 
> Now you have this code that walks the name twice, one word at a time,
> first to check the data, then to copy it to the kernel buffer.
> 
> That made sense when the name verification was just a lazy memchr(),
> and the copy was special.
> 
> Now it makes no sense at all and is just ugly.
> 
> IOW - don't go half in. Either do a standard memchr+memcpy. Or you do
> a tuned and optimized thing. Don't do a halfway thing that does two
> separate special optimized things rather than just *one* single fully
> optimized thing.

I really really cannot stress enough that I did this quickly to be able
to performance test the concept, not to send something that's mergeable.

I also wrote:

> I'm appending the whole thing here so you can just take what you want
> from this.

because I thought you wanted to do this yourself. Is that the case or do
you want me to go off based on your feedback? Both are fine with me ofc.
