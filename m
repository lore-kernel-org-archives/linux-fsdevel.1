Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987913;
	b=mNQOourpkGueOCynxjy4Sc/YLq8PygGZ5Ii7vSbUPlN/EiPMLwAZdZSDzoaO7k5MHULI
	 ZPGU+PDJ9eFT0rOAHLDrJx9o6cSU7PfCSiUEsCO/IdoBRdmEOAXuUm/U6AqnJ5VhxU+vI
	 UhJvrSh+XmHjBmJE2akjfCQsi57F/QsMuvNXIW7uBG20Dqyh8/tobpB7DIfeUug6QUxVk
	 flE8lV59f1RXqlik6f60/QUsYGnjrJ3S1TKoVUxfQcAWKM9NqR8Kxwg8dKmyWNzM20o1v
	 q1ym9Wm8dCMjPbbNcRm9gNHHnFPp7BfN/18zwQHGGaD0HqNfIZUTji91v1EY8QpilkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=a/kI+qyWGVEvIajaSLX6WnbRwz9xSSjwMJ5vQTL9QfQ=;
	b=IqoMNcnS5aN9Otq4b/cAkQBNIQud2PF1hcRjvo7+gEmceGESz7FzLkqTsrYMxz4/gz37
	 DQfpRWUHzO3E56H/mrvR7uzBtT8SwHXwBDFYQvSaZBXE/Mhfhv2a5gizY/4NqEJiynGmt
	 pH1nVhKaa9tq6TJnDdkNsIbzVKsWidiUJkfthbLpA7FHbioasyXGrAD6wW9WK/agjxgPk
	 zgvZlfKioXs3Sl+m0WuM31r/KvvnlosIqnyhDaM7hW3qeRdi2iooszYAkFBZEAXbr2R5R
	 1rwLWE86MuVB77+4U94gkIMPSped2/M/myW20VJ/b3lFsi4if8YdgRblYKJexM4nJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bTmAgL2z;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EEB606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bTmAgL2z
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so6791795e9.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 03:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796987911; x=1797592711; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a/kI+qyWGVEvIajaSLX6WnbRwz9xSSjwMJ5vQTL9QfQ=;
        b=bTmAgL2znIl9xHpzZ4v0OUoqw1Cykjljs3Ku1C3Cp0fI8u+sL4SyqII+HIiU8SWrFj
         1vF3bZMgWGwuUv+2tMlFxQmzwtYbp8KKJQ6yDRTVXs9wM6Kfi3fmaYaqf/81DlRlAvmH
         Edj/g/8/y05BI+zZvQgwbsUF9CMyO0A0lvP9kWQIS90P++eyIkjLemf0r9tChldPZEwn
         OhMXQ21gl33KD9EvU/5qRuDSaXZRK2s78/truZGzYLzJu+u9WJQGHNAt7k9LYQeZZbs0
         tSGCMkoqrm8alxkidLog1zFAUf3IoCggz+9EVJEc+JOIpjm57XCAdpO4kSf/WNanB981
         BMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987911; x=1797592711;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/kI+qyWGVEvIajaSLX6WnbRwz9xSSjwMJ5vQTL9QfQ=;
        b=jtxkgDne1XMzS4pt32o2YQJp44uU4OLrE3LWSXWgxyVdvATW1ck2QAGblDeO2eJe6b
         0ijAMeR9qe+VUfWmEC1tu8ZyUIQ6vjUEZUdd8s5WBkXOqEa+l688lmGOOOwwTI2CFCrW
         U0ok9JHazyS6olrAKnpbDhYfrJJ2Ha17EjhydaMS9rdAhv2qkmZEdenpOHpEtm3zsbFk
         QTzT8O/Gb+Q8YOxsIhBKlYtfSRbwjy8gr1p0FNQ+/lyzcH1BsnMloaV+CEkz2x/koOU9
         8Xz623t/XkJq5v0+8JHLGH1bhZx9ZRmOl2pf69u037ja77bXCCxq836jvpD3VNH3XlB0
         Vppw==
X-Gm-Message-State: APuU4Z9Ecc5DZWP7sJyRDW/m3SPnNjMGlVa4BEx/DdYIlh5oxNYju/3K
	O3DNxa5BqQtM+W9UlxjJMli1yfVL1sC/l3ONtnwL5vqVnz5JeQHsEPUq4GwijHWzrIIf
X-Gm-Gg: AZFdTZflMOc02REh/+SJyhY0ju6Jta4tMmWltwAliEGKlVxbosihiZLNPlVOV7auP7s
	g1kCTsNKatJeiRTRgSrk3T6i8owlx1CBdTz0x7Ynoa/BXBSalF6hT10U3YEVqhxB+SlOj5tJTBc
	lp5McRPDzu92wnxHOWvieaA8peevn36qPD0D0TGdyOrC79aelR+Dw4pqd++v/bx98+4nuyX7+/f
	Q7wpU2UmFDovdl1gqrHkVebLKokwTBB+ViGAwTMHDc/ucTL/5FGchifyAdG6/6vVpubmDglo4+h
	hMQDgt7TeZsNo1vKMg7jOhAeJ2IU4q1Xx4A2kYH4UeTaE40LOaCM4fzIK5agS2z8GjHxsKsOTMi
	B3rr7fC9qqdkC2kFnKQSE53ATOCh49+vZ0u0u7cJZ4TmJgV2PhoEAdsGvM1VYdETxdqxbBCIUUs
	g23PUaKqYkGWflEZZA9WUtr9HYFow04cnY+9mhpFe8gD4690ktoTAkb9jDAqc0Ftxqiist2f+yd
	rBwFY+fHuVIKMe4olrZP5UC7KWaFKS8CiQCfurkBsLMr6NZYWalOygeCnPEuqqh1T0ilHqoVZgV
	TUErGlTvw0jlo6dPEt/sXQBpWEbX0DEx6KivR/W2fO38m1DAx9POC/PMT6t5adQ=
X-Received: by 2002:a05:600c:1e22:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bc27a054abmr40826465e9.15.1796987911458;
        Fri, 11 Dec 2026 03:18:31 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm1676607f8f.42.2026.12.11.03.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:18:31 -0800 (PST)
Message-ID: <8d739d184ff434c0407a3a9978dd00aad655a94d.camel@amutable.com>
Subject: Re: [PATCH] kernfs: fix a race on the count of mmapped files
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>
Date: Fri, 11 Dec 2026 12:18:29 +0100
In-Reply-To: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
References: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 21:23 -0800, Andrew Morton wrote:
> kernfs can leave a file mapped after the file has been removed.=C2=A0 A
> process which has mmapped a sysfs binary attribute keeps access to
> the
> memory behind it after the driver has removed the attribute, where it
> should get SIGBUS.=C2=A0 The same race can also fire the WARN_ON_ONCE() a=
t
> the end of kernfs_drain_open_files().
>=20
> It is unlikely to be hit: two processes have to mmap or close the
> same
> file at the same moment, and the window is a few instructions wide.=C2=A0
> I
> know of no report from the field.=C2=A0 KCSAN reports the race.=C2=A0 Wit=
h a
> delay
> added in the window, the mapping stayed readable after removal in 20
> attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
> With this patch the same tests get SIGBUS and no warning.
>=20
> The cause: kernfs_open_node->nr_mmapped counts the mmapped open files
> of
> a node, and kernfs_should_drain_open_files() uses it to decide
> whether a
> node which is being removed has anything to unmap.=C2=A0 kernfs_fop_mmap(=
)
> increments it holding only that file's of->mutex, while close and
> drain
> decrement it under the hashed open file mutex.=C2=A0 These are plain
> increments and decrements under different locks, so an update can be
> lost.=C2=A0 A lost increment leaves the count at zero with a file still
> mapped, and removal skips the unmap.=C2=A0 A lost decrement leaves it
> above
> zero forever, and the drain finds nothing to do and warns.
>=20
> Make the count atomic.=C2=A0 Taking the open file mutex in
> kernfs_fop_mmap()
> would also do, but that nests it inside of->mutex and mmap_lock,
> which
> nothing does today.

Dear Andrew,

>=20
> Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more
> aggressively")Cc: Christian Brauner <brauner@kernel.org>

nit: CC got corrupted a bit here ^^^ ;-)

Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>=20
> =C2=A0fs/kernfs/file.c |=C2=A0=C2=A0 13 +++++++------
> =C2=A01 file changed, 7 insertions(+), 6 deletions(-)
>=20
> --- a/fs/kernfs/file.c~kernfs-fix-a-race-on-the-count-of-mmapped-
> files
> +++ a/fs/kernfs/file.c
> @@ -23,7 +23,8 @@ struct kernfs_open_node {
> =C2=A0	atomic_t		event;
> =C2=A0	wait_queue_head_t	poll;
> =C2=A0	struct list_head	files; /* goes through
> kernfs_open_file.list */
> -	unsigned int		nr_mmapped;
> +	/* incremented by mmap, which does not hold the open file
> mutex */
> +	atomic_t		nr_mmapped;
> =C2=A0	unsigned int		nr_to_release;
> =C2=A0};
> =C2=A0
> @@ -502,7 +503,7 @@ static int kernfs_fop_mmap(struct file *
> =C2=A0	rc =3D 0;
> =C2=A0	if (!of->mmapped) {
> =C2=A0		of->mmapped =3D true;
> -		of_on(of)->nr_mmapped++;
> +		atomic_inc(&of_on(of)->nr_mmapped);
> =C2=A0		of->vm_ops =3D vma->vm_ops;
> =C2=A0	}
> =C2=A0	vma->vm_ops =3D &kernfs_vm_ops;
> @@ -608,7 +609,7 @@ static void kernfs_unlink_open_file(stru
> =C2=A0				on->nr_to_release--;
> =C2=A0		}
> =C2=A0		if (of->mmapped)
> -			on->nr_mmapped--;
> +			atomic_dec(&on->nr_mmapped);
> =C2=A0		list_del(&of->list);
> =C2=A0	}
> =C2=A0
> @@ -815,7 +816,7 @@ bool kernfs_should_drain_open_files(stru
> =C2=A0
> =C2=A0	rcu_read_lock();
> =C2=A0	on =3D rcu_dereference(kn->attr.open);
> -	ret =3D on && (on->nr_mmapped || on->nr_to_release);
> +	ret =3D on && (atomic_read(&on->nr_mmapped) || on-
> >nr_to_release);
> =C2=A0	rcu_read_unlock();
> =C2=A0
> =C2=A0	return ret;
> @@ -840,14 +841,14 @@ void kernfs_drain_open_files(struct kern
> =C2=A0		if (of->mmapped) {
> =C2=A0			unmap_mapping_range(inode->i_mapping, 0, 0,
> 1);
> =C2=A0			of->mmapped =3D false;
> -			on->nr_mmapped--;
> +			atomic_dec(&on->nr_mmapped);
> =C2=A0		}
> =C2=A0
> =C2=A0		if (kn->flags & KERNFS_HAS_RELEASE)
> =C2=A0			kernfs_release_file(kn, of);
> =C2=A0	}
> =C2=A0
> -	WARN_ON_ONCE(on->nr_mmapped || on->nr_to_release);
> +	WARN_ON_ONCE(atomic_read(&on->nr_mmapped) || on-
> >nr_to_release);
> =C2=A0	mutex_unlock(mutex);
> =C2=A0}
> =C2=A0
> _
