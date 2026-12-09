Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=r3IWcXVh/hKgO0htTVaweQQEPPYYtA0Z/ix9WD7Jx2X656hrq95k02S5xpIYO3+wdPUk
	 piUhr5AjozB9Bn142iGFMEXS4wgGI+9C60/0L2kgGVPRY7jNdo/BYIPhkn7DoUUd6053k
	 HJ5fUsU0GTjCCizQCbKfqPN6THKavhH9dfWCNlYQLgdrmyDJVNFYqqcc/4xjzmuNpaZZu
	 eLWwz3FEOwS5oHtHVVz9qiJTU6qQYyzNJiw6PsIIHqHqU1h41C+Gl6RKg5lioJ29IscAp
	 idy77Qy4ATRHZJ8xgS8T1hsLKjXcAEJ9EMyjA50PtDiXy7XJnzlG8uFzdvmyAXO6bPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=E1PmzbvrIjHJWZDYzdpADrd1tQblKVs0yBu03IUrIdtxjHhMv0JrNmKlHppu3ozm9v4G
	 iebqNGjSwrF74KmiPrxygjr/nrwnABgWXRz62N2KjKUwecXkSkuFuH+b7Zm2do518FCXl
	 y0jSLlXrdLm4w0gWGVrNsfQfohiIjkh1SRyyFieow22UTTNyXbiN5gvbQJUikPWQu7F1Y
	 binl4PJC4UzhdZbphQ4ABEoLNPxeIN3TjorVYEpBqJ3D3X4Wex1irVWmOn44RlTfhYQEQ
	 f0PWiRuj+SqlTkYBNO73n41s2eHSqPZBGVzE3lmWbShbFuMSQJXii5ObS936FGt7Piw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCE2606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c553eed3da8so171749566b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=gIJ4kknIKRWz0Ajvvic4CKkuuAqHUVmmZJWbQ/tMzwXOJjoK6a95oa6XFREmQvwWOi
         03RU1FpVqZ4H5PAopUDzhTXrzkiduGCeO+6k54Zks3Fsqs72u6fdoVTgchRBAFK7LDEV
         y8zYw69knJE+t9JpHAvuC/joVQvh5z0/jDlMmmuJhgr/T4yIad/OyqhjJ2tM1kdANZK6
         /tFFI4VdvS7NCxkQgGfDntKXjSJPAEIC1bb/D5BJpzutJ9giYj7iHOTJuTV3BMXacPUd
         +i3CVSZaKI03FIHcFW0gmUF+PaAgEax7++NyRGDcCmk0g9ZvI2ji5jMfLGlqwSui8B6b
         rsoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=2P4vMb4noaS28T7DE+p5sWaJ3TW0Kg6etmFoQWlP5M4=;
        b=kJYxGSaQq1krcppn4GpLWc/aQBcIRbj+EAaWryUr6WX+pkwXiGHEAAe3hAiS+Y8ZQP
         DByQ4oy/ZcUTjF6TZ5Ln6zPYGs728aG2kKvQCD4Z6jCxHEirBIefgpOtf7opzlbNY4fJ
         eoskykLwUYG4m9c4474neApDgzyxnXLyn9yNTdpYyMszvMOZEspNdvLL7Y51gLuCxkn5
         JWYTDS1Jnp0B1+WXbnNliO5sdRo37YeahLGJMZLzNw86tfyKjfP+3m7FFEDRREOJUHs3
         o+txXqioyUyEm1w/oBc1gVcp7d94l38RAnj2dyvV51rTi4DOQ8x3KL5D0bwjn62dS4+1
         b3oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=CypMZWVMwLYsAwL4F8AhDWOaq8qtGwo6Gn9finJOc4XWyyzt7f0z1me+FLd3xu6CKR
         yw3eqxl0MJfxxa5FpK8S0AVqRNeDxXj0IFQNMkFapGpVYfKYu4Jl7xIrhS9HiwFu8T6Q
         jdOMUHrzaGoq6APFeGvHyDu2ZgbeNKXE4CACbBT0vUBM6ST19TPdpYYbQjGsHJBwORXf
         249JDCfzS7EaaPUvbeOEz2BCHemcznfm7Qcn09YnPX2tfhHuVi/oHvE6JVhrx26c9O5z
         94TDBtbuiP+5wLBHmpTPSxKg4ck7jr3OSBato9b7nlssoI2tqyS5JMk7KYNryXmp9ard
         FVMw==
X-Forwarded-Encrypted: i=1; AL+hErH6JFDrM6d/F/1plQx3PcuADCQltY2rU4t1NAl3aDBNMm4JaMesGr32ay9OwhKDTVF5WG6Yr/deriP0kW6a@vger.kernel.org
X-Gm-Message-State: APuU4Z9U443X30v/h0vV5uUJYprY02ZccEWezPX8kOgHq8dPeUiqJSfI
	u5rf8GWMVulByd+8yFxzUaOlEfkDd7/CGNRKa+eRxT8aYmErQFZfGnp+dzu102NnNFySiOqv2VH
	tAlmXz09/quCQU1p52BOv4PaEjtaeYKnMim/er4il
X-Gm-Gg: AZFdTZfokDWPRareIGzDRMXXALhc5S7iApN2VNe2Xb/oMIant1ogYS/MSbT2DgbHO70
	Zr6t5fd+kJchHW8OS0tvsLNYapF4rg2sd858SDAp+SJLr5FReOma6HemePCAPi6f10ONPE1/BzG
	meDJwKQgWTntzPxKvW23shzx5TjNu3Xwokfm4HsN5fFx1SSmizEEJRJOzCyy9f06U7L7XhfGF2F
	LXtEazg/wTxh5L6YvrnNsjAgL3n1oXPjys+J5k1Y2iAWJm3fYqHZ4mt7nRmFgyl6z78DJ7aATYW
	uJvVOu0+NS/hzii3P12f94LZbw/AeVngTJIV7nNxMmPfDRQLrvsFLei3i2q72u4P9fbqVnI1COg
	QqaXV+Z99cGevZookBoMpD6w+DtmtU6Rg856XpjZZCb/pqphiojAQeOp+Q0xUvcEssnzlV757L1
	1O7aNplFN3z9eRJ/fBCMe+03dO2T7in2fh6J0u5QMy8QUxmOWDEJBB/Z9HNAt4bn0Qox/cox0Vj
	DuZCXIdHrnd3SgHlPSlBJbOj7R4X8mNwC9uOeTBshIhvQ4Soov2
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
