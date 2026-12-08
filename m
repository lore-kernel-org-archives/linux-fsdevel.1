Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747242;
	b=rh2sZJep0I2cFLO0lTxjV5nP1vzkZf8xiodUcs2abbtjLfFZVKuQm16xxXxm5N5cwdJz
	 u0T87Pe/KEXwFjKzubUj2uOFVrtL56nTEOr4IpO+kDxrRHyWkjq+42HviycQ9Eiu/WPPd
	 ajMIMHZGI/Dz2fLBVj/q3dMb65Dc351nVM09/fhIHIgiW7UQYhrgiUXrdgrbymNWy7y8h
	 ECACTqkPK1zZgUG9DWhFZ7b6uE0v8WP28t27VdkZ68d0Cxug2M3mkM6ygo3XF2YxiUEmL
	 bUXcgu4wqmkqHIZb6LwTR4DTvd3khS1wNWmm+fYvH8ZWL8wseLheuZiD7fn6oCOPPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=fEDbh3VnjkUNwuimsF6Ei1Opautyq/DCR4Ze3lke4ndkd4jkkTb5parTo2dGkaAb3Ofe
	 rVyAhEmdNyIX6LfgM+shstn2di5oG56SL/qDciyFHquhgJVxJcU1uN2wq6/Y1oQ5vJ1CN
	 wBj6rEjZ4JtL/RGw6dpa57SRgHnkORr/BTzrAJ/I2tARkMmbUUH1oZ/yL+anKQ+QI3NRv
	 kHK/uczRb/vKdIvm7HN+WTt7qBhJ9VU3DfBjpqCxkusLl2hDZ1EVV0KLMvWiXdwhsnVtC
	 nBYruxmHkyBFSIJYEd/fQgcxXp4kiurE64GDzZmv5uZ3tpoIagD/NJm0oHHV0w6BuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D670606A333
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D670606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99ac154431bso801693241.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=DTYyHbppuypozEzpz/JSJ/EtoZJmqSBPTtcIWPlsaAhfN+aL69LvqVt9wCGLTMfIBs
         aLD6UlRhYd5ASLe5VRhqC5Zpv399WCDc+IfsxpKq5RlRGg+voHM4sycCoTjHRlgpYIVU
         wNn60E3Dys1qMRpMDcILNkC0AiXZ1FyPvM/JGZtCmLjFqeIQUoVAWDa++T8iNQdj+tZ9
         J+hBlSIB/UGAsmQ3zY6sBXt1UhYFRbqheRQ9u75qCfrIKkdyXJTfJAPB2WmgYN3JdFUp
         Pm6N0n47UZHDKPOBi5snMRY1W7vh2Q7JLOaCT0XuAvc6uyPr3+hMYlPy3GJ0qO9LudG1
         inMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=ZKt8AGyPwXjkbYiRdqTa75ax9guhEWHBiTFgWD5WHnnm8S1Zfut4vCTKKUnp/x//ym
         kjry8K0rYYZX33RQW/Wa4SPbe9Nr26/+Td0mAi4djtfwlhTPZ7fIMIF2oUpUNYvjKPfm
         l1Werux1ext+bLnkcz6qzwSyTu+vQ2UV0K4YdwUHS3pTz4j/NQe11iUpZGLg4aVSeM9m
         nNKW4fE5yc1sIWs/RJWRTnbyOb9UgTMtH7sUK+KaNHPdDqptDjwC/2zGBGW2UPlIO8Q2
         wRmPgWoiuhSfvPb82n+cZuh/64ZGRJky4KBSa3whwhyYkKEIidMKm/G1nDVwW98WUkPI
         B5/w==
X-Forwarded-Encrypted: i=1; AL+hErFvScdTikLjyEpgOx4ucvYWhkT2RZW44TYRpYsAEICGVYh6bWgcMaU/x/mFewk5vz+ptWEmZ43vQGpFEOoI@vger.kernel.org
X-Gm-Message-State: AB4q+uHT7OvqkdcZEhSF/fGC8FcXYhidNaXqoXSudDsjN7Jf7i5yBMCW
	kzzICmy6JNpTPL4NY6tr79AseYUcNhBLjk9TJlH+l6+lnoi3FbY9L8Ue
X-Gm-Gg: AZFdTZf2nUOgVrHGAp0gWw1j8XgkUnHOZg7Ujf+xhIfSRS43fK77OcdA+PeffoNM1GX
	WCsJTraMXsxwSsxU6CkpMn8UdbdAYtvSwWsZ9QNz+avxQzOE4YdxOW8mMBWp5zzJGQl0Ms1ThzG
	BW8STIb89UT61vRgX68N2G4RdQLwpcLtQPtF5tK7k8VwGYg0fxIcoxWxF/meaIZlDpiMZzHyK8H
	SknqZcqWWDq0BV1K1g8ng+I8VUlhXo6oQYR2M+OwD8iajZJO/M640VBCVRCQ+qrCAzRAX6/3D5k
	8L+Nn6SSyxh6WCFDcB//iGKq1HX3c5uJ2CpQam1C8oShny4gOXqVNFwb+FTlNrG3MNLYzIz0u5y
	wvhwSZuzjhcEL0F2RNut2nFwxvt6kYW9GPb4yttPPWAdtZcWT7G3XpfWbRVQ0/exlwiFOX2BYX/
	q8NVWeKZiVP6+k2hgCi/bA+VajLczGDdFmf+9qUGzvaoumf3pqCltKbccBJlJaH/LapOFDkXkyK
	0lT4mFjdghL3oF58zdA7tt+U/qeaZZLua2OyLY/MtLPym3q3GTDHlH4dLm0oMbgslQFj5rtma6V
	Q68gSZCYFZ7bEmKkoIxa/rfS2kRluYNgps1NP7SwS91o+d1Zn+CIKatp1sFafxS9qe7NdDQNFfZ
	Y2lyaF5x5py2pdwnPkHJn3QPp/00L5fvK1mQFrmD/fsfYjNIVJofavgMr7w==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.
