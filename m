Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796229835;
	b=OYk4hewz+h6zSKTtY+pwxfUG/qfk3Y+z6fQpjNYpSMlOFTRZbuYaIPpGwhHtwnUZ+fA9
	 ph7bFflljnzAifSatb0VzRfRIoRLcGz5v3vF3EnjXxICAfYc/AuEvYO4SziWbHL6ImIvU
	 QB/rXgjC/F/lWzrChCwmbqwE1VFYMnJiYrShJ7LxhnaCrAyZ7CYW9PS/5Gz8Zy2UrI3XY
	 DRda2lMAaJhWt0YwEEB2cUn8qTA+GIwo83x7MEfoFCRBVP6dHRkVhLpIaqCJx2z3F4ARF
	 5k/KFxUx7wQq9z1AoB9pDvWl1IubXG9AVq359LZI+wkT0dWwsbHjIBs8uZLfIUxzHsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=LOTFOMyl+6zPV7HVfMt77ZiD+Pxkl+rVPKE92mujoBJ4x2UIfNvbH/k+TyVTs721i91a
	 trmfYY+EbPUZXMtwZhZ4i/6qbxZ8wtwlq1B5YPa4LALNju+uhEAMvDEBL50Mld754FiL9
	 iSPu63vduFEsjD3fuebhavoRbvdz9R4qrdVQHsxdlrnFWg49zN6EmqufteCm0KpEA8vGh
	 /QoOcpjKf7PzrEzzfldWYEa2hZbh3XL5FMXy+qnNncuiw0aJLjSspcdNUzNEPlgi6ygyf
	 z3bH5YTFW1/gMetWJZBbuDxfPq/9EUtZmf52Om+nJ1oH93naSxxpqmZ2/ff/+LBCOaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=fail smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B20606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B20606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722662066b.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=pqxw7+SX7Bt+Lrshvhe06l769zpE+q2syaOrq7ip7idWv0POvSI4tL1XSwdGcj+yWS
         ecqU1umPi8FMyVnZaPghUHSr5RZi0lRE69FUvD/Ex9/cUN0jZhZ/WjovXGox8d/AHbZO
         yEMxTTMMgdHnmvuF/Dk1zMMHb3Y41GDbvpirkeXQ5H1U9WMDkcNrjA7ohBPxvI1NcIYj
         9aBlwcZZAQt4E4t6sZuqHRUrVID4hk3c9g1Bzk6EkHQVFnZNlR5+44833EHYSAVLtVXm
         zGqxpda8r/wyc3osNUtZYSCFp+YbjcgpzvTmwL+nuvoXXMxF7zlbn+FrgVUstjm+fJco
         d1JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=VtHEE0DKOzsVq/ARxx6fIzSg2veVVuKsDBp7YwCcT44=;
        b=IGZHkAQ701kUC7zMv3L+5gJZ5z3/R/Q1csX510EVNBA4G+bw0Oi87QlWGRnxefBiFl
         vXg5meKdtBz8hx7kx9MGhVu6YW2G1SBoHjrzwhkUcJjNvdh9m5HwrLGRshAj9N6Ui38E
         Tchf3wgfqfVUx+jgi+rh+lSZIlPgn4j6uUqRrplEi0e7VkoP6K7vMhB2ADi7ohII5Dyg
         qdSnkOlbbdCi8r0HaYIKHIw/k9hRr4lZesJgdiCSRkjJTi3pdbKOCICnTa2aB+341sXo
         /8G2M4UeSUKacFUR4M5mLdtaWlDlP9WASmzB2/XRGCgqa/F0jj7a0MmtYTFx8AehTq7v
         x4Kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=qBUDlwcGCVd7trJWzAn0Plw1p0b/lw/EVdPaUetcZsO/dsmayMHiDlLwg83+YyOHj+
         zEzDZ8swZDK87VwO/Dj2sINzSSQRqfiw+yE9ApzerA7lnsVL1S6GwFGnsgYKzZwhE6SU
         QZpQVL1xrTbYeB1SzXaZYPLMXqUckYA/glq4MqpHw2ctWOZxSZ7DIeEeLjxvTU9aSeFM
         Tb6ldXbQhD/Aa4tuYUVE0Bp8knB2S/kKrNsFssAKwUc5CGRcIWQAbtcsdyh3hjW2D/pB
         cYE6h4jZ4YFNttZLFn/0AuPeqL5V0u1If/QCBIFqlHeHas0tOzdGfuK/h+oDEXnCVvwH
         uuOQ==
X-Forwarded-Encrypted: i=1; AL+hErETKuij+n01DPNQmXjekLvHYV0/QacslPwLKJZ+WVY1R++DsczaEW4Y7Sobhn2t0LdwdDQs1TrMOJ0V1H7F@vger.kernel.org
X-Gm-Message-State: APuU4Z++06EivQ0yTcBU/Njseg+6iMWgwPonD5EGXQSBvbVHYG9m6s2A
	qoI8JplW3YzI8GDabIxF1dwkX7qM1aZs0yDnozG8flSDa839icZq73ibWr3q8LVYCM+vc+u9DKC
	KDp739Gf9GiMuOo4oyUOavTH9Md2v+nwqxKsTbb5+
X-Gm-Gg: AZFdTZf5cWfaORVpuSomP1nsdiVwI/O2iccrfyyfFShHg5eCVtyAr11NniKLwmxzeOu
	QosRIuMeKkAo2qnWxerw9E+iZX5I32MwqBf+iz6augiy9y/JWQsQlqGh0vEUUpocAqVQZ0rpU2+
	33NU7K/w4fojYAcKM4jEis1j8Y0gxNfb94OXqmeVFJ+zDRBvWUqjoQ/EPXnZQKsHJapcPabILlK
	Yb1kUayYYy1dpMBkd3raQ5g+9fSCWZtvyYireNJXbWD1obz/92XlJU6KCE9/MjAY+fzxDD6A5Zh
	+T6Hr574IOQmL1/TcvB9AxMXqnXvN3gf3fY7kvm/svZZyhz58NYG2eR6uI5TbDerjFUWCzuAgsf
	3pFnUlNO30RWOt7BROQs8qK+aK2B8KutPinq5Sr3gcXDcp4QI+b5gRZveZClOyDkB1KvS00jhqc
	rQJey4+Wvl054tsTxe6DktViYGo60TMB/Lon3GTm1nR2I/0I5vhH+WmUt/20u8MXaIlV50d15kf
	CGgn6QN
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
