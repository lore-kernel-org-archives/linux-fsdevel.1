Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=lsecyULMSZgOjti0jwYfyZCITvxtDxbRJG0xlxkJUViSOVwHZkAtVbKXQQwoDSJjIZhu
	 LsIuzQuYuCwl/m1tY3nDB5Qz7QFzx8RzrM5vxCygv0CjujhVPUjGKrII+g2HXmdD6Etm/
	 zLc287Ln5gV96+q2EM3+XOOnA5e4XJIgKbxgfblMsZvU25oVVmx1ErIfgjdFricM7WwtT
	 9ZEKIbJMJoFzdf38hBDw8sVLfIuKBcPeRr7R+Tlkh5WAR9PULS6zpi8eYfTmPpBsvocoM
	 lmyZFx2WRf0hPpmY21Ry8NgdBZLRYElgTrOGpfr4Zi3S9h9d1UjxwT+bKvnyPiK0KTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=0JM2I4RqYI+V/C1OeaBA7hiltwiO09zoPvbt2ijigIq71AdkeuzkipNY/0+rKDUxOFzL
	 bie1oyMH5/WbKoVcdZ0twtab5iRJzzfGbpAcLZiuf/49oH3GMtBQdZ+hqVbi8VFKH+KI7
	 kL+eyhzAvf7ZZ1fB0LhRKpt4GdzviNbhxpiYiav21coCCNp6TRS7n2El7a2W1ThtUPBLU
	 WwDepXa2GXPcXVZwrj+bD5Y7YzjLDM7d8IR6dzi0N3to34wuTn5yLtDz/xXRSXhJYcWG+
	 h+YBzA/Wn2Bb2PwjL357botCPBtx+mNOoYxPtbWAc3tNEQBYBuCKn6idYK93X3t5J/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEEA606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1796984766b.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=CQg5Z1ZEdvHFsbJy/2JVDjvfRvO9I0cpX2AijUM3UYoXvJKA0Jhs9gJVQEBVcr98Kp
         4rfnePj06i/y9iG9RchU/xbOMUQDvhpx8MkOJWUAR0JzOy8F0wWTXqy8IBFEdVYj9ze5
         UryS1yqqttdPsp0rOpraUIdjnf/IEJRyGjEZuPl8ddBn0H+jvvidl9x3oMlWEassH07Y
         UZOU8yIc1pDpBrtIykSPLzCYZyLe8/Un3JfLPpQTo5u9tPWIV13vLMSKQDgQ6SKNAkFy
         XE1zmabRrSGF+gfsz6hiZy7GZcnd9kJ39q9paI+7PXevk9cJhflH3uALOo9cz5GpAPJq
         l9vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=qOxeYC1gO5EhPiiJD4e/uzm+weWOL1mKT0mP7oyBLX4=;
        b=RFEyrGi+gWTUq71xrdfy6QQ2x3IixNjzW7Hr7qFrQLWa3vmGORzg2We4z6k4+8C3/e
         uWfVmgSrk6SBAt4D7/3wtwDcwcmsWm6MgE6xuif9jtEQFhfTliudYw9TXHiW0V1WTNH7
         Wk1Xb1KHhjDS1U6Zoym9HOhDgb9JACc17OIS+T8vZx9an6dqxGzK+Lu9h49Qpz/bpH+0
         XqJUTtH5SHQ3mwQoziMqPnEk3X6NbKdp4QBVTi1Wi+qWXrNfNGhArBCxBJGz9e012EfM
         ZUG2YJXSxwWYhSMLszLlvzvGGgwoW1eLNiinR8TnLe2fZGohQb472uu2//Ek05xBxI63
         M9Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=xDPlIF63xi7CBO+163g5K1pmCMFLI2B5NNV0bU9znWjQuGCYrQuK1r4Y0ySAQL5kjF
         fCV6Qb514BU8DacWBpr+sm/IoCj6+chHXumYFZYH/BaGMPEn0izH2zvtDDb+B/JfVjtO
         rC8sZ3DdF3r67xIsluCjQMnkEt6qcMyroZluyoOL1j7iTUjjcp59gk1JxubIe6JfKZwG
         HuJttBNuTzdCmNtbQ1tIYKyeYi6Cs0k/K3IsFJIhyMYyigGp0fwTM4yBEpAuZ6TbM95s
         /nZEhqNv5+zbLjI0izypU+QgiwXtDQlAO4qoSFUdjsmehQlP4jTFWElxtBkHajlytSl5
         U/CA==
X-Forwarded-Encrypted: i=1; AL+hErFoMqlZnSUPP97G9DqQyzLv1QsTpTKd+JWBIX7LLwYH0f/O1gh8vP8ZmyHzRoh/fYYYms6GrvqSSVMQWv6p@vger.kernel.org
X-Gm-Message-State: APuU4Z8At2vGGaUx5/3WYlBVFtn4ktuEwzX5CpVIcPcqrGZ/3IAKHwDA
	J7b+E86umdh8poCDDsU+ZjhUxOmvcenr4Gar1aO8pg15U1vAEfQK9uhmVuYKlPFYgI2smjYkxpn
	I/t0PWBTzEuiPPX7NYXw7/Am0b4ofhTf/cJ814Vzy
X-Gm-Gg: AZFdTZeIeTFlbIJh/MjWkIoesA+jrfMLaW0BBU+ZykXio8BLRlgeC7qPJCkPhahOv03
	5jfD3H0mFEuP+CU2JWjKoaVGIUKeYu4qkfYl0UvF5hnDrkKOTyhRfjddrwb8+0R3WvcqNan1Ap9
	a0Hta42hb8/EPf1mnOCXR4adujPdj6YIhaOVNO2W998trbG3fRTiTpLY5zfncL6tp4HhUVBIeEu
	jV96QH7zqp/lzUoMMldjVU/nqfO/5KSeRT/fTSbLz+O1Nsjdr5M5SiFnId9oUQyLHuCwOhmf0jX
	nw8chQfblrCbmSiiuEcgfSE7BrDq8RyxG7Yl3H7wpJagDXsKbP8tug5kV7SQEtRPCTCm4YVvSbS
	SP1UXQLmgg30e07QTKEuw3X6csVQAcRMnh970GW9/24OCfJh7olAZ19d2iY7rnUK4A3BYcJxPnF
	Cs4tiDYrksyGqPjYWY+XvqcQY8llvGUbXVaqMEAqDJ5HBDsvr2bTK99opOIHEgNjih+CWNFzZV8
	bozVjYQBGpaJ7lB8KmNhbPqNgaByg==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
