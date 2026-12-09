Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=VqLIO19pUGmx+HoK4CnygCUdNAl+3ianHJJh7TfKW1h6UBLFfCLjA/fSHEKLq68X6gxI
	 RO4zIvEPah/X89vuACGL+cFfSAevI4KfMeV5c0R87Bxu9TrVFsKi9Ld7BYw0JhE0cRrPw
	 Ov6WDaodbsdJmHbrxNBYEYy7tLcqxRpIDL3VIjWblVq0p6/P7rsDf67bBo9QDlboreE8z
	 IecbgCmB+9xdNBEGOhSWj1i2PC3DQwcNSUlUp9G64TRIAt1ELwrXmfupJlYu8mhQ4hBbQ
	 WvjT2R2lOXESC0g1aCbLghHuGRN91Wwadkw9DUlEnNT5gX4/8vOlQ/FI0guflDY1H2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=iJS6gsmxpx5qwr6YHGzhv7m0zdv8GMWMIDXnwBHS4LVbdLy+wpRJi+foWcODyi7PB4XL
	 AUiD/jSkmyhXCxLvr268HZHUjtSlzevn5WoCDhYpA4bOdYTwUw/0dLU0L3zhxQOv0PKoC
	 4a036AW7fR94nT8F4GKxpxKPIBVTcIbA7lmJxoGGeII/0RQwB5Tosx6OOEDGRIIKbIoyz
	 aBxi7QeYWdVz1qmo14HNofhapibs5vMfst+3iV4j7qn4iZFqs23i+sOpast3vyH6aK+j3
	 pptss7/VtMaO5iU6t8u2Pe0JwF33SUlBXxm6kN1BZOKK7b0OORFdJObRkDyhHqPVVow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FC8606A32A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FC8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so1128010f8f.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=N1Av6HMU2U1M1ybscZWwIdN0lf2sOOoQCxufyRv4Ymkm4KROMEc7EI6erzWqF7uxyI
         obHKji38eXnSZKSSLxrJj8KseWT4zpULlexDRHsI4abAY6EuSf/MWphqkidFqjeb5Wqf
         ujbvigNbqIJLd0y89Yo/bMNtcD8UyFRFqMbO4Zn1kBP5juWYn0GkLexCQpzTtM531ou9
         oPyA5nEnxIIuo0efnhf3ViePY4Cwyz7bjAv5+xjGoXcHo3hNcoqdorRqa1mBv5tDnWCk
         00GnXtxCo32UCIjezPIvwQFKwx17/F3PP09U2J/DIrCvNDgYBH+JGjuV9PqOiV+3hZ55
         Mo6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=drDwAEZJpF7UYsnE9QrESD6zwHDoc6fYTwHe0degBdU=;
        b=DWXxzFpcZIzmX+EcA4zE3z/2cTWDz045pu+fBHyYsK+OQ5yBAJfb7pCRKs0mxG9XIL
         OJKSEB/iLDEVZLkkymgu4MPoGOepnEa0z9g6d4CZQoM3DaiixM0FPs8GHtL56MXtX0Wj
         yJBmXd1LK9nvZPaeqaz0j8ofrGWBra3G7OT+FcG1ADA71P0lcqfJJLQ0DtuZ9WE0fWJJ
         wLkUMBhHSAkkB6mQCMuD8mlQySb/cdq75zkhQZ4B22JGysLGfW2eia+24ICzDZe5pDeI
         QModOe1tk5KboooCrRM9Mghx7BzCbvsda1RK/nVM97u1Phtm/P5yfFMp23ACz6xSr80L
         9OjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=ZwWY1Tv1UpCnmghYwnHMhBaYAcAm35fWTyS5Wc0PDMwKDPh7hx0Sb8pYCgxVj9QYxa
         RuDIovd6iYUY/h4L9cYpV9u8ueEyKUo4vJsClpdfpR1jmOxPQ4nbwbx5O1rbE7szfZVl
         13vlKcBqEa/OdtNo2cwUinKpdWDc3leGjtvC2AUj/dGgmVcmkuw0FPB9W3lH/BzdRLww
         f7GwY22SOe/fjYgh4Iv8+qGZi4uhnL7OXSmAZeDcmKHiZ/hBMBU2bOEkxmiVXyaeONAM
         F2QRe7jPyOwt1z1NzYY9d0vgggJpbcqqdaIe42R4T2scHaqWWD/fHF03r4bZ3fgnZRWU
         xv0g==
X-Forwarded-Encrypted: i=1; AL+hErFV78mAlsBLSQ3tca5yJqGHng6xZToUIn/s/ngzZo7uc8Jzl8Ny/SDojttmmj2MSjIiCr0GE4n4FF5yJFhs@vger.kernel.org
X-Gm-Message-State: AB4q+uHubFU55oL/1VpwEg/rv2HgZhubV9QJD4yNA0OFFjPOtA8XlizC
	4SpKw3+oofaNtFl7HIhfpTQuZEQh9dBj84Nbt7094Q7Tlcuw2rLzSH+L3ZrWmO3HqPZ2sSSnNkK
	qs2ikohjNfrIh0HyO0QVxZebzzfSeL/Pr6t2kgRc=
X-Gm-Gg: AZFdTZezQlb9kxP4qULzWBel6LpVM5TKp1ZsgFDgXuw+MZ9DYF14w0+dmLRH8VwpBpx
	UMrxkMfj3P5BeyFZZ4g8PEUBxDV++veSWb88Xf0uJMq3gyYqNApKE2vhethpQwWEz+vyqSK30yC
	rNHrfnXtiJU/Fa/RYMG7n/j9TxfJHHDdNpO3oK7bC3SFl0MQvz/VFEYRd2jZKpT/BtQLYxEeYqz
	tXlSeLBqcA6NVC0A8geetx/UO3k7H93nj94oRjz9wysrLozXhaf93REDw0D4C5F39zn6tWQlWve
	ameOfFahCrqsjlngGaRBOVYu86d8TIsZKbFUr6bFs2Tw9KpMYeW1SN9ZoAwj8i2hoEv/sn+AXbS
	THgDXvZnweF9BBkFJruc8XQLx4+P6FlPIfmIPBnhop4ZkpIKXkbi4upf6acru8Kz3TJ6RqkTQte
	dagxsBIFuXwGpRV6Q2bIRohpAzVq+0303bRo/A/aD0hmE9r8PxzbNRGqptpZRhg3F4EQYDzHHzD
	84hX/HYg7ZJEMs9xYtkhrBI7EDcwqK1bkBO3L8MDwnQy+CZbqotg5Ffg3JCnuQjhpFWoo9pjQs=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
