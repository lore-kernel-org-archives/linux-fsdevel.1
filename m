Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=CGxD4HZj9munTsWs0Mm09yw1vNoWZ21xWDJqpvz4QEkgZIiF4QxAH8SGFFHh0j8623MZ
	 3C7htVts0qtAuDwlIAxKu0ULjkV+fGXnvN9TYWmRVs4WhpKz43LwTtZIldC3H3AxsgRW+
	 rdXINdt5am4ISrnMCz6JNPgNonhV3XBFMGUgvT0wkv56MRZ0OQ6gXYPbhbCX8sxVTjncm
	 D8sslP21+azCVrbW60TKfiA7dc9j2pSFvGtiCjWGSzqPO5fA5fuBxdr0uGLxAZaRYMDKt
	 ++rhgdeRz/yI2ntBvNMxtbFGTa4TUdBn38pBOtuyHVt0iXkEj3jUpCiNRv+sQAxzWAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=1pXTx8x4li5OMNcJZVxM/cy0d/6M/Cjnun0JIAXTMVz2fxvkbgOxOlhag70xocYMNxgx
	 MGpQiWlkjgkZFLPXX2Qubi2Pnjjo9pJUD02po6a8ITD9R/2cs1dIxM6628A2SHr0x7A6r
	 ULmOsQoX62B/nQ1O7WvPMXBDMiLx0n+PssRYz4+8lHdekDtn6NLPjnQ3sd5Zq7Wb12My0
	 g7CpOlzECg1o+cMbMWq4vPi26fbYy8KNFebUtlMca571Utxd4V5rJEJpjX7K0U3qV1gqE
	 kedC5xDwCK96dG3S7Q7h6leoAivv50mixXbopsUN+mVNqJmEJnrIg+K4AQYE18g3CLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC8F606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC8F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1035663a12.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=QTDXeEDtFzVPyB2B4ikRyZTix/F7xbUDfxSG2HA5Up3fAru4D+efZIKMWxApEghmoy
         3ZD2COs+deUov8m39HtBnVsGjHIyExASII2voV4O0Go1sPFPIkYX+t83LVBgAHocrMot
         3cEq/xKdLbC3kQ57oTEyHRQzRm5r0ZmxVIN2xijPfB/gyrt+jauv08G5fGfQVW/AALoa
         TIXyFpKAON/aAUaOebnihiOklSOuLMUgxKAT18R0cTBsl+Iv5oCx0M6h07Jo0QFhybo5
         PQ4IqCp2dJnyjJH2mtt0ICUowJoTSBK9N0+rsiM5L76vFCwN1btIyluh9PqNzc0D8vTz
         2u0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=R3+0Qq+CZAgKZVNn28MxqSNPm2yYyWP5tuDUiGRSdRk=;
        b=dB8eySW9YBsMTo8IBG87k1398xY2DFZdWlSY+FP3z/jo4nUzSjLBHZZJ2a0HgTce3T
         e1YlWZX+6A0Qw3mXdgFNfkSkHEL/9p3JPgdN6BQAH4AUBNE+1E13/ecTWKu5rfT3B4Q4
         53SFro25HMTGUEL8AqAeIcbMym/OHnR1HJ3QtksQZcdzXi8VI43NmyAdBdXUEYfMRe2W
         Qt9daB5acI8zGl6mLNv1VQQnOnobqfpZLDIZIFDMuzxxgCnqNAe4Ucsmhfpw/qc06ArU
         AfG2/KLa4DhlYT1V+3wSrxL5gjBa15JAeiy6Cek3bo9hRHNJYphCXtQZwgv0/DYR2BkV
         XenQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=01Bwp/NWMYBsa/hELB3dJ2ay/C0fnoAGOICTtajQcC26YY4iirjtqQQWFaWgPHm59C
         2kG/8hbZJV5IkLSA6nNpqgTcGt+ziWvbkpzDBMRZ+0O/hS0gAJb4sOILf1/M5F7QlKjY
         YOciyTYgX/2sLRgcAcZ2iGAtZ7dio558HsYNpZX6xHM3f0ibllP2nPD1jwVZqsfrDphY
         NDtV53HVv5ZL1KqfrEaBw0sNcLROR/7G+TR6Q3MlKcpxNYVJJX5xYFfBjjUavgC4Xcfj
         u5ppIlzbed4AhVFB9OU4appN1+6fY/aFH9y3XS5pIfvPzhMwB1MlwgRq0rpykamrikky
         bQCQ==
X-Forwarded-Encrypted: i=1; AL+hErG0Qd/V7bIQbvlvTLJOd7P9wNvd2FickFDgfm/bq/W0F8BO4G+slFG9mbQd8M98owwgf6u6TGs01pGATGiQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+iT9lg9n7vMivxBCZmkkghgQ5T6MYI/dGkqEQsx3eLMgqODNfn
	7DYbOEzApeyhFxLtn6qgZ31ieb2lwpqepx4pWGgGyV28kX/4wSccQAxgdfZKBsfOlOCZdBkx8dw
	mpepRGQqgaQvjeITld3+MED+idLZlZ50=
X-Gm-Gg: AZFdTZd/gcrPawb94rPuOzYMMDV44BZS0dsDlwQ6QQji5SaQZU4prtbYFEH3qNKjoFS
	/Z1r9nCSxUN01JUIjE4a3VxoZpXFoT3+ghrMPYfun7o2wk3SgjJlkDHkkc80FTKPOhGppEdtkAA
	zK11DCbrGL/b6VHSKpoDSIh8nNxsdL2XQzpNZOy8RFhw5qGrQYLe6EyunzHPzAvmBhUkVFCCaoG
	YxvKx7lguCxb/R+lRwuoHJhCFlHU9qgvvO/Yf6GjOtonhbYKrbxnGOo7V26h7ueIRIQu91JklPN
	YWhuD3n3e5LCo6wpQCZTA0XeoX7WyylqkmbsUBJ0wDnCvETXtSSvgPkKxsMD0AYHfJDSGoqIQyp
	E7nf9MJxdiW8GNH9ljkHy63/m+Kuv/5fq1OsTZT0zCgw6xfmo7FKeWryZkD2uZESmGaqH4Klk4V
	Tzs2DbN6M/i0e3pPI=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
