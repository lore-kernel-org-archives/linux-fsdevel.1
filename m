Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797298317;
	b=QpEtFszSZhT4l+5D9HhEwh/lmbeq7KagIIB2ItPL+K+bC/xra5k3ZMC683UrbvSgM0bt
	 JCV4R/GraAHUJgQq5ZqA9yOciSAhKaOC8i6lByaxN/2g7eHoopQN33jGh58hiKDTvTz/q
	 dQoQ20rVkMDRrSg4b/RMayMCrQQCnYAjGvQwd37umaDufOHsO4WDHX2t9o09GaWiTJKeo
	 9I0ufdRaThd+BbLkv41dHISB2YP2MsWjtfHrkqAqwebhF08YFjPRTGlFCRsBJl5ypo8jz
	 FoTibYuKKwnwEaCHwEDT0t4BdRRFrGjSlgRS1MhFAJD7FVG7K4LhJQTXKXo09xiiRmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
	b=yWS5h+XZBaGMHfZ/CW6qk6RAhxkz2B16Qn5Qnw5AqhjnvxVk45XHnEU4qNyKpbXQ7XEn
	 Ul7BXnZZ092+kXSVAh5Kh+ok1QqMEHtJX13zl7MAc1B9ranFyZFpO4ouE7weN+CTyxlxG
	 4RAr5dDniBkGq1/kwKnqA+JyGy5e3Op+LHTZEx8+32cf5Xxs/QuYrstJoGUvMqsDHwgjI
	 dwNjHxT8X6PwzoLpiU/UImzxTG9Lbw5rxUnvZZKIonNIN3VeLuByEoe08B3O8cG4qpqIq
	 pn+RZH2mUDk/EWz7dObuPn+DMg/O5QkCTRIJ0l911DmuRjIHEXS7/cptMtpOs+hJ4JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio;
	arc=fail smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A450606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 01:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A450606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso300791fa.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298315; cv=none;
        d=google.com; s=arc-20260327;
        b=ZDt6zZXi3JFn7R0F8odjeRh9cd/HpjiKRbmKBiL7pykMQr8r99OOCUmnnKl8wRecmy
         plYE+iwkyXydvIaEv596VNpGs8Aswd2/FH/wnpem3aFDJPjHAeIPGmsv9Ad+7mnJTJfm
         3A6OcFDIxbiQfho/pWuS7rFBneTUCCXDm19lWiSqR6XZAZKAE2l+5zf9x7GcDJC63jUJ
         Dg4iHkqyGB+oOIVzE/oGlqH8XZvHd3gPgXSvcwvjpnWebPbwZ8bNVxh0put7T97zJcGb
         5NFV1esuZUCxD9p67NZKENQDfNZVCzPYHXct7t5nvS32Gb8YYskGUhaaZetfNU6CKIKC
         OkHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        fh=24T2CUnXoz7KdkVLHCAQbrQe2U1IBZQDS0gab/OHhQQ=;
        b=EGQuAthQ0uMBi7HkX3ap9YaVKtjiDwu9G2qKIr3Qt7wT1N3zzRhBkZqhRnM7fUaNff
         yuoGKgjIvEhjMOc71/VrN6Lcdd1vf+SYHdZGEc/P2roFrC3SBoQ19lUKDJVopVVzsMwa
         /xWAu/zVSY+JnhZjNfpRaj049JmJMjNVqgsc8rjPI9YZskFvr8RmiroZ3cu3sMyAMwAh
         CDEZ/g4RCHjHwZhF5RxqIO/7zTuNPAH4cqnfr9VyHOa99hwmynDFP0w2Hqk9FJ/vBjEq
         XsM3Qlp+m9nmoSx/TC9eA0GwAZlygu2Pu9A8Kb9Jrvz8A/uGRo4r4Atsdr8g3HJ//lR0
         +5HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298315; x=1797903115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=aVOmYdiod3huai39SFex09NrnKVN9nuveO7fyxE1guTPl796x6AJZUzrtvrOHZpA28
         vX6Qc1P/n/1cyLFzbjwg+0eOR6kZbzTHmuWtd8L6+MaoS2sJXJQPKZMcw2uAr5vbC5xu
         lp0LgzYJ9ArVHNeauJPCk+vTyHu9k58L+eh3lphNupQ62rqx5opAGwqQ+qROQKPwyZgE
         phzdGMlmDlpnxo4vv9SgEOBAf2O/j2/KUIs/9XWjYpbZ2wYWDDsFPKRKDl4PP7r3bHye
         q8U51IErjXBOO7slXYhwAO5o6JUx7G3PiX7t8bfsJTc0+PVdq9XTuf9BYA+v0d8DNIgQ
         EDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298315; x=1797903115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=pYaCrXKVCPp0pbilR3f0Ck/OPI96zgLecMCS6YLAy+5qtS8KFZ6ZDbwLv3CKnmzxhj
         sUmIN7VgZT8gGYSTr1TX//2CJYXGzHKkdZZ4kbdIh8ymS/X1aV1hoEMpmrE62T0FutN0
         5t/vFD1V93jDiAQp+k26PhFYZ09gE3JbfMYvobZAS/pL99Kt1iQkitG7rAD61y/BJ+xx
         ukKvcg+FSRpjSdnX0L6jHpO9ABNzn5ek14XWP0shdz2EL3ND1fm0J/Z4f1HxfZygByAn
         fgzjAf3ZC+/LO0DnHsOiIZGVFZEI3NDh+wR1MkqYINZT+qvwji9zxnjV93+e9328eXXI
         zm9w==
X-Forwarded-Encrypted: i=1; AL+hErG5MfutAPgjOrbT+FH7MlkJ5GlhiG3OOq6WSyor888fbZghRjpUl15ecmFS5Cd6f8TTKWkwb657ebZCo6rq@vger.kernel.org
X-Gm-Message-State: AB4q+uGISEWJ+BY+ZJcOAY1YSYAdoUgnjmyByIzo42VvDavcsRT1UxrT
	eO6DIfpUeJKEjUtq785X2qE9c1EQYfsCDdMAkTB62624aKtjInoR8MJ9TPHUCJpEc5c16Yr9RCc
	eaHO3cT3ojuwlnqbUUF2AJ7abS4FfRgs=
X-Gm-Gg: AZFdTZeyPijO2Le7HuB2X8fIZVZ030gsR9zrm7VJ+Rfuj7u2L71ja36Gz3qIqqhoRCa
	FDwVWe6T1MAKVBdNAPBty0PI1c0KMQ9WT8D5ZBtcdw8tmvJWTiTs6iFR3V1Xnhpi5hQP2I/DkG3
	7YvcXFNRyyhJDtIgMndl0H7k5jxK+RPTc6wt7Ul0F6b+XYyEInXEg4b4UuELKJgilUwjM/Y2SS8
	Kv51vt10OZkS3aHD6Kk6mF8mv7LObrViJeBhQDtqjB97qaj0ta4id/RiUZ/tOnB40ERuJuZy0mE
	TwVDFj6b9boqQK2wBbpNbi4MDT8Kk/zJfqAh0Y3K1Q29WMPt7C6Kbu+FRKnIjT1zOhuIwP8SC5M
	bn1PQXfDvQwQjEDWcrUjdUN+s+h7NOw6Bsp+taw==
X-Received: by 2002:a05:6512:3095:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c53f0574f8mr238454e87.1.1797298315346; Mon, 14 Dec 2026
 17:31:55 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-2-surenb@google.com>
 <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
In-Reply-To: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:31:43 +0800
X-Gm-Features: Aa3M54plAiferpeTGJtkio0UpF_LWJOZEWFjh-E--CHrI3KB3yRCWEg1JnHKtx4
Message-ID: <CAD0eUrYGm9KGx5j6wa2-phnp9TBNwrebnM7dVp8GD_i2Am-cSg@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:37=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/14/26 03:21, Suren Baghdasaryan wrote:
> > vma_start_read() must be called with the RCU read lock held, but it
> > releases that lock if it fails to lock the VMA. Callers therefore
> > have to track whether they are still inside an RCU read-side critical
> > section depending on the return value, and the two callers compensate
> > in different ways: lock_vma_under_rcu() drops the RCU lock only on
> > success, while lock_next_vma() has to re-acquire it before retrying a
> > detached VMA.
> >
> > The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> > vma_start_read() to drop RCU lock on failure") because mmdrop() had to =
be
> > called outside of the RCU read-side critical section. In the current
> > code, the mm is dropped via mmdrop_async(), so this is no longer needed=
.
> >
> > Make vma_start_read() always keep the RCU read lock locked. This makes
> > the locking simpler. Simplify its users.
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
>
> --
> Cheers,
>
> David

LGTM.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>


--
Thanks,
Chuanhua
