Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760208;
	b=dYhySCaRLGqEr8SoAbuYV0qp73z9Ar8731aS8EUcETBu6zbXYK/TOM4GKp37Wzs3JOb9
	 /rRiJe10aWlhKbMf4hG7ljkKdw4H/3AfLKyrWDQm/4xMH9xnEU8YtFqZEaNP5wIMWR1Qd
	 aKlOrLuCM5PD2jHzvdltzuCc8J1xAe2OmNCFt3Z7LOkxvgbBMAqpDcKieNdLSoeDhfcI5
	 Rj9lIcjUwECg+iZ1w09k0graPU/7TqbJLPTdfIZwsIUjjaM6VIuzlL2PwPILv01l7v7Zu
	 HeKcdzLtF/eIco8hRh+bEdvmmwEUeU8pwToQtpiifvcvMh3zWog/uxqog2QBL+SpZxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
	b=MxcjrSCk37C/m/Y+FH2nFPNxbyuDgDIk/T+RGfEUwFv2cpY9vJ1YvXZWWNtBtB5t1KcU
	 xUMBlEqJyvyNYQWiYHEDaNKsoDLhSoTrq1hRWv7cmEbc15Tijh44Ubvjz3n7gZz25mpDE
	 2cwHcgrMT2fHvW27za0qakcfT/dmZjKGozO/pc2KkrS4tjkNOW90AvTkU+UFJrj+82TtX
	 EfUUUqLDCX7Kk/Z3OCKL+/IPLEvmvgrgHha8QCw9ALZ+u+fKDECdr5G+7T9ep2lILPGhj
	 idpYykYRRKSCYF1JktGjJpu+vcq3uZUtOkwDZs9USWnuZ/LYr63um0LaI0WK2QGZ90w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzmk9Ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC00F606A686
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC00F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzmk9Ul
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so244905c88.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 12:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760207; cv=none;
        d=google.com; s=arc-20260327;
        b=gpSJk15qKtYTt53CWyNEdVYn1iZLAa2A81WqQ0Ne02vnFN2RZoyPZGBAk+j/w5paA3
         yvuJGMZcxIoRgUcDFphdnbU4QtKAsx87v8RU/hAYvlvFowDVa0pTVrxKOOZBGnMa9HmK
         bfBrOGNFhdmsMi2jphYACzqsGanltqK5YINJKJc244bReMsJn8krfX12ZCkRMjomQ8XS
         iNYp0fZt8rQGY+UfGXOimACTSnn7lms5kp6AYElcwlT+mM8ZifGUxz/pYgv2BU8/xLrz
         H7h1/NLizdxChmwjGAa8ozo5G+2/3FZGBoqAmX3k46/j38nQy58i4GWGYJqWQnbVYezp
         djwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        fh=RtP1L9DAYPuCx9q4XJOcCuH5MVfwg83biMhogeTrYCE=;
        b=FGQF7wJ6/zQZr3OO1vhrYNmqr/FPrGRR52FXerPtanC+FmLz6LYvEjJCBfqxmTQ41D
         VF8ovTCeqoHRviAak6o5dheuvt9WGvKT8cS+03gSwga3jQAY4CF5Cq4iPW96icDTLz3d
         6WHqJWgxnYGRNLrEwXcctGQBCqzIVGys2CA6M3ogI89k06PIn10EqUvk5eCQcKsyU6aO
         AOqTXBGAHLsG4PdVJq6aIDS+LaPRlp4SIDJRpXu9ZJs6dq6QSOA4VWjmlJyni5MWzCHM
         M33qGet7jROual8SDrgsuzkJahz0QgktGpNYYw9RxOMsr3iHgTDlhUQBaz5XeoSO2ewt
         IUVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760207; x=1797365007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        b=zHzmk9UlZEdKk6kSWG5gwvOLwExyIMirfTuN4MqNrX7F1p5IHM3qQLdVZFNMKKfRlr
         3SYyCufuKywI6oEpphxr2XHoHBmfWvvFXOMte+JgLDkjoG7Ya8bIDTNmCDVtUFGW7owO
         ADFwnQ3b73kdq+N8tOc7Eem1dzb3rx4dM4Qomf0TSBcCfl90wjXVf2Q4GsWb8cyYoAQP
         6pb1YKJQgNFUI/uCxX5GDJGWzT0ovhSyr6xdsjQNIaMSpeRdeNnl6ERSd7cK4EhERquX
         RTC8u3WI70Lcd9PB8hrBiJwNFsoYdmUagAjvMR8hGzpbt6Mwh+3Mop33x0y8jtnMjXg/
         9M1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760207; x=1797365007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        b=TCGKVsPOlGXQdG/1/Wii7MD/PKFNQacXgTP3FHAv5zQwT4C+S+ZE4xg6WjceHTf0jO
         rz47EMUnjYxSiGPloNrsx37wNCmjhEwTn+G33Cx8ds2984dPrBlna2FQ8VCJCKl1KUDy
         tyiaTZnpnrJCdpNFLlz7bz+yKtbR2HRIMP76fkadIn17K3yoJOKHxjk/6GriSf/yW8pt
         nLcOqtbaORvNIiOWYfEIuGsKF2gL1yG4FnbKIziZ1sQaSr/sXBWLz9u1t/WN6JF+KRdG
         5gDW6Yo/ViH5jvz5Y+9+LYt/Wufl2ZVJ0SJJn3UAZM0SsWw/6C/YG+UwnsjTV5jW59g9
         7CGQ==
X-Forwarded-Encrypted: i=1; AL+hErFnHNbnli9lApdls76raUgDeq7Ka2oNb5KyZoVyUlbYS1gmzONzKBxHchHtnzRoz24E6MMiuuU1KBx8tkPV@vger.kernel.org
X-Gm-Message-State: APuU4Z/eE1NDBtOYiww1yv5jN+Jlk62hpu4A/oL9gyjNRq3/3C+ty1H2
	QVvYZBjdVjB71fZjM0hCkNjwCihDZ1HglQTcLcfJijwN89MQAmLJ4y9u247zqr1CsjXDd4yyAOr
	LMpeKnahe7YEzliz3aBjeFYpBo86Tsss=
X-Gm-Gg: AZFdTZc/jUOWzpjvS5cBBwc3UsfB86GNibZgFX8xyCWd2OXfVWFMYinDSjy/c6dMDfJ
	BBB+ChOdDMtQWyxdrd6wL3HYF1Ib7bAW0DRuLnHFy1eNR8xjBcVCCsw4QmCrFh70kp2zzDcoV1x
	mUlDQFIIAn2aE4Ms05On0wa95iRn/eK2kiIWq9qs5/O/UEd2REMba2DDR0+xYHHZKW3pRciIg8Z
	+flLN0YHmhevrXlQHEVT+Mj2o4AXKdQpa+Qoz9RX0q5GnTICSARppVjI1VnZIXMpugCL9iAP0fK
	x9V/0AnZ9KxroKBWHAtQMWuYPbnUaaGr0e1m9UIkX08qNfmNx6pviZTKX8mAPOQLZeDKh5QSp7N
	bDpqX8rtmwlQvIuS/EdiiODDocv7jgdy1H3K7ILP+KwjAWYAsEpjvq52Q2DVL/wd0BqXCXGwxRI
	UjilFbtKzRb2XgXgcgD5SoUJWJL3SI
X-Received: by 2002:a05:7022:b047:10b0:14a:8df8:56c5 with SMTP id
 a92af1059eb24-1b5fe846b10mr199337c88.26.1796760206780; Tue, 08 Dec 2026
 12:03:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208174049.1624612-1-zhenwenliang@google.com>
In-Reply-To: <20261208174049.1624612-1-zhenwenliang@google.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Tue, 8 Dec 2026 21:03:14 +0100
X-Gm-Features: Aa3M54q4lenqdz785hr4mmUREDQVBhZIPh9WT4fGdG-wmHo4ecoQ4knBPgHG0mE
Message-ID: <CAGudoHEkzy0iqtgRtJv0hhCx8G2YQVD5RSJPveNDP4kHQCO7RQ@mail.gmail.com>
Subject: Re: [PATCH v2] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org, 
	Alexander Aring <alex.aring@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Reviewed-by: Mateusz Guzik <mjguzik@gmail.com>

On Tue, Dec 8, 2026 at 6:40=E2=80=AFPM Zhenwen Liang <zhenwenliang@google.c=
om> wrote:
>
> A read-only open increments i_readcount and then calls break_lease(),
> which returns before its smp_mb() when the inode has no lock context;
> that check is an acquire load, which orders only later accesses, not the
> earlier increment. So on weakly ordered CPUs a racing
> generic_add_lease() can miss the new reader while the opener misses the
> new context: a write lease is granted although a read-only open is in
> progress. The lease side is already ordered by its smp_mb().
>
> The window is narrow: the first lease or lock on the inode, a read-only
> open on a built-in filesystem, and no barrier from LSM or fanotify hooks
> (not audited). Add smp_mb__after_atomic() after the increment.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in=
 the common case")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> v2: add comments in generic_add_lease() on the barrier pairing and on
> why writers need no barrier, as suggested by Mateusz Guzik.
> v1: https://lore.kernel.org/r/20261205132700.3482493-1-zhenwenliang@googl=
e.com/
>
> Reproduced on Linux 7.0.0-1018-gcp (Google Axion, Neoverse-V2, 4 CPUs) wi=
th
> a userspace test on tmpfs: F_SETLEASE(F_WRLCK) succeeded while an O_RDONL=
Y
> fd stayed open, 277 times in 1,581,000 attempts. Not tested with the fix
> applied (the test machine cannot boot a patched kernel).
>
>  fs/locks.c | 3 +++
>  fs/open.c  | 2 ++
>  2 files changed, 5 insertions(+)
>
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7f..9a32eec 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struc=
t file_lease **flp, void **pr
>          *
>          * We also add a barrier here to ensure that the insertion of the=
 lock
>          * precedes these checks.
> +        * Pairs with smp_mb__after_atomic() in do_dentry_open() for read=
ers.
> +        * Writers need no barrier there: atomic_inc_unless_negative() in
> +        * get_write_access() is fully ordered on success.
>          */
>         smp_mb();
>         error =3D lease->fl_lmops->lm_open_conflict(filp, arg);
> diff --git a/fs/open.c b/fs/open.c
> index bb484b0..f3a7596 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
>
>         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ) {
>                 i_readcount_inc(inode);
> +               /* Order before break_lease(); pairs with generic_add_lea=
se() */
> +               smp_mb__after_atomic();
>         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode=
)) {
>                 error =3D file_get_write_access(f);
>                 if (unlikely(error))
