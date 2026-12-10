Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861104;
	b=tGbSMiMRWT3HSHgcG1xPHXACb/BFPJH+AUCquHShMZo0x7/humAKCdqKbPgwoyUD3KG9
	 ifKsER4iLdPvYmxfvdugJX6C1WCpQVhaiejZ5Ayh6thwUrUfvGTUtU8bpojsHbrfzVW5c
	 2LLS3mfr8kGg7E0XuTK88Jy0kgxih77sG4mqVGTfGuOo0z6qJvBPOur2ujTGpFNV88j83
	 IGnP/x/FLjCs0FTz7TmF0bZ6DwLE4pFhQ72uokJ9unllDLN3X8BQglQCj8UgV1No3qJu8
	 WAlqYi0MD4xEUaqG1Z+L8+Ne9fwFBbRCh09jGwQozL9oLuLCDqgLYn/Y4Y6p2uF2hQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bxQKHF7h+Q/0IWSY3MERvzaAoDZqyYAPDfJMflJRIfg=;
	b=VlKLuaIc00t7JF/dC0Up/2O+iXXIPjkG/AG4Em2yp3kfq2pQ+k1nxIV6/6PNRCD5XD+q
	 3Rs9xUqVg9r7gQnRmhSlenY8jKSEaijXH+ye7gp1Q95ArHaEYfru7j5TIwI9U3aRV8cSp
	 +D1oxBXY39M6uK5MWeC8YO4WQ52ba5ILnGGdevHO4gtcREXnmFW64RbCW/oF52+FOyEti
	 lZYhnvh1IXMH+AvJ2ESr7PTah0IMyb6VbYrB1cHEas4vDaTW5Pc16r3mWdHHzZNO+4zDR
	 INfRWFtGMBmpZZbrKEVxJCnLDoy1HSfsQl3Yie/gb+cDurlxM10PoQ2NFJO3k7roWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=G5QKQal1;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B757D606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 00:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B757D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=G5QKQal1
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so55827a12.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 16:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796861102; x=1797465902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxQKHF7h+Q/0IWSY3MERvzaAoDZqyYAPDfJMflJRIfg=;
        b=G5QKQal1oGhebzveEDY4prrxi6s2Dv7QsBDQwICy1n29OJc3Uo7VCtf7Lmt7lt/sJG
         MEr+yUq12mjNyXcUwBBQxyFy3hLQJ6CThj+ppNCrgUeWAdYD5zFgjvKRR6jvAih3uK1p
         no/APbyrhqI5m8rGzh+oigaawZN/ZdZVXinlY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861102; x=1797465902;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bxQKHF7h+Q/0IWSY3MERvzaAoDZqyYAPDfJMflJRIfg=;
        b=v/G7DDuuA1lp4qSZ02A8cOzo3fUUua7I/jSn4t6zF2aT0wHq4I3qSn0tbe/Iduv9Qg
         okRfW9dxXlhfy3cm8dWJERCLnRAMd7QMx6ilE8WwSmKDUj5zZyGz/g11jpDTwuN/NMKq
         j/946qNHOw12fwioGMu0TH0d+VSHCVpuC71Nok0yvN1HSfWULNhmXOfFPH34cpriq/08
         ewRi7IVYra3aQuF2ZQlUlzyyFcvqk41iQFV4jVJ0ElXPkDFJqPVBJibfzhOFGffZ5a+g
         H0C1kZ4NgJdCBM7i4DgMzdiFHR+K/q+JpWYtmtJrN4MxuFnZCgtyXiwxz0PehsuxGODN
         NMbQ==
X-Forwarded-Encrypted: i=1; AL+hErHhyWc/4Ej903OprwsTw2AGgNENLY35RlAOW/TxiROrvsSwP1Lgyqd1U7NMfUIo3qw/fPztweOoltia7bTZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEvHLk3Ep16BwCT1x/TbgcGIqoxfRx2wiaJ7fG2giykGpIHMDB6
	tXa21Xq8haMoRK3/4sfo6yn6I3VySUPD10fTZhc+AS09gmHr/9HAwgMM7gPm/YnLRFXj13cCceP
	xpgeOPU4=
X-Gm-Gg: AZFdTZe4WOZleetDB9P9Z1xUWhNwBaXk2vaXXms5Xy9NVqUdbMvLkyVo4h0q0uEjczk
	IDbkrYqU1vkMBofH3D6ClS56Fu/RXm37qBEopi23G36X86akgDH004nfmV7OqQYZ8kojxgzVJL2
	GNm6ewsygYWJ5VBNYaNl7X5szRN5Vecg6bc/SW7onn0gyZKnHxkzSurbwnMROmQVtPrfjfeNkNJ
	G6i3qrLaRWVF1PSmHEzig7BEcbJ1DkI66HosYYCzmf7lCRXv6kOZsDRwRE4fXHJzkROlqa2d+E1
	pLgydOClePG8BmYghvxESeZweF05ugEPW003mhT8Xii2BIgojtpcaN/MNlaov+Va2i4mk99eXSW
	zQTnpLvE/9GznioqWXK9QUbGDj+ynriyII5Hx5zVWaEB6mFT9vhJCHi01hMT1sKpETIZIxd6glZ
	irLXE5vqGebQfovxsrUcuQsX4lZwFSN9emCdOkDIuI1ufhOqeNlsaZMVuaxKzCc3xcsPsKHRwUM
	8tTAfzZpjb18z+523zrh0yCVMbcu57ltliv+jdlsyviNtYnVVty8FOTqT48TYAAdkCZ1O+VYAHO
	hXMeAJBsqnMSESNatk8CoZ34h1G0c8ZHOjEIrDDtIWgp+nJcNN8do4VI3VrDDPqSoU4gjVxgkRp
	ang==
X-Received: by 2002:a05:6402:4394:b0:6bd:875b:de2e with SMTP id 4fb4d7f45d1cf-6be65fa15e7mr2048024a12.36.1796861102030;
        Wed, 09 Dec 2026 16:05:02 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fa53sm1144418a12.12.2026.12.09.16.05.01
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 16:05:01 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so43260a12.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 16:05:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEEwpn4U7ZHdU86VW6OHW9/GcczXo9ikCvW/bYIxc+E3ZG07+PVDDqLkXAXfaNVqBmNo6iqN0i1jyPCjMqP@vger.kernel.org
X-Received: by 2002:a05:6402:11ce:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6be65fda50cmr2488156a12.44.1796861101406; Wed, 09 Dec 2026
 16:05:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
 <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
 <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
 <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
 <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
 <gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org> <20261210-fundort-erstmal-extrem-7f9cd166efdd@brauner>
In-Reply-To: <20261210-fundort-erstmal-extrem-7f9cd166efdd@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 16:04:45 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com>
X-Gm-Features: Aa3M54qxya1hO7W9ka7njF65d7qTx6b6H84KhbmRsGVmzhokJSrFq_4HlhnFXt0
Message-ID: <CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 15:32, Christian Brauner <brauner@kernel.org> wrote:
>
> Crying a little for that fmode bit tbh.

Yeah, I agree, it may be too ugly to be worth it.

That 'struct file' is completely packed and exactly three cachelines
on 64-bit kernels, though.

What ext4 does is to have a EXT4_HTREE_EOF_64BIT magic value, which is
pretty clean.

btrfs actually seems to do something very similar, just using LLONG_MAX.

And both of those have some crazy 32-bit thing going on too.

We _could_ just move that logic into the vfs layer.

But it would be a bigger change, and it would affect every filesystem
that buys into that model - and it would require that filesystems that
don't buy into it don't use that magic value for something else.

It might be worth it, though.

Because yes, that fmode bit is ugly (the VM side already does play
games with FMODE_RANDOM and FMODE_NOREUSE, so it's not like this would
be the first "play games with fmode on an opened file)

             Linus
