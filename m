Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917739;
	b=EqGaJilrq9kDUwdKwlKHYgmpjsJAySIB3p4dP5GeoBc1mo1qHwvzMRoitOg7C1+vDcSQ
	 z69LaOwIQzzWcdOQeTPcR+lVXPphZRoC8i8O7qL2gBm6U7JNrriMrxxeF4bNQMUaY62xl
	 T20cjTntmcvke+Nn5/COL5Q/AdNv44AU3tZdIvNTLfBMYvVkrtwWF0+FCnpAMpfPKWavo
	 5iJy6BxRxCw4LpoxPqZNPxCqGrZIkdllpf9ymymzx7k9SLJp2Ze/nw7eyEgX+xTzFTF+1
	 JOs8tel2Pqrc7+7mkHSlzHQbLtOCrP6lh1fDkeuIQrRFtgm30p+E7lJPCjkOn4mL6pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=xTQZToPzVTLsCg8jr5CWotWaSglj6a2aD/9emJgo9WA=;
	b=wLHfpXEMY4Dvb7EL40GnOvCW2OmLGFH0k7VhZciCTpxh3nfuiEJKh3lav9Qn6J86iJgV
	 fVh1uRk0M09dIC5dVKCavEp+c34M7iLW6hnYAXbf0jQ5zWbKh98wJHk3hNRhBul9nwXla
	 9JJI6dK14aJoYg7uL4Wand/QtnXbne9itu7ABcV8G6udZ19hUPtTvOk3Yq4eBa49r6HYa
	 rskvqU6qTPByVJ9a3UzyjVXEed3x5yBTKXqWerG7wEa4H8H+V7Ypy5KGX8zoMfOc6P6Pc
	 mZ9eOfgQbwaOf1aY3GNSLYKBbVaKohUeLc+njDD72GXd6xbOBIsJMScD/oE+GJpQsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gag8Dzuo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CBD606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 05:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gag8Dzuo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D151F000DB;
	Tue, 22 Dec 2026 05:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917738;
	bh=xTQZToPzVTLsCg8jr5CWotWaSglj6a2aD/9emJgo9WA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gag8DzuolK2iqqMMrOlgRyRmU7sOYuzzag4tXeRW4jyhF3v76cOCFj7EuAlPXfx0A
	 lQGt3Y7P3ragUaJp2ZTYbM0aHLLNs9XtMVZs7OCicZgnW4a3d9DarkRsaobQnSkb/I
	 lMw1r3q6ZfPR7eCK+BNhiwcxD+kAxjHDkf79xj+NB/9Fl1ZRCn4fWP3lh7vNO8YLrm
	 Mqor8ZAV5E5OcEuLrdxcQabn21L+PKgjyqWlaSVxtXtxuwSv1anjhmy/LT6owcyo2/
	 bL/yUALwgaV4yQ970QcYSTPQmeyD5nuUSulYzpHMZp1dVaBtv8lL8tlIEpFpN7sV8n
	 M7WcZRL6+lHog==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Neil Brown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
Date: Tue, 22 Dec 2026 06:35:29 +0100
Message-ID: <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org> <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4442; i=brauner@kernel.org; h=from:subject:message-id; bh=2EKlcNfh52M7Mo0iajCCih/V105p2uSqgo40oqlalu4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKgwiH5c7Ni0pqWSVQ9rMKoR/PwZGKm903zMW0 kPBVvUvFGCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayoMIgAKCRCOsFbVPuyx LSTyEACjNrCXp9Y/H9fKMO1R7dFbQvNNytSL3nWH+sPOXnP+QZcg2a0ZvJuj3zPabLfFkMCpT3+ 6znD7RANC5FpMYV7OS9gx0jryBQwKXtSFcuKFGwCOZdN++8TaLndTxLeBjXSdmh/+IFfmLl5Sv5 dqk+Ci/0yC9HqvKIvmnyESqaLBptaBUuGmNHFC1WLMNODK4KIvuP8HmCBO5PHbm+BSnG8ttNByi UZcPPm8kDvZ36y5J7Ngw0ron+vJq9TZlVjHdnvibThaOUAMQgLZacMi3fSjUs5CAG9c7Yi24NLT JGduIPv3L4P+f+Rk/9syJjElUM94GhSjRgYK6BAJZyf4G9rxKtx7rUuYnN925GvN56hlyMGnPBb G1LIWX2Jry36/pon1zaVCBzdM9kvh7LOVT/Jt4wz0e93R1wMlfgABlIU5Dix4Cwi0xAkrZFKNU2 MOjy/VzMO266j/cu7DLRHksczm7xulTJKyLb3vH11WKSb/WcpYkuihSLnWNl6ORCsaHQXsXxB2p kHEAuqzuPl8MAG4sx//DBVT3jsB6+m13jS2bJtXEP9O2wA/MBeWJUJS0Cid/rEpavLTHfpBr4ox dCbiGbCESuxTDmGwOqZYnIuHEPBSMHHb+cI768hzMW1mKve3NaMXsapBqkLmDQkEkQg49uO6vHe /sOrLh6leg
 s3lAA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 03:44:24PM -0800, Linus Torvalds wrote:
> On Mon, 21 Dec 2026 at 14:28, Christian Brauner <brauner@kernel.org> wrote:
> >
> > [PATCH 28/30] dcache: switch to an atomic reference count
>
> Hmm. I like it. But I feel the whole frozen count needs some more clarification.
>
> From your initial description, it sounded like it would freeze the
> count. In fact, it says exactly that in the description: "A count can
> be frozen".
>
> And it really does no such thing. People still update the count
> normally, it's just that they will then pause and wait for the lock to
> be released.

Agreed. The whole point of my idea is that the number isn't frozen at
all so this is cheap af. It's lockref behavior on demand. With lockref
everyone who changed the count while ->d_lock was held had to take
->d_lock. Now nobody does unless a caller sets the bit with ->d_lock
held. Then:

* dget_not_dead() increments, sees a negative count and takes ->d_lock
  in its slowpath.

  That menas everyone who doesn't hold a reference yet and doesn't hold
  ->d_lock, e.g., rcu walk when it leaves rcu mode, dget_parent(),
  d_find_any_alias().

* dput() decrements, sees a negative count and takes ->d_lock before it
  looks at the dentry again.

* dget() doesn't care. But you can only dget() if you already hold a
  reference.

(Actually freezing the number would need a get that can refuse to add.
So a cmpxchg loop and then we're back at lockref, so no.)

> The test-case looks actively bogus, in that it does
>
> +       spin_lock(&dentry->d_lock);
> +       frozen = d_count_freeze(dentry);
> +       raw = atomic_long_read(&dentry->__d_count);
> +       held = d_count(dentry);
> ...
> +       KUNIT_EXPECT_EQ(test, held, 3);
>
> but that looks like garbage to me. Explain it.

That dentry is private to the test and the two threads haven't been
woken up at that point. So that's always 3. All it checks is that
d_count() doesn't show the "frozen" bit.

The rest of that test is what you describe. A dget() makes it 4 with
the bit set and then a dget_not_dead() and a dput() both change the
count and wait for ->d_lock.

> Because the WHOLE POINT is that you can do plain atomics and check the
> old value. So things that hold a ref can do "dput()" on the dentry,
> and it will just do an atomic decrement without any locks, and
> d_count() can see the count change. So only "frozen" is a valid count
> that isn't actually frozen in memory.

Yes, sorry I thought that "frozen" was a good enough term here. The
callers only care about 2 cases:

(1) It's zero

    Then nobody holds a reference and nobody gets one until the bit is
    cleared or the dentry is marked dead. That's lock_for_kill().

(2) It's exactly what the caller holds itself.

    Then nobody else holds a reference and nobody else gets one until
    the bit is cleared.

    That's d_delete() turning the dentry negative.

Anything else means busy and busy doesn't need to be exact.

So while the bit is set d_count() still changes. A dput() makes it
lower. A dget() makes it higher and so does a dget_not_dead() that
waits. That last one isn't a reference yet. It becomes one when the bit
is cleared and it's gone if the dentry is marked dead.

> (In fact, I think the code only waits on frozen if the count goes down
> to zero. So it's not freezing anything at all for a regular "dget()",
> is it? The count can always go up, and "frozen" means nothing at all
> for that case)

dput() takes ->d_lock whenever it sees the bit, not just when it drops
the last reference. It would only have to for the last one.

And yes, a regular dget() doesn't wait. It doesn't need to. In (1) and
(2) there's nobody left who could call it.

> Or maybe there's something seriously wrong with my understanding.
> That's certainly possible too.

I think the concept is overall simple and you got it completely right
but my naming threw you off.

And then it hit me, we have similar behavior in the mount code already:

- mnt_get_write_access() bumps the writer count first and then waits
  while WRITE_HOLD is set.
- mnt_hold_writers() sets WRITE_HOLD and then looks at the count.

So I think the following is a lot clearer:

D_COUNT_HOLD                      
d_count_hold() / d_count_unhold() 
d_lock_hold() / d_unlock_hold()

But I'm happy to hear other ideas.
