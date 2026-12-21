Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896684;
	b=DWhlLr74cgipjFzRgGk4pKQ/tgGGOQQDe0I+VPgi4s+3vGNWnTr6pRM4cwnjlVWsh9AO
	 uMN8w5+mQuRvyAw0pijmwx6UWi7FlSNVqNtzd++IIOjQLCmUJJQJRVUWQCwDnIoenUGhV
	 QX+Dmk5f7sziSArpWQuIGwvWc1CbCH178U7olokZB0VJzTcy88OU1AsDBMcB6bipp3eeN
	 Ka/vpKNcgI/RclAjZqAkNF2f5tdqzo0QxrMHBMQ2p8oK4FJuyttj2MCu3kx1PoQsBf2n7
	 5PWTDACENVJ0YeqzfbtE5JGjj/RtQGTTyQ6x4iq1i1/5v3+jxdtgeo05+dDWItGNKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gjubS1tQJ8Db1+D35jFs8TehEj6yTz8Imy2UDl28oNE=;
	b=drjk0+2W6wVUEDJyOVXpX3vIqopxYuzNwROI1aurjKEXzXzrVUKBDOGePc3rgUiZmhX2
	 0ywhR0ojQ6sfNwwLqFq3Vi4BPkwFbe7DfyXHOrblfkGATEs0AmsCNk25XlQRgIJkHcN+h
	 XTNk8mfGggwuYVnqH0FdSsrLR8h/RSGu3xLXjGamp38vNqZi31gVGx/d45GtO1JDTGyy7
	 s/9BJ72QKEu07yKKV6yMr4qcGhAbCUqtMyWu2BSyJLdl4u8a6A0Zn0TRjJqVcz0GXNGaG
	 82Hhz/VqbyK3P1dz9O00mC4nhJEAQbK1TpbCTrhIfmyfnYA/bMC5CvegQTqTq32u3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EpKJ6B6a;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03FE606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 23:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EpKJ6B6a
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso206840a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797896682; x=1798501482; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjubS1tQJ8Db1+D35jFs8TehEj6yTz8Imy2UDl28oNE=;
        b=EpKJ6B6aQo2DltDxQXInRVdQOM6jBwLUxO0DFkfI24XapUHbjYlm3H6O2HGsTXN0s9
         d0BBFGBJWIL1YO5XuW7xszjmXLnlug0a4QSLYiGyiuoQQOZwLtndNyHmPIeNXYN0SAX2
         safn7Aj89e1ybKRMvurF/dpwD5SNs2I5Vwly4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896682; x=1798501482;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gjubS1tQJ8Db1+D35jFs8TehEj6yTz8Imy2UDl28oNE=;
        b=2KR3CDEXo5Ij8wVr5b7IlHxs4qb4v9K93ETf01SaV8Bay1mXWUUY4ccvYVH4Hm6ipc
         Y458OIbFpOJUa4psPV5nG1xHUVurHagX0sUcZz3F+/y9AQyJpLxQrY2t+OZeKPz+DxZr
         T4dTQxyTQBTRYdOCYToTO/X325bryHWFu4jBrFjo7f3qVJu1UoKSf1v3HV+ENvxY837o
         Vh+zyEETDsSmrnpnBYdK20oLb8QwP3cdIOANQxORrjozPrLCZC5tEXkoguIhhVVSacx5
         tj7QZJVp36mmjARYU4J0qQy5m0QuZqNajIuF8wnGeo859qufF2LLL9OKpFrxWmjP8l9H
         go8A==
X-Gm-Message-State: AB4q+uH2fmREl4Cp8TGWBtoOV5FWdD2NtIVyNbRaP1wvu0gVSN4tbn3r
	74mzTG8mm23Vjh+W4edaRnBKGNmVAdpfqV/aH4MNAjoziknNqp3zeJvc2t0VgHwYbqX7zGCZWIL
	4BTAKqcA=
X-Gm-Gg: AZFdTZd/PZnHjP31Cqh2yPE6WRi6DR5+wIqB+j6pCr0+AglpYoQxnFapg0rzr4oTSEQ
	n/n0oAYHD67IJ9LgUssC7p1Kw6oI40PKDepnrWoalHXHTlvyP4Spo3P/UaqZd5Ryj9R/hti1Ybu
	MS12ALEER9DLUMfJPCj5kRJWeoYAR5rs6t7soR5mPju1+oPnibyIu57mcL0G5VyQAJQ/+Hck09a
	VKkYUm27QjtapYXMGTO/WKSZtB/Qs/2oVDs72btbf4t3OCGaAwgRf8OnckCaxZujtxsUFSmPDiL
	B74stIz70vtf94P56TO/O6ldAtY7ELhT2pkljIyVDLcc2275QlTvh+iLFrPSB1J9oQajwcyr6eh
	Wqno+syWbC6ku4ZgriAZNp5nsnmgF47iY7+OoMPHXSLO7FgDXZuTp61HfmkjwllIxYreLtmkskb
	bHyI8XxwKB2q1XCtfWgVQ1+xdvMsoUTMMCIB1jNMQV+LwiHbdDvIW9CJ4YTRHz7riHlMWmOb5+3
	Lwobbyv4uVtl2ucedrvSSgB0z1iVVAhCXhIfU8Xu4SM3HLbusw2XR1gxftl+gT74LoptA1w6NSa
	xd5SDeKD6McnNutXlZOt4fxA3kZIH+fGGYdo+ri6K+Rwlo44Zx+WtrE+LcG9s28iKTKH45Lbccu
	loxbbP590GyNzLIgXtLlNk+1l
X-Received: by 2002:a05:6402:1955:b0:6d0:7a88:6a84 with SMTP id 4fb4d7f45d1cf-6d2ff9c76d2mr97082a12.18.1797896681910;
        Mon, 21 Dec 2026 15:44:41 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a5f1sm1335280a12.1.2026.12.21.15.44.41
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:44:41 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so212740a12.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:44:41 -0800 (PST)
X-Received: by 2002:a05:6402:c4d5:20b0:6c8:4b8f:8dbd with SMTP id
 4fb4d7f45d1cf-6d2fce4bc10mr75120a12.5.1797896680959; Mon, 21 Dec 2026
 15:44:40 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 21 Dec 2026 15:44:24 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
X-Gm-Features: Aa3M54pBfuQocwWL-9fCUWLW5Lzu4pldUTXEvT5i3psjRlFUIXK7q7Dys-LojjI
Message-ID: <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 14:28, Christian Brauner <brauner@kernel.org> wrote:
>
> [PATCH 28/30] dcache: switch to an atomic reference count

Hmm. I like it. But I feel the whole frozen count needs some more clarification.

From your initial description, it sounded like it would freeze the
count. In fact, it says exactly that in the description: "A count can
be frozen".

And it really does no such thing. People still update the count
normally, it's just that they will then pause and wait for the lock to
be released.

The test-case looks actively bogus, in that it does

+       spin_lock(&dentry->d_lock);
+       frozen = d_count_freeze(dentry);
+       raw = atomic_long_read(&dentry->__d_count);
+       held = d_count(dentry);
...
+       KUNIT_EXPECT_EQ(test, held, 3);

but that looks like garbage to me. Explain it.

Because the WHOLE POINT is that you can do plain atomics and check the
old value. So things that hold a ref can do "dput()" on the dentry,
and it will just do an atomic decrement without any locks, and
d_count() can see the count change. So only "frozen" is a valid count
that isn't actually frozen in memory.

(In fact, I think the code only waits on frozen if the count goes down
to zero. So it's not freezing anything at all for a regular "dget()",
is it? The count can always go up, and "frozen" means nothing at all
for that case)

So right now this looks like garbage. And honestly, the whole "let's
write tests for it" looks like AI slop. LLM's *love* writing tests.
But *testing* isn't how you actually guarantee anything, it's only how
you lull yourself into a false sense of security.

Put another way: that test looks fundamentally broken to me. And the
fact that it looks broken to me makes me think the whole seris is
broken. I like the *concept*, and I think it's valid, but I think
there is something *seriously* wrong with whatever wrote that test.

Or maybe there's something seriously wrong with my understanding.
That's certainly possible too.

I only looked at the patches, I didn't look at the result. And I
certainly didn't try to run anything.

              Linus
