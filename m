Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927380;
	b=Jpi8lhJ/g6FYL4BX6qbJLVkaROMF0UlEmOJ5ZykTkeK2ZAtYVtevl9djjeABSh2AVE2G
	 xPneCQ0eTFt81VK6uSW6imMYJFO2KuBJtkD6SWLKxHUnAB8X9PgKCW5mYSOm1lH22Mq7V
	 /PBvHmxfGDRJ4GTAnPuJRfgxImCa6+GShhwQCqFIxloPGP4Pf+zJBIqSVXvTBUEOW49xG
	 XTMKO166BEHLreHsxcQXfrTBY2L9X5M6cBbUmCk15Yoc11fClMw3ADzLtyLukkqJ/xP/h
	 2uFIxd9Jax6EDfGNWKD8w/xk9tbZXL/4aM/en6wO4+nvSwD4YlyzsY+VlcHU5adEjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oPMFTCvX67BTyh4o/nsqTWZSh+7tJO3Z+ix7CA7dCWc=;
	b=YVC5GibuZsTEEQrodhG9f0Esgxqj2vCYTzSeLkTpGC/aBudATpYcmr6k9vCUra2uPnCH
	 5t/W4upDiG78JRQXwXIJ9dBhUu8Hc4QYpOuoHZAJAzoAfwHd5jTpDW5NKasWmulvWJWLI
	 AgFBeJ1SnB1GJHu8ZiU0Sv1Zi/oL1Z3CDLJtSR8Y8NEYALIxbNVYqaDadVsmfhoWiN+EG
	 9LzEZxtIMB0xprw+NLKgJiJ/EQmfM0sZh3cCKFUrbXt5up3eqXU3XN4Cu2qZuY0U1vrGk
	 dNoUotW3VO6W95cH3a983UWf4vljrKZQ+p6Wjd4tsu7YLhnojvYlvaFa5UXxMnrPIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZZRMHqu4;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3869E606A68B
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 08:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3869E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZZRMHqu4
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56c8410f28so125971966b.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 00:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797927377; x=1798532177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPMFTCvX67BTyh4o/nsqTWZSh+7tJO3Z+ix7CA7dCWc=;
        b=ZZRMHqu443032HthdPGGHTaaHXOingblvtBv1nbegjXa09ceJa95ZVR677bDBsJTXH
         R7dGqpKzRSBssFlUBrPiDuoiUv6l+uLZFSdKW2YWejr3L0miWfv0ebQTRpkouJ4mFi+B
         XhAPRDZLPKbS/I4GRGwGDNg8lpwgiZ2BNYfME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927377; x=1798532177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oPMFTCvX67BTyh4o/nsqTWZSh+7tJO3Z+ix7CA7dCWc=;
        b=kheAywL1KCwDDTTZt4JyoS4cdq9l2Bkcn6Kho9Kyvb5E0u+DOgqTTg/xoKWX1xEYAm
         Qv5oTVqqrbqATNmCvokfmzxKByRFcHA55vr0kwm9qsBrb671PG2n+MvbcKx3ysmXQSYN
         rFOEoy5WzjGCLp0g6QbbIl+JcvDYcGg2TScF1JzYoTY6hmzzY0zRXGG5j3J4xBt0V+Dr
         6Rhydv+MKVktO0+1sphAfIQdX8NrOuPAaM5ph/WgGa16ll2we4rHidf34SF8QPdlW9X9
         0MF9ZRItUqqnquQE/shFQemQYjWyWKzxQCeZiqwYXMZ32ZR16mSl1WpIdEtGBZvxA2Sc
         9s+w==
X-Gm-Message-State: AB4q+uFHJkPw6tpLQKVMpTlEKv4ebOjqZ0TIlbqwQdneB3yfTw+XQB57
	EL8uYUV4So/udAAbvCq0729fPGrOzg+h1guo1X6rNU260uNfhCJRlvc3Nj4QCudHTltOoZuC2kX
	LOQsU/eE=
X-Gm-Gg: AZFdTZejhjFTxxG3ZCO2qcJns7EPdclpovVWXxUmSq1GZaDt76Tj/aSwysPl3Ov+wor
	TKXOwYYnYLFqAcfAcarV9KbpfilILO4kY5uJtF2n+dfYrgdDqW33hX0ZqHOYxHWq0+RvEoXhtBW
	AKiF2mc+0nutpgoOBgbMeZOAHHMOtVkEcMPEN3DnjOpPe6ygAwbjstlxcSjd4YjEhFTnMb5VeAq
	pX7rLj6ELvEIy9ZWy37MaC5Y4yJ4c2q+kvzWBngw0FFLfHwN+T6jRvqTtdz8dcuhQ1kJ/7J8Hbm
	26w2moh5INGVgSBKJyAVXHc15njRpJMMzAlilPUiJ5NhSBnjSEpOsRmlKBP/hwN3GO4CEqU0IgI
	z0hb96/4Czm0eGqjALlCI+0N5nE8t44Z24AK3eBxud/tXUXp05rLJ8A7YoUIrVIE4MD6Ajsxiia
	RpbgKGV4AlmPuGNZzf+oLQDppoF5yRVQ83xWq0l24Jm5bN/4z9DMjF95WYx0FB8zpxs5jt3xajA
	TWb1dD4uIDHClMNHsbYuYZAhzYj4cI8BRT1cmnGaG/kg8D3S0Ksr9uG16AawivZ2PXKPzSlCmlb
	5s6iNUdSPCVKrHzRFdgGaUM7Bxg4h1TSulYXwqBAaIZ8kx5uRcuQeHWhMmnRvNUwBeJlDY/hNnA
	3MvCPczGH4MC9ZOmhHQzvg/3I
X-Received: by 2002:a17:907:a287:b0:c51:3b7a:f0b6 with SMTP id a640c23a62f3a-c59ea5d5928mr79698866b.3.1797927377481;
        Tue, 22 Dec 2026 00:16:17 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm227156466b.62.2026.12.22.00.16.16
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:17 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1482682a12.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 00:16:16 -0800 (PST)
X-Received: by 2002:a05:6402:2815:b0:6c5:d2a1:8a86 with SMTP id
 4fb4d7f45d1cf-6d2fed37bb1mr756787a12.4.1797927376523; Tue, 22 Dec 2026
 00:16:16 -0800 (PST)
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
 <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com> <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
In-Reply-To: <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 00:15:59 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
X-Gm-Features: Aa3M54qIgk4bqObQZmMy7qsOCsu4a6RgSrwMBwiO1If7Lo0h3JZUaWjtxnHyyZY
Message-ID: <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 21:35, Christian Brauner <brauner@kernel.org> wrote:
>
> >
> > And it really does no such thing. People still update the count
> > normally, it's just that they will then pause and wait for the lock to
> > be released.
>
> Agreed. The whole point of my idea is that the number isn't frozen at
> all so this is cheap af

Exactly. I like the shape of the code, but I really really think the
naming and the documentation is not even misleading - it's actively
lying.

The docs there literally talk about "freezing the count".

That's what lockref does. It literally freezes the count. It's what
makes it so expensive.

These patches explicitly do *not* freeze the count. Not at all.  The
count stays entirely unfrozen and can - and will - change with normal
atomic operations.

Which is the whole point and the reason it can be clearly cheaper.

But that means that the naming and the documentation has to be really
really clear.

The count is *not* frozen. It's *not* locked in any way.

So calling it "d_count_freeze()" is LYING. It's not "slightly
misleading". It's actively wrong and complete garbage, and makes a
statement about what it does that is simply fundamentally not true.

And that really happened all over: the naming of the bit, the naming
of the helper functions, and the documentation itself.

All of it was talking about the count being frozen.

When the documentation explicitly says (and I quote) "A count can be
frozen", I react very strongly to it. That's not a "small mistake".
That's just plain BS when it clearly isn't what the code does.

And no, it isn't any better to call it "D_COUNT_HOLD". It's still the
same fundamental mistake. The _count_ is never frozen. It's never held
at all.

It's only the actual dentry itself that is protected. A "dput()" will
still decrement the count. There's no freezing, there's no holding,
there's nothing AT ALL affecting the count itself. The count was
decremented. Full stop. Don't make it sound like it wasn't.

IOW, the bit doesn't affect the count itself in any way.

It affects how the dentry is then *treated* when the count is
decremented. And I think that needs to be made very clear.

I also *think* that the only situation that actually matters is not
just "the count is decremented", but literally just 'the count is
decremented to zero".

Now, I didn't think it entirely though, but I think that's the real
basic notion.

And if that's the case, I think that should be documented too, and
that should be the rule that is enforced at dput() time. IOW, I have
this feelign that fast_dput() should be doing

        count = atomic_long_dec_return_release(&dentry->__d_count);

and basically then not go into slow mode just because the 'dentry
hold' bit is set, but only go into slow mode if the dentry hold bit is
set *and* the low bits went down to 0.

So the next test should probably be "are the lot bits still nonzero?
Then the decrement did nothing special and we never take the lock and
we just return and it was all still the fast path"

IOW, a 'dput()' that decrements from 0x800...2 to 0x800..1 is still a fast dput.

But a 'dput()' that decrements from 0x800..1 to 0x800..0 is the point
where the code goes "Oh, I decremented to a zero refcount, but the
HOLD bit was set, so *now* I need to take the dentry lock and look
again - it might become dead, or it might have become live again with
a different count or something".

So I do actually like the concept. I think it works. But I think it
needs to be properly documented both in naming and in actual
documentation, and the HOLD bit - or whatever it is called - needs to
make it clear *what* it holds and exactly *when* it holds things.

Because it's clearly not holding the count. And it's not even
affecting most normal operations. Regular get/put operations that
don't hit any corner case shouldn't even care.

No?

So I think this does look very promising, and I think your performance
numbers are very interesting and probably real, but this just needs to
be done right and not in a way that I feel is actively misleading to
the point of being basically a lie.

            Linus
